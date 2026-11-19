import 'package:dio/dio.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:timezone/timezone.dart' as tz;

import '../domain/source.dart';
import '../domain/time_event.dart';
import '../domain/time_source.dart';

class WebsiteTimeSource implements TimeSource {
  WebsiteTimeSource({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 15),
              receiveTimeout: const Duration(seconds: 15),
            ),
          );

  static final _timePattern = RegExp(
    r'(?<!\d)(\d{1,2})[:.](\d{2})(?:\s*(AM|PM))?(?![:\d])',
    caseSensitive: false,
  );
  static const _arabicDigits = '٠١٢٣٤٥٦٧٨٩';
  static const _persianDigits = '۰۱۲۳۴۵۶۷۸۹';

  final Dio _dio;

  @override
  Future<List<TimeEvent>> getEvents({
    required Source source,
    required DateTime startAtUtc,
    required DateTime endAtUtc,
  }) async {
    if (!startAtUtc.isUtc || !endAtUtc.isUtc) {
      throw ArgumentError('The requested range must use UTC instants.');
    }
    if (!startAtUtc.isBefore(endAtUtc)) {
      throw ArgumentError('The end of the range must be after its start.');
    }
    if (source.type != SourceType.website) {
      throw ArgumentError.value(source.type, 'source.type');
    }

    final url = source.websiteUrl?.trim();
    if (url == null || url.isEmpty) {
      throw ArgumentError('A website source requires a URL.');
    }
    final location = tz.getLocation(source.timeZone);
    final legacyKeyword = source.websiteKeyword?.trim();
    // Reuse the times discovered by the auto-scan/manual refresh. Re-fetching
    // on every sync made an offline or flaky website block unrelated alarm
    // updates and wasted network/battery.
    final cachedTimes = source.websiteTimes;
    final times = cachedTimes.isNotEmpty
        ? cachedTimes.map(_parseTime)
        : (await discoverTimes(url: url)).map(_parseTime);
    final firstLocalDay = tz.TZDateTime.from(startAtUtc, location);
    final lastLocalDay = tz.TZDateTime.from(
      endAtUtc.subtract(const Duration(microseconds: 1)),
      location,
    );
    var date = DateTime.utc(
      firstLocalDay.year,
      firstLocalDay.month,
      firstLocalDay.day,
    );
    final endDate = DateTime.utc(
      lastLocalDay.year,
      lastLocalDay.month,
      lastLocalDay.day,
    );
    final events = <TimeEvent>[];

    while (!date.isAfter(endDate)) {
      for (final time in times) {
        final localTime = tz.TZDateTime(
          location,
          date.year,
          date.month,
          date.day,
          time.hour,
          time.minute,
        );
        final instant = localTime.toUtc();
        if (instant.isBefore(startAtUtc) || !instant.isBefore(endAtUtc)) {
          continue;
        }
        final dateKey =
            '${date.year.toString().padLeft(4, '0')}-'
            '${date.month.toString().padLeft(2, '0')}-'
            '${date.day.toString().padLeft(2, '0')}';
        final timeKey =
            '${time.hour.toString().padLeft(2, '0')}:'
            '${time.minute.toString().padLeft(2, '0')}';
        events.add(
          TimeEvent(
            id: '${source.id}:$dateKey:$timeKey',
            title: legacyKeyword == null || legacyKeyword.isEmpty
                ? timeKey
                : '$legacyKeyword $timeKey',
            sourceId: source.id,
            startAtUtc: instant,
            sourceTimeZone: source.timeZone,
            stableAlarmKey: '${source.id}:$dateKey',
          ),
        );
      }
      date = date.add(const Duration(days: 1));
    }

    return List.unmodifiable(events);
  }

  ({int hour, int minute}) _parseTime(String value) {
    final match = RegExp(r'^(\d{2}):(\d{2})$').firstMatch(value.trim());
    if (match == null) {
      throw FormatException('Invalid stored website time "$value".');
    }
    final hour = int.parse(match.group(1)!);
    final minute = int.parse(match.group(2)!);
    if (hour > 23 || minute > 59) {
      throw FormatException('Invalid stored website time "$value".');
    }
    return (hour: hour, minute: minute);
  }

  Future<List<String>> discoverTimes({required String url}) async {
    final uri = Uri.tryParse(url.trim());
    if (uri == null ||
        !uri.hasAuthority ||
        uri.host.isEmpty ||
        uri.scheme != 'https' ||
        uri.userInfo.isNotEmpty) {
      throw ArgumentError.value(url, 'url', 'Must be an HTTPS URL.');
    }

    final response = await _dio.get<String>(
      uri.toString(),
      options: Options(responseType: ResponseType.plain),
    );
    final html = response.data;
    if (html == null || html.isEmpty) {
      throw const FormatException('The website returned an empty page.');
    }

    final document = html_parser.parse(html);
    for (final element in document.querySelectorAll(
      'script, style, noscript, svg, template',
    )) {
      element.remove();
    }
    final text = _normalizeDigits(
      document.body?.text ?? document.documentElement?.text ?? '',
    );
    final times = <({int hour, int minute})>{};
    for (final match in _timePattern.allMatches(text)) {
      var hour = int.parse(match.group(1)!);
      final minute = int.parse(match.group(2)!);
      final meridiem = match.group(3)?.toUpperCase();
      if (minute > 59 ||
          (meridiem == null && hour > 23) ||
          (meridiem != null && (hour < 1 || hour > 12))) {
        continue;
      }
      if (meridiem != null) {
        hour = hour % 12 + (meridiem == 'PM' ? 12 : 0);
      }
      times.add((hour: hour, minute: minute));
    }

    final sortedTimes = times.toList()
      ..sort((left, right) {
        final hourComparison = left.hour.compareTo(right.hour);
        return hourComparison != 0
            ? hourComparison
            : left.minute.compareTo(right.minute);
      });
    if (sortedTimes.isEmpty) {
      throw StateError('No times were found on the website page.');
    }
    return List.unmodifiable(
      sortedTimes.map(
        (time) =>
            '${time.hour.toString().padLeft(2, '0')}:'
            '${time.minute.toString().padLeft(2, '0')}',
      ),
    );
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
}
