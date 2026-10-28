import 'package:flutter_test/flutter_test.dart';

import 'package:timesync/features/alarms/domain/alarm_scheduler.dart';
import 'package:timesync/features/alarms/domain/desired_alarm.dart';
import 'package:timesync/features/alarms/domain/scheduled_alarm.dart';
import 'package:timesync/features/alarms/domain/sync_engine.dart';
import 'package:timesync/features/alarms/domain/sync_record.dart';
import 'package:timesync/features/alarms/domain/sync_status_store.dart';

void main() {
  final clock = DateTime.utc(2026, 3, 28, 12);

  DesiredAlarm desired({
    String id = 'rule:event',
    String eventId = 'event',
    DateTime? at,
    String label = 'Prayer',
    String sound = 'default',
  }) => DesiredAlarm(
    id: id,
    eventId: eventId,
    ruleId: 'rule',
    scheduledAtUtc: at ?? DateTime.utc(2026, 3, 29, 5),
    sourceTimeZone: 'Europe/London',
    label: label,
    sound: sound,
  );

  late _FakeScheduler scheduler;
  late _FakeStatusStore statusStore;
  late SyncEngine engine;

  setUp(() {
    scheduler = _FakeScheduler();
    statusStore = _FakeStatusStore();
    engine = SyncEngine(
      scheduler: scheduler,
      statusStore: statusStore,
      clock: () => clock,
    );
  });

  test('adds a new alarm once and a second sync is idempotent', () async {
    final first = await engine.sync([desired()]);
    final second = await engine.sync([desired()]);

    expect(first.added, 1);
    expect(second.added, 0);
    expect(second.changed, 0);
    expect(second.removed, 0);
    expect(scheduler.scheduleCalls, 1);
    expect(scheduler.cancelCalls, isEmpty);
  });

  test('cancels alarms for events removed from the source', () async {
    await engine.sync([desired(id: 'rule:removed'), desired()]);

    final result = await engine.sync([desired()]);

    expect(result.removed, 1);
    expect(scheduler.cancelCalls, ['rule:removed']);
    expect(scheduler.scheduled.keys, ['rule:event']);
  });

  test(
    'updates an alarm when its event time changes by a few minutes',
    () async {
      await engine.sync([desired()]);

      final result = await engine.sync([
        desired(at: DateTime.utc(2026, 3, 29, 5, 5)),
      ]);

      expect(result.changed, 1);
      expect(result.added, 0);
      expect(scheduler.scheduleCalls, 2);
      expect(
        scheduler.scheduled['rule:event']!.scheduledAtUtc,
        DateTime.utc(2026, 3, 29, 5, 5),
      );
    },
  );

  test('records failed syncs and reports a warning', () async {
    scheduler.failScheduling = true;

    await expectLater(engine.sync([desired()]), throwsStateError);

    expect(statusStore.record!.succeeded, isFalse);
    expect(statusStore.record!.hasWarningAt(clock), isTrue);
  });

  test('reports stale successful syncs as a warning', () {
    final record = SyncRecord(
      lastAttemptAtUtc: clock.subtract(const Duration(hours: 25)),
      lastSuccessAtUtc: clock.subtract(const Duration(hours: 25)),
      succeeded: true,
      message: 'Sync completed.',
      added: 0,
      changed: 0,
      removed: 0,
      scheduledCount: 0,
    );

    expect(record.hasWarningAt(clock), isTrue);
  });
}

class _FakeScheduler implements AlarmScheduler {
  final scheduled = <String, ScheduledAlarm>{};
  final cancelCalls = <String>[];
  int scheduleCalls = 0;
  bool failScheduling = false;

  @override
  Future<void> schedule(DesiredAlarm alarm) async {
    if (failScheduling) throw StateError('schedule failed');
    scheduleCalls++;
    scheduled[alarm.id] = ScheduledAlarm(
      id: alarm.id,
      eventId: alarm.eventId,
      ruleId: alarm.ruleId,
      scheduledAtUtc: alarm.scheduledAtUtc,
      sourceTimeZone: alarm.sourceTimeZone,
      label: alarm.label,
      sound: alarm.sound,
    );
  }

  @override
  Future<void> cancel(String alarmId) async {
    cancelCalls.add(alarmId);
    scheduled.remove(alarmId);
  }

  @override
  Future<List<ScheduledAlarm>> listScheduled() async =>
      scheduled.values.toList();
}

class _FakeStatusStore implements SyncStatusStore {
  SyncRecord? record;

  @override
  Future<SyncRecord?> read() async => record;

  @override
  Future<void> save(
    SyncRecord value, {
    List<ScheduledAlarm>? scheduledAlarms,
  }) async => record = value;
}
