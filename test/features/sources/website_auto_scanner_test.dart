import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:scalarm/core/database/app_database.dart';
import 'package:scalarm/core/database/app_repository.dart';
import 'package:scalarm/features/rules/domain/rule.dart';
import 'package:scalarm/features/sources/data/website_auto_scanner.dart';
import 'package:scalarm/features/sources/domain/source.dart';

void main() {
  late AppDatabase database;
  late AppRepository repository;

  setUp(() {
    database = AppDatabase.forTesting(NativeDatabase.memory());
    repository = AppRepository(database);
  });

  tearDown(() => database.close());

  test(
    'waits until its configured time and replaces a changed selected time',
    () async {
      final source = _source(
        times: const ['08:00', '10:00'],
        lastScanDate: null,
      );
      await repository.saveSource(source);
      await repository.saveRule(_rule('morning', source.id, '08:00'));
      await repository.saveRule(_rule('evening', source.id, '10:00'));
      var syncCalls = 0;
      var scanCalls = 0;

      WebsiteAutoScanner scanner(DateTime now) => WebsiteAutoScanner(
        repository: repository,
        discoverTimes: (_) async {
          scanCalls++;
          return const ['08:30', '10:00'];
        },
        sync: () async => syncCalls++,
        clock: () => now,
      );

      expect(await scanner(DateTime(2026, 11, 12, 8, 59)).scanDueWebsites(), 0);
      expect(scanCalls, 0);
      expect(await scanner(DateTime(2026, 11, 12, 9, 1)).scanDueWebsites(), 1);

      final rules = await repository.getRules(sourceId: source.id);
      final updatedMorning = rules.singleWhere((rule) => rule.id == 'morning');
      expect(updatedMorning.titleFilter, '08:30');
      expect(updatedMorning.label, '08:30');
      expect(updatedMorning.reminderCount, 2);
      expect(updatedMorning.reminderIntervalSeconds, 600);
      expect(
        rules.singleWhere((rule) => rule.id == 'evening').titleFilter,
        '10:00',
      );
      expect((await repository.getSource(source.id))!.websiteTimes, [
        '08:30',
        '10:00',
      ]);
      expect(
        (await repository.getSource(source.id))!.websiteLastScanDateKey,
        '2026-11-12',
      );
      expect(syncCalls, 1);
      expect(await scanner(DateTime(2026, 11, 12, 9, 30)).scanDueWebsites(), 0);
    },
  );

  test(
    'removes vanished selections without guessing multiple replacements',
    () async {
      final source = _source(
        times: const ['08:00', '10:00', '12:00'],
        lastScanDate: null,
      );
      await repository.saveSource(source);
      await repository.saveRule(_rule('morning', source.id, '08:00'));
      await repository.saveRule(_rule('midday', source.id, '10:00'));
      await repository.saveRule(_rule('noon', source.id, '12:00'));
      var syncCalls = 0;
      final scanner = WebsiteAutoScanner(
        repository: repository,
        discoverTimes: (_) async => const ['08:30', '10:30', '12:00'],
        sync: () async => syncCalls++,
        clock: () => DateTime(2026, 11, 12, 9),
      );

      await scanner.scanDueWebsites();

      final rules = await repository.getRules(sourceId: source.id);
      expect(rules.map((rule) => rule.id), ['noon']);
      expect(rules.single.titleFilter, '12:00');
      expect(syncCalls, 1);
    },
  );

  test(
    'uses existing selected rules as baseline for legacy websites',
    () async {
      final source = _source(times: const [], lastScanDate: null);
      await repository.saveSource(source);
      await repository.saveRule(_rule('morning', source.id, '08:00'));
      final scanner = WebsiteAutoScanner(
        repository: repository,
        discoverTimes: (_) async => const ['08:30'],
        sync: () async {},
        clock: () => DateTime(2026, 11, 12, 9),
      );

      await scanner.scanDueWebsites();

      final rule = (await repository.getRules(sourceId: source.id)).single;
      expect(rule.id, 'morning');
      expect(rule.titleFilter, '08:30');
      expect(rule.label, '08:30');
    },
  );

  test('retries alarm sync before marking the scan complete', () async {
    final source = _source(times: const ['08:00'], lastScanDate: null);
    await repository.saveSource(source);
    await repository.saveRule(_rule('morning', source.id, '08:00'));
    var syncCalls = 0;
    final scanner = WebsiteAutoScanner(
      repository: repository,
      discoverTimes: (_) async => const ['08:00'],
      sync: () async {
        syncCalls++;
        if (syncCalls == 1) throw StateError('sync failed');
      },
      clock: () => DateTime(2026, 11, 12, 9),
    );

    await expectLater(scanner.scanDueWebsites(), throwsStateError);
    expect(
      (await repository.getSource(source.id))!.websiteLastScanDateKey,
      isNull,
    );
    expect(await scanner.scanDueWebsites(), 1);
    expect(
      (await repository.getSource(source.id))!.websiteLastScanDateKey,
      '2026-11-12',
    );
    expect(syncCalls, 2);
  });

  test('manually rescans even when the daily scan already ran', () async {
    final source = _source(times: const ['08:00'], lastScanDate: '2026-11-12');
    await repository.saveSource(source);
    await repository.saveRule(_rule('morning', source.id, '08:00'));
    var syncCalls = 0;
    final scanner = WebsiteAutoScanner(
      repository: repository,
      discoverTimes: (_) async => const ['08:30'],
      sync: () async => syncCalls++,
      clock: () => DateTime(2026, 11, 12, 9),
    );

    await scanner.scanWebsiteNow(source.id);
    expect(
      (await repository.getRules(sourceId: source.id)).single.titleFilter,
      '08:30',
    );
    expect((await repository.getSource(source.id))!.websiteTimes, ['08:30']);
    expect(syncCalls, 1);
  });
}

Source _source({required List<String> times, required String? lastScanDate}) =>
    Source(
      id: 'website',
      name: 'Website',
      type: SourceType.website,
      timeZone: 'Etc/UTC',
      websiteUrl: 'https://example.com',
      autoScanEnabled: true,
      autoScanHour: 9,
      websiteTimes: times,
      websiteLastScanDateKey: lastScanDate,
    );

Rule _rule(String id, String sourceId, String time) => Rule(
  id: id,
  sourceId: sourceId,
  titleFilter: time,
  daysOfWeek: const {},
  offsetMinutes: 0,
  reminderCount: 2,
  reminderIntervalSeconds: 600,
  label: time,
);
