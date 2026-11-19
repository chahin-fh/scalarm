import 'alarm_scheduler.dart';
import 'desired_alarm.dart';
import 'scheduled_alarm.dart';
import 'sync_record.dart';
import 'sync_status_store.dart';

class SyncEngine {
  SyncEngine({
    required this.scheduler,
    required this.statusStore,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final AlarmScheduler scheduler;
  final SyncStatusStore statusStore;
  final DateTime Function() _clock;

  /// Reconciles the native schedule with [desiredAlarms].
  ///
  /// Additions/updates are applied before removals on purpose: a failure
  /// half-way through leaves stale alarms (noisy) rather than gaps (missed
  /// alarms). The caller is responsible for serializing concurrent runs — see
  /// [SyncCoordinator.syncNow].
  Future<SyncRecord> sync(Iterable<DesiredAlarm> desiredAlarms) async {
    final attemptedAt = _clock().toUtc();
    var added = 0;
    var changed = 0;
    var removed = 0;
    DateTime? lastSuccessAtUtc;
    final desired = <String, DesiredAlarm>{};

    try {
      lastSuccessAtUtc = (await statusStore.read())?.lastSuccessAtUtc;

      // Validate the whole input before touching the platform. A duplicate or
      // non-UTC instant is a programming error and must not leave a partial
      // schedule behind.
      for (final alarm in desiredAlarms) {
        if (desired.containsKey(alarm.id)) {
          throw ArgumentError('Duplicate desired alarm ID: ${alarm.id}');
        }
        if (!alarm.scheduledAtUtc.isUtc) {
          throw ArgumentError.value(
            alarm.scheduledAtUtc,
            'scheduledAtUtc',
            'Must be a UTC instant.',
          );
        }
        // Generation and scheduling are not instantaneous. Drop alarms that
        // became due in between instead of asking the platform to fire them
        // immediately, which can duplicate a reminder that is already ringing.
        if (!alarm.scheduledAtUtc.isAfter(attemptedAt)) continue;
        desired[alarm.id] = alarm;
      }

      // Check permissions once per run rather than once per alarm.
      if (scheduler case final AlarmPermissionGate gate) {
        await gate.ensureCanSchedule();
      }

      final scheduledById = <String, ScheduledAlarm>{};
      for (final alarm in await scheduler.listScheduled()) {
        if (scheduledById.containsKey(alarm.id)) {
          throw StateError(
            'Scheduler returned duplicate alarm ID ${alarm.id}.',
          );
        }
        scheduledById[alarm.id] = alarm;
      }

      for (final alarm in desired.values) {
        final current = scheduledById[alarm.id];
        if (current == null) {
          await scheduler.schedule(alarm);
          added++;
        } else if (!current.matchesDesired(alarm)) {
          await scheduler.schedule(alarm);
          changed++;
        }
      }

      for (final current in scheduledById.values) {
        if (!desired.containsKey(current.id)) {
          await scheduler.cancel(current.id);
          removed++;
        }
      }

      // After a successful pass the native schedule equals the desired set, so
      // this snapshot is authoritative and avoids a second platform listing.
      final applied = [
        for (final alarm in desired.values)
          ScheduledAlarm(
            id: alarm.id,
            eventId: alarm.eventId,
            ruleId: alarm.ruleId,
            scheduledAtUtc: alarm.scheduledAtUtc,
            sourceTimeZone: alarm.sourceTimeZone,
            label: alarm.label,
            sound: alarm.sound,
          ),
      ];

      final record = SyncRecord(
        lastAttemptAtUtc: attemptedAt,
        lastSuccessAtUtc: attemptedAt,
        succeeded: true,
        message: 'Sync completed.',
        added: added,
        changed: changed,
        removed: removed,
        scheduledCount: applied.length,
      );
      await statusStore.save(record, scheduledAlarms: applied);
      return record;
    } on Object catch (error, stackTrace) {
      final record = SyncRecord(
        lastAttemptAtUtc: attemptedAt,
        lastSuccessAtUtc: lastSuccessAtUtc,
        succeeded: false,
        message: error.toString(),
        added: added,
        changed: changed,
        removed: removed,
        scheduledCount: desired.length,
      );
      // Status persistence is best effort: never mask the scheduling failure
      // that the caller needs to see and retry.
      try {
        await statusStore.save(record);
      } on Object {
        // Ignore; the original error is rethrown below.
      }
      Error.throwWithStackTrace(error, stackTrace);
    }
  }
}
