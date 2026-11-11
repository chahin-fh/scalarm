import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest.dart' as timezone_data;

import 'package:scalarm/features/rules/domain/rule.dart';
import 'package:scalarm/features/rules/domain/rules_engine.dart';
import 'package:scalarm/features/sources/domain/time_event.dart';

void main() {
  setUpAll(timezone_data.initializeTimeZones);

  const engine = RulesEngine();
  final now = DateTime.utc(2026, 3, 28);

  TimeEvent event(
    String id,
    DateTime startAtUtc, {
    String title = 'Fajr',
    String sourceId = 'source',
    String timeZone = 'Europe/London',
  }) => TimeEvent(
    id: id,
    title: title,
    sourceId: sourceId,
    startAtUtc: startAtUtc,
    sourceTimeZone: timeZone,
  );

  Rule rule({
    String id = 'rule',
    String sourceId = 'source',
    String? titleFilter,
    Set<int> days = const {},
    int? nextN,
    int offset = 0,
    int reminderCount = 1,
    int reminderIntervalMinutes = 0,
    int? reminderIntervalSeconds,
    String label = 'Prayer',
    bool enabled = true,
  }) => Rule(
    id: id,
    sourceId: sourceId,
    titleFilter: titleFilter,
    daysOfWeek: days,
    nextNEvents: nextN,
    offsetMinutes: offset,
    reminderCount: reminderCount,
    reminderIntervalMinutes: reminderIntervalMinutes,
    reminderIntervalSeconds: reminderIntervalSeconds,
    label: label,
    enabled: enabled,
  );

  test('matches weekdays in the source timezone across the DST change', () {
    final events = [
      event('saturday', DateTime.utc(2026, 3, 28, 23, 30)),
      event('sunday', DateTime.utc(2026, 3, 29, 1, 30)),
    ];

    final alarms = engine.generate(
      events: events,
      rules: [
        rule(days: {DateTime.sunday}),
      ],
      nowUtc: now,
    );

    expect(alarms.map((alarm) => alarm.eventId), ['sunday']);
    expect(alarms.single.scheduledAtUtc, DateTime.utc(2026, 3, 29, 1, 30));
  });

  test('offsets are applied as instants and can cross midnight', () {
    final alarms = engine.generate(
      events: [event('fajr', DateTime.utc(2026, 3, 29, 0, 10))],
      rules: [rule(offset: -30)],
      nowUtc: now,
    );

    expect(alarms.single.scheduledAtUtc, DateTime.utc(2026, 3, 28, 23, 40));
  });

  test('creates multiple reminders with stable IDs and configured spacing', () {
    final alarms = engine.generate(
      events: [event('meeting', DateTime.utc(2026, 3, 29, 14, 30))],
      rules: [rule(offset: 5, reminderCount: 3, reminderIntervalMinutes: 1)],
      nowUtc: now,
    );

    expect(alarms.map((alarm) => alarm.id), [
      'rule:meeting:0',
      'rule:meeting:1',
      'rule:meeting:2',
    ]);
    expect(alarms.map((alarm) => alarm.scheduledAtUtc), [
      DateTime.utc(2026, 3, 29, 14, 35),
      DateTime.utc(2026, 3, 29, 14, 36),
      DateTime.utc(2026, 3, 29, 14, 37),
    ]);
  });

  test('supports reminder spacing in seconds', () {
    final alarms = engine.generate(
      events: [event('meeting', DateTime.utc(2026, 3, 29, 14, 30))],
      rules: [rule(reminderCount: 2, reminderIntervalSeconds: 30)],
      nowUtc: now,
    );

    expect(alarms.map((alarm) => alarm.scheduledAtUtc), [
      DateTime.utc(2026, 3, 29, 14, 30),
      DateTime.utc(2026, 3, 29, 14, 30, 30),
    ]);
  });

  test('supports reminder spacing in hours', () {
    final alarms = engine.generate(
      events: [event('meeting', DateTime.utc(2026, 3, 29, 14, 30))],
      rules: [rule(reminderCount: 2, reminderIntervalSeconds: 3600)],
      nowUtc: now,
    );

    expect(alarms.map((alarm) => alarm.scheduledAtUtc), [
      DateTime.utc(2026, 3, 29, 14, 30),
      DateTime.utc(2026, 3, 29, 15, 30),
    ]);
  });

  test(
    'excludes alarms moved before now and includes the end-exclusive window',
    () {
      final alarms = engine.generate(
        events: [
          event('past', DateTime.utc(2026, 3, 28, 0, 10)),
          event('edge', DateTime.utc(2026, 4, 4, 0, 30)),
        ],
        rules: [rule(offset: -30)],
        nowUtc: now,
      );

      expect(alarms, isEmpty);
    },
  );

  test('filters title, weekdays, and next N after ordering events', () {
    final alarms = engine.generate(
      events: [
        event('later', DateTime.utc(2026, 3, 30, 5), title: 'Fajr'),
        event('other', DateTime.utc(2026, 3, 29, 4), title: 'Sunrise'),
        event('first', DateTime.utc(2026, 3, 29, 5), title: 'Fajr'),
      ],
      rules: [
        rule(titleFilter: 'faj', days: {DateTime.sunday}, nextN: 1),
      ],
      nowUtc: now,
    );

    expect(alarms.map((alarm) => alarm.eventId), ['first']);
  });

  test('a website time setup only schedules its selected time', () {
    final alarms = engine.generate(
      events: [
        event(
          'selected-time',
          DateTime.utc(2026, 3, 29, 8, 30),
          title: '08:30',
        ),
        event('unselected-time', DateTime.utc(2026, 3, 29, 9), title: '09:00'),
      ],
      rules: [rule(titleFilter: '08:30')],
      nowUtc: now,
    );

    expect(alarms.map((alarm) => alarm.eventId), ['selected-time']);
  });

  test('keeps the website alarm ID when a selected time changes', () {
    final previous = engine.generate(
      events: [
        TimeEvent(
          id: 'website:2026-03-29:08:00',
          title: '08:00',
          sourceId: 'source',
          startAtUtc: DateTime.utc(2026, 3, 29, 8),
          sourceTimeZone: 'Europe/London',
          stableAlarmKey: 'website:2026-03-29',
        ),
      ],
      rules: [rule(id: 'selected-time', titleFilter: '08:00')],
      nowUtc: now,
    );
    final updated = engine.generate(
      events: [
        TimeEvent(
          id: 'website:2026-03-29:08:30',
          title: '08:30',
          sourceId: 'source',
          startAtUtc: DateTime.utc(2026, 3, 29, 8, 30),
          sourceTimeZone: 'Europe/London',
          stableAlarmKey: 'website:2026-03-29',
        ),
      ],
      rules: [rule(id: 'selected-time', titleFilter: '08:30')],
      nowUtc: now,
    );

    expect(updated.single.id, previous.single.id);
    expect(updated.single.eventId, isNot(previous.single.eventId));
    expect(updated.single.scheduledAtUtc, DateTime.utc(2026, 3, 29, 8, 30));
  });

  test('ignores events from other sources and disabled rules', () {
    final alarms = engine.generate(
      events: [event('other', DateTime.utc(2026, 3, 29), sourceId: 'other')],
      rules: [rule(id: 'disabled', sourceId: 'other', enabled: false)],
      nowUtc: now,
    );

    expect(alarms, isEmpty);
  });
}
