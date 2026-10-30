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
    final keyword = source.websiteKeyword?.trim();
    if (url == null || keyword == null || keyword.isEmpty) {
      throw ArgumentError('A website source requires a URL and keyword.');
    }
    final uri = Uri.tryParse(url);
    if (uri == null ||
        !uri.hasAuthority ||
        uri.host.isEmpty ||
        uri.scheme != 'https' ||
        uri.userInfo.isNotEmpty) {
      throw ArgumentError.value(
        url,
        'source.websiteUrl',
        'Must be an HTTPS URL.',
      );
    }

    final location = tz.getLocation(source.timeZone);
    final response = await _dio.get<String>(
      uri.toString(),
      options: Options(responseType: ResponseType.plain),
    );
    final html = response.data;
    if (html == null || html.isEmpty) {
      throw const FormatException('The website returned an empty page.');
    }

    final normalizedKeyword = _normalizeDigits(keyword).toLowerCase();
    final times = <({int hour, int minute})>{};
    final document = html_parser.parse(html);
    for (final div in document.querySelectorAll('div')) {
      final text = _normalizeDigits(div.text);
      if (!text.toLowerCase().contains(normalizedKeyword)) continue;

      for (final match in _timePattern.allMatches(text)) {
        var hour = int.parse(match.group(1)!);
        final minute = int.parse(match.group(2)!);
        final meridiem = match.group(3)?.toUpperCase();
        if (minute > 59 ||
            (meridiem == null && hour > 23) ||
            (meridiem != null && (hour < 1 || hour > 12))) {
          throw FormatException(
            'Invalid time in a matching website div: ${match[0]}',
          );
        }
        if (meridiem != null) {
          hour = hour % 12 + (meridiem == 'PM' ? 12 : 0);
        }
        times.add((hour: hour, minute: minute));
      }
    }

    if (times.isEmpty) {
      throw StateError(
        'No times were found in a website div containing "$keyword".',
      );
    }

    final sortedTimes = times.toList()
      ..sort((left, right) {
        final hourComparison = left.hour.compareTo(right.hour);
        return hourComparison != 0
            ? hourComparison
            : left.minute.compareTo(right.minute);
      });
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
      for (final time in sortedTimes) {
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
            title: keyword,
            sourceId: source.id,
            startAtUtc: instant,
            sourceTimeZone: source.timeZone,
          ),
        );
      }
      date = date.add(const Duration(days: 1));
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
}
