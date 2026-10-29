import 'package:timezone/timezone.dart' as tz;

import 'time_event.dart';

class SharedTextParser {
  static final _timePattern = RegExp(
    r'(\d{1,2})[:.](\d{2})(?:\s*(AM|PM))?(?![:\d])',
    caseSensitive: false,
  );
  static final _isoDatePattern = RegExp(r'(\d{4})[-/.](\d{1,2})[-/.](\d{1,2})');
  static final _localDatePattern = RegExp(
    r'(\d{1,2})[-/.](\d{1,2})[-/.](\d{4})',
  );
  static const _arabicDigits = '٠١٢٣٤٥٦٧٨٩';
  static const _persianDigits = '۰۱۲۳۴۵۶۷۸۹';

  const SharedTextParser();

  List<TimeEvent> parse({
    required String text,
    required String keyword,
    required String sourceId,
    required String timeZone,
    required DateTime nowUtc,
  }) {
    if (!nowUtc.isUtc) {
      throw ArgumentError.value(nowUtc, 'nowUtc', 'Must be a UTC instant.');
    }
    if (keyword.trim().isEmpty) {
      throw ArgumentError.value(keyword, 'keyword', 'Must not be empty.');
    }

    final location = tz.getLocation(timeZone);
    final nowLocal = tz.TZDateTime.from(nowUtc, location);
    final normalizedKeyword = _normalizeDigits(keyword).toLowerCase();
    final events = <TimeEvent>[];
    final lines = _normalizeDigits(text).split(RegExp(r'\r?\n'));

    for (var lineIndex = 0; lineIndex < lines.length; lineIndex++) {
      final line = lines[lineIndex];
      if (!line.toLowerCase().contains(normalizedKeyword)) continue;
      final matches = _timePattern.allMatches(line);
      if (matches.isEmpty) continue;
      final date = _dateForLine(line);

      for (final match in matches) {
        var hour = int.parse(match.group(1)!);
        final minute = int.parse(match.group(2)!);
        final meridiem = match.group(3)?.toUpperCase();
        if (minute > 59 ||
            (meridiem == null && hour > 23) ||
            (meridiem != null && (hour < 1 || hour > 12))) {
          throw FormatException('Invalid time in shared text: ${match[0]}');
        }
        if (meridiem != null) {
          hour = hour % 12 + (meridiem == 'PM' ? 12 : 0);
        }

        final localDate =
            date ??
            (year: nowLocal.year, month: nowLocal.month, day: nowLocal.day);
        var localTime = tz.TZDateTime(
          location,
          localDate.year,
          localDate.month,
          localDate.day,
          hour,
          minute,
        );
        if (date == null && !localTime.isAfter(nowLocal)) {
          localTime = tz.TZDateTime(
            location,
            nowLocal.year,
            nowLocal.month,
            nowLocal.day + 1,
            hour,
            minute,
          );
        }

        events.add(
          TimeEvent(
            id: '$sourceId:$lineIndex:${match.start}',
            title: keyword.trim(),
            sourceId: sourceId,
            startAtUtc: localTime.toUtc(),
            sourceTimeZone: timeZone,
          ),
        );
      }
    }

    return List.unmodifiable(events);
  }

  String _normalizeDigits(String value) {
    final result = StringBuffer();
    for (final rune in value.runes) {
      final character = String.fromCharCode(rune);
      final arabicIndex = _arabicDigits.indexOf(character);
      final persianIndex = _persianDigits.indexOf(character);
      if (arabicIndex >= 0) {
        result.write(arabicIndex);
      } else if (persianIndex >= 0) {
        result.write(persianIndex);
      } else {
        result.write(character);
      }
    }
    return result.toString();
  }

  ({int year, int month, int day})? _dateForLine(String line) {
    final isoDate = _isoDatePattern.firstMatch(line);
    if (isoDate != null) {
      return _validatedDate(
        int.parse(isoDate.group(1)!),
        int.parse(isoDate.group(2)!),
        int.parse(isoDate.group(3)!),
      );
    }
    final localDate = _localDatePattern.firstMatch(line);
    if (localDate == null) return null;
    return _validatedDate(
      int.parse(localDate.group(3)!),
      int.parse(localDate.group(2)!),
      int.parse(localDate.group(1)!),
    );
  }

  ({int year, int month, int day}) _validatedDate(
    int year,
    int month,
    int day,
  ) {
    final date = DateTime.utc(year, month, day);
    if (date.year != year || date.month != month || date.day != day) {
      throw const FormatException(
        'Invalid date in shared text. Use dd/mm/yyyy or yyyy-mm-dd.',
      );
    }
    return (year: year, month: month, day: day);
  }
}
