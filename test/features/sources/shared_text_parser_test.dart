import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest.dart' as timezone_data;

import 'package:timesync/features/sources/domain/shared_text_parser.dart';

void main() {
  setUpAll(timezone_data.initializeTimeZones);

  const parser = SharedTextParser();
  const sourceId = 'shared-source';
  const timeZone = 'Europe/London';

  test('matches the keyword and imports every time on matching lines', () {
    final events = parser.parse(
      text: 'Work meeting 14:30 and 15:00\nLunch 12:00\nMeeting 29/10/2026 16:15',
      keyword: 'meeting',
      sourceId: sourceId,
      timeZone: timeZone,
      nowUtc: DateTime.utc(2026, 10, 28, 12),
    );

    expect(events, hasLength(3));
    expect(events[0].startAtUtc, DateTime.utc(2026, 10, 28, 14, 30));
    expect(events[1].startAtUtc, DateTime.utc(2026, 10, 28, 15));
    expect(events[2].startAtUtc, DateTime.utc(2026, 10, 29, 16, 15));
  });

  test('uses the next occurrence for a time without a date', () {
    final events = parser.parse(
      text: 'Meeting 10:00',
      keyword: 'meeting',
      sourceId: sourceId,
      timeZone: timeZone,
      nowUtc: DateTime.utc(2026, 10, 28, 12),
    );

    expect(events.single.startAtUtc, DateTime.utc(2026, 10, 29, 10));
  });

  test('supports day-first dates and Arabic-Indic time digits', () {
    final events = parser.parse(
      text: 'اجتماع ١٤:٣٠ 29/10/2026',
      keyword: 'اجتماع',
      sourceId: sourceId,
      timeZone: timeZone,
      nowUtc: DateTime.utc(2026, 10, 28, 12),
    );

    expect(events.single.startAtUtc, DateTime.utc(2026, 10, 29, 14, 30));
  });

  test('supports 12-hour times and ISO dates', () {
    final events = parser.parse(
      text: 'Meeting 2:30 PM 2026-10-29',
      keyword: 'meeting',
      sourceId: sourceId,
      timeZone: timeZone,
      nowUtc: DateTime.utc(2026, 10, 28, 12),
    );

    expect(events.single.startAtUtc, DateTime.utc(2026, 10, 29, 14, 30));
  });

  test('rejects invalid times on matching lines', () {
    expect(
      () => parser.parse(
        text: 'Meeting 25:90',
        keyword: 'meeting',
        sourceId: sourceId,
        timeZone: timeZone,
        nowUtc: DateTime.utc(2026, 10, 28),
      ),
      throwsFormatException,
    );
  });
}
