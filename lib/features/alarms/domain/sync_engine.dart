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

  Future<SyncRecord> sync(Iterable<DesiredAlarm> desiredAlarms) async {
    final desired = <String, DesiredAlarm>{};
    final attemptedAt = _clock().toUtc();
    var added = 0;
    var changed = 0;
    var removed = 0;
    DateTime? lastSuccessAtUtc;

    try {
      lastSuccessAtUtc = (await statusStore.read())?.lastSuccessAtUtc;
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
        desired[alarm.id] = alarm;
      }

      final scheduled = await scheduler.listScheduled();
      final scheduledById = <String, ScheduledAlarm>{};
      for (final alarm in scheduled) {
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
        } else if (!current.matchesDesired(
          alarm.id,
          alarm.eventId,
          alarm.ruleId,
          alarm.scheduledAtUtc,
          alarm.sourceTimeZone,
          alarm.label,
          alarm.sound,
        )) {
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

      final record = SyncRecord(
        lastAttemptAtUtc: attemptedAt,
        lastSuccessAtUtc: attemptedAt,
        succeeded: true,
        message: 'Sync completed.',
        added: added,
        changed: changed,
        removed: removed,
        scheduledCount: desired.length,
      );
      await statusStore.save(
        record,
        scheduledAlarms: await scheduler.listScheduled(),
      );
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
      await statusStore.save(record);
      Error.throwWithStackTrace(error, stackTrace);
    }
  }
}
