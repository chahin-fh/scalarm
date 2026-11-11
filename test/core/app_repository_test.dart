import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:scalarm/core/database/app_database.dart';
import 'package:scalarm/core/database/app_repository.dart';
import 'package:scalarm/features/alarms/domain/scheduled_alarm.dart';
import 'package:scalarm/features/alarms/domain/sync_record.dart';
import 'package:scalarm/features/rules/domain/rule.dart';
import 'package:scalarm/features/sources/domain/source.dart';
import 'package:scalarm/features/sources/domain/time_event.dart';

void main() {
  late AppDatabase database;
  late AppRepository repository;

  setUp(() {
    database = AppDatabase.forTesting(NativeDatabase.memory());
    repository = AppRepository(database);
  });

  tearDown(() => database.close());

  test('persists source and rule configuration', () async {
    final source = Source(
      id: 'source',
      name: 'London',
      type: SourceType.aladhan,
      timeZone: 'Europe/London',
      city: 'London',
      country: 'United Kingdom',
      calculationMethod: 3,
      manualAdjustments: const {'Fajr': 5},
    );
    final rule = Rule(
      id: 'rule',
      sourceId: source.id,
      titleFilter: 'Fajr',
      daysOfWeek: const {DateTime.monday, DateTime.friday},
      nextNEvents: 4,
      offsetMinutes: -10,
      label: 'Wake up',
    );

    await repository.saveSource(source);
    await repository.saveRule(rule);

    final restoredSource = await repository.getSource(source.id);
    final restoredRule = (await repository.getRules()).single;
    expect(restoredSource!.timeZone, 'Europe/London');
    expect(restoredSource.manualAdjustments, {'Fajr': 5});
    expect(restoredRule.daysOfWeek, {DateTime.monday, DateTime.friday});
    expect(restoredRule.offsetMinutes, -10);
    expect(restoredRule.reminderCount, 1);
    expect(restoredRule.reminderIntervalMinutes, 0);
  });

  test('persists website URL, keyword, and time zone', () async {
    final source = Source(
      id: 'website',
      name: 'Opening time',
      type: SourceType.website,
      timeZone: 'Africa/Tunis',
      websiteUrl: 'https://example.com/times',
      websiteKeyword: 'Opening',
    );

    await repository.saveSource(source);

    final restored = await repository.getSource(source.id);
    expect(restored!.type, SourceType.website);
    expect(restored.websiteUrl, source.websiteUrl);
    expect(restored.websiteKeyword, source.websiteKeyword);
    expect(restored.timeZone, 'Africa/Tunis');
  });

  test('persists website auto-scan settings and discovered times', () async {
    final source = Source(
      id: 'website-auto-scan',
      name: 'Opening time',
      type: SourceType.website,
      timeZone: 'Africa/Tunis',
      websiteUrl: 'https://example.com/times',
      autoScanEnabled: true,
      autoScanHour: 7,
      autoScanMinute: 45,
      websiteTimes: const ['07:00', '19:00'],
    );

    await repository.saveSource(source);

    final restored = await repository.getSource(source.id);
    expect(restored!.autoScanEnabled, isTrue);
    expect(restored.autoScanHour, 7);
    expect(restored.autoScanMinute, 45);
    expect(restored.websiteTimes, ['07:00', '19:00']);
    expect(restored.websiteLastScanDateKey, isNull);
  });

  test(
    'saves a website source and its selected-time alarms together',
    () async {
      final source = Source(
        id: 'website-setup',
        name: 'Prayer times',
        type: SourceType.website,
        timeZone: 'Africa/Tunis',
        websiteUrl: 'https://example.com/times',
      );
      final alarm = Rule(
        id: '08:30',
        sourceId: source.id,
        titleFilter: '08:30',
        daysOfWeek: const {DateTime.monday, DateTime.friday},
        offsetMinutes: 0,
        reminderCount: 3,
        reminderIntervalMinutes: 10,
        label: '08:30',
      );

      await repository.saveSourceWithRules(source, [alarm]);

      expect((await repository.getSource(source.id))!.websiteKeyword, isNull);
      final restored = (await repository.getRules(sourceId: source.id)).single;
      expect(restored.titleFilter, '08:30');
      expect(restored.daysOfWeek, {DateTime.monday, DateTime.friday});
      expect(restored.reminderCount, 3);
      expect(restored.reminderIntervalMinutes, 10);
    },
  );

  test('persists reminder intervals in seconds', () async {
    final source = Source(
      id: 'seconds-source',
      name: 'Seconds',
      type: SourceType.website,
      timeZone: 'UTC',
      websiteUrl: 'https://example.com',
    );
    final rule = Rule(
      id: 'seconds-rule',
      sourceId: source.id,
      daysOfWeek: const {},
      offsetMinutes: 0,
      reminderCount: 2,
      reminderIntervalSeconds: 30,
      label: 'Seconds',
    );

    await repository.saveSource(source);
    await repository.saveRule(rule);

    final restored = (await repository.getRules(sourceId: source.id)).single;
    expect(restored.reminderIntervalSeconds, 30);
  });

  test('reads previously saved imported events', () async {
    final source = Source(
      id: 'shared',
      name: 'Shared: meeting',
      type: SourceType.sharedText,
      timeZone: 'Europe/London',
    );
    final event = TimeEvent(
      id: 'shared:1:0',
      title: 'meeting',
      sourceId: source.id,
      startAtUtc: DateTime.utc(2026, 10, 29, 14, 30),
      sourceTimeZone: source.timeZone,
    );
    final rule = Rule(
      id: 'shared-rule',
      sourceId: source.id,
      titleFilter: 'meeting',
      daysOfWeek: const {},
      offsetMinutes: 5,
      reminderCount: 3,
      reminderIntervalMinutes: 1,
      label: 'Meeting',
    );

    await repository.saveSource(source);
    await repository.saveRule(rule);
    await database
        .into(database.importedEventEntries)
        .insert(
          ImportedEventEntriesCompanion.insert(
            id: event.id,
            sourceId: event.sourceId,
            title: event.title,
            startAtUtc: event.startAtUtc.millisecondsSinceEpoch,
            sourceTimeZone: event.sourceTimeZone,
          ),
        );

    final restored = await repository.getImportedEvents(
      sourceId: source.id,
      startAtUtc: DateTime.utc(2026, 10, 28),
      endAtUtc: DateTime.utc(2026, 10, 30),
    );
    expect(restored.single.startAtUtc, event.startAtUtc);
    expect(restored.single.sourceTimeZone, 'Europe/London');
    final storedRule = (await repository.getRules(sourceId: source.id)).single;
    expect(storedRule.reminderCount, 3);
    expect(storedRule.reminderIntervalMinutes, 1);
  });

  test('stores UTC scheduled instants and persists sync result', () async {
    final scheduledAt = DateTime.utc(2026, 3, 29, 1, 30);
    final alarm = ScheduledAlarm(
      id: 'rule:event',
      eventId: 'event',
      ruleId: 'rule',
      scheduledAtUtc: scheduledAt,
      sourceTimeZone: 'Europe/London',
      label: 'Fajr',
      sound: 'default',
    );
    final record = SyncRecord(
      lastAttemptAtUtc: DateTime.utc(2026, 3, 28, 12),
      lastSuccessAtUtc: DateTime.utc(2026, 3, 28, 12),
      succeeded: true,
      message: 'Sync completed.',
      added: 1,
      changed: 0,
      removed: 0,
      scheduledCount: 1,
    );

    await repository.save(record, scheduledAlarms: [alarm]);

    final restored = (await repository.getScheduledAlarms()).single;
    final restoredRecord = await repository.read();
    expect(restored.scheduledAtUtc, scheduledAt);
    expect(restored.scheduledAtUtc.isUtc, isTrue);
    expect(restored.sourceTimeZone, 'Europe/London');
    expect(restoredRecord!.lastSuccessAtUtc, record.lastSuccessAtUtc);
    expect(restoredRecord.added, 1);
  });

  test('removing a source also removes its rules', () async {
    await repository.saveSource(
      Source(
        id: 'source',
        name: 'London',
        type: SourceType.aladhan,
        timeZone: 'Europe/London',
      ),
    );
    await repository.saveRule(
      Rule(
        id: 'rule',
        sourceId: 'source',
        daysOfWeek: const {},
        offsetMinutes: 0,
        label: '',
      ),
    );

    await repository.deleteSource('source');

    expect(await repository.getSources(), isEmpty);
    expect(await repository.getRules(), isEmpty);
  });
}
