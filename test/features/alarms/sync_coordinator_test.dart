import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:scalarm/core/database/app_database.dart';
import 'package:scalarm/core/database/app_repository.dart';
import 'package:scalarm/features/alarms/domain/alarm_scheduler.dart';
import 'package:scalarm/features/alarms/domain/desired_alarm.dart';
import 'package:scalarm/features/alarms/domain/scheduled_alarm.dart';
import 'package:scalarm/features/alarms/domain/sync_coordinator.dart';
import 'package:scalarm/features/alarms/domain/sync_engine.dart';
import 'package:scalarm/features/rules/domain/rule.dart';
import 'package:scalarm/features/rules/domain/rules_engine.dart';
import 'package:scalarm/features/sources/data/aladhan_source.dart';
import 'package:scalarm/features/sources/data/app_time_source.dart';
import 'package:scalarm/features/sources/domain/source.dart';
import 'package:scalarm/features/sources/domain/time_event.dart';
import 'package:scalarm/features/sources/domain/time_source.dart';

void main() {
  final now = DateTime.utc(2026, 3, 28, 12);
  late AppDatabase database;
  late AppRepository repository;
  late _FakeTimeSource timeSource;
  late _FakeScheduler scheduler;
  late SyncCoordinator coordinator;

  setUp(() async {
    database = AppDatabase.forTesting(NativeDatabase.memory());
    repository = AppRepository(database);
    timeSource = _FakeTimeSource([
      TimeEvent(
        id: 'event',
        title: 'Fajr',
        sourceId: 'source',
        startAtUtc: DateTime.utc(2026, 3, 30, 5),
        sourceTimeZone: 'Europe/London',
      ),
    ]);
    scheduler = _FakeScheduler();
    await repository.saveSource(
      Source(
        id: 'source',
        name: 'London',
        type: SourceType.aladhan,
        timeZone: 'UTC',
      ),
    );
    await repository.saveRule(
      Rule(
        id: 'rule',
        sourceId: 'source',
        titleFilter: 'Fajr',
        daysOfWeek: const {},
        nextNEvents: 1,
        offsetMinutes: 10,
        label: 'Wake up',
      ),
    );
    coordinator = SyncCoordinator(
      repository: repository,
      timeSource: timeSource,
      rulesEngine: const RulesEngine(),
      syncEngine: SyncEngine(
        scheduler: scheduler,
        statusStore: repository,
        clock: () => now,
      ),
      clock: () => now,
    );
  });

  tearDown(() => database.close());

  test(
    'fetches the needed source range and persists timezone from events',
    () async {
      final result = await coordinator.syncNow();

      expect(timeSource.startAtUtc, now.subtract(const Duration(minutes: 10)));
      expect(
        timeSource.endAtUtc,
        now.add(const Duration(days: 7, minutes: -10)),
      );
      expect((await repository.getSource('source'))!.timeZone, 'Europe/London');
      expect(result.added, 1);
      expect(
        scheduler.scheduled['rule:event']!.scheduledAtUtc,
        DateTime.utc(2026, 3, 30, 5, 10),
      );
    },
  );

  test(
    'persists source-fetch failures as sync warnings and rethrows',
    () async {
      timeSource.failure = StateError('offline');

      await expectLater(coordinator.syncNow(), throwsStateError);

      final status = await repository.read();
      expect(status!.succeeded, isFalse);
      expect(status.message, contains('offline'));
      expect(status.hasWarningAt(now), isTrue);
    },
  );

  test('serializes overlapping sync passes', () async {
    timeSource.delay = const Duration(milliseconds: 20);

    await Future.wait([coordinator.syncNow(), coordinator.syncNow()]);

    expect(timeSource.maxConcurrent, 1);
    expect(scheduler.scheduled.keys, ['rule:event']);
  });

  test(
    'schedules locally imported events through the normal sync engine',
    () async {
      await repository.deleteSource('source');
      final source = Source(
        id: 'shared',
        name: 'Shared: meeting',
        type: SourceType.sharedText,
        timeZone: 'Europe/London',
      );
      await repository.saveSource(source);
      await repository.saveRule(
        Rule(
          id: 'shared-rule',
          sourceId: source.id,
          titleFilter: 'meeting',
          daysOfWeek: const {},
          offsetMinutes: 5,
          reminderCount: 3,
          reminderIntervalMinutes: 1,
          label: 'Meeting',
        ),
      );
      await database
          .into(database.importedEventEntries)
          .insert(
            ImportedEventEntriesCompanion.insert(
              id: 'shared:event',
              sourceId: source.id,
              title: 'meeting',
              startAtUtc: DateTime.utc(
                2026,
                3,
                29,
                14,
                30,
              ).millisecondsSinceEpoch,
              sourceTimeZone: source.timeZone,
            ),
          );
      final sharedCoordinator = SyncCoordinator(
        repository: repository,
        timeSource: AppTimeSource(
          aladhan: AladhanSource(),
          repository: repository,
        ),
        rulesEngine: const RulesEngine(),
        syncEngine: SyncEngine(
          scheduler: scheduler,
          statusStore: repository,
          clock: () => now,
        ),
        clock: () => now,
      );

      final result = await sharedCoordinator.syncNow();

      expect(result.added, 3);
      expect(scheduler.scheduled.keys.toSet(), {
        'shared-rule:shared:event:0',
        'shared-rule:shared:event:1',
        'shared-rule:shared:event:2',
      });
    },
  );
}

class _FakeTimeSource implements TimeSource {
  _FakeTimeSource(this.events);

  final List<TimeEvent> events;
  DateTime? startAtUtc;
  DateTime? endAtUtc;
  Object? failure;
  Duration delay = Duration.zero;
  int _concurrent = 0;
  int maxConcurrent = 0;

  @override
  Future<List<TimeEvent>> getEvents({
    required Source source,
    required DateTime startAtUtc,
    required DateTime endAtUtc,
  }) async {
    this.startAtUtc = startAtUtc;
    this.endAtUtc = endAtUtc;
    _concurrent++;
    if (_concurrent > maxConcurrent) maxConcurrent = _concurrent;
    try {
      if (delay > Duration.zero) await Future<void>.delayed(delay);
      if (failure case final error?) throw error;
      return events;
    } finally {
      _concurrent--;
    }
  }
}

class _FakeScheduler implements AlarmScheduler {
  final scheduled = <String, ScheduledAlarm>{};

  @override
  Future<void> schedule(DesiredAlarm alarm) async {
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
    scheduled.remove(alarmId);
  }

  @override
  Future<List<ScheduledAlarm>> listScheduled() async =>
      scheduled.values.toList();
}
