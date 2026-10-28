import 'package:dio/dio.dart';
import 'package:timezone/timezone.dart' as tz;

import '../domain/source.dart';
import '../domain/time_event.dart';
import '../domain/time_source.dart';

class AladhanSource implements TimeSource {
  AladhanSource({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: 'https://api.aladhan.com/v1',
              connectTimeout: const Duration(seconds: 15),
              receiveTimeout: const Duration(seconds: 15),
            ),
          );

  static const _prayerNames = {'Fajr', 'Dhuhr', 'Asr', 'Maghrib', 'Isha'};
  static final _timePattern = RegExp(r'^(\d{1,2}):(\d{2})');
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
    if (source.type != SourceType.aladhan) {
      throw ArgumentError.value(source.type, 'source.type');
    }
    final hasCity = source.city?.trim().isNotEmpty ?? false;
    final hasCountry = source.country?.trim().isNotEmpty ?? false;
    if (source.latitude == null && (!hasCity || !hasCountry)) {
      throw ArgumentError(
        'An Aladhan source requires coordinates or a city and country.',
      );
    }

    final adjustments = source.manualAdjustments.values;
    final minAdjustment = adjustments.isEmpty
        ? 0
        : adjustments.reduce((left, right) => left < right ? left : right);
    final maxAdjustment = adjustments.isEmpty
        ? 0
        : adjustments.reduce((left, right) => left > right ? left : right);
    final calendarStart = startAtUtc.subtract(
      Duration(days: 1, minutes: maxAdjustment),
    );
    final calendarEnd = endAtUtc
        .subtract(Duration(minutes: minAdjustment))
        .add(const Duration(days: 1));
    final firstMonth = DateTime.utc(calendarStart.year, calendarStart.month);
    final lastRequestedDay = calendarEnd.subtract(
      const Duration(microseconds: 1),
    );
    final lastMonth = DateTime.utc(
      lastRequestedDay.year,
      lastRequestedDay.month,
    );
    final eventsById = <String, TimeEvent>{};

    for (
      var month = firstMonth;
      !month.isAfter(lastMonth);
      month = DateTime.utc(month.year, month.month + 1)
    ) {
      final response = await _dio.get<Object?>(
        _endpoint(source, month.year, month.month),
        queryParameters: _parameters(source),
      );
      final body = _asMap(response.data, 'response');
      if (body['code'] != 200) {
        throw StateError(
          'Aladhan returned ${body['code']}: ${body['status'] ?? 'unknown error'}',
        );
      }
      final days = body['data'];
      if (days is! List) {
        throw const FormatException('Aladhan response data must be a list.');
      }

      for (final rawDay in days) {
        final day = _asMap(rawDay, 'day');
        final metadata = _asMap(day['meta'], 'meta');
        final timezone = metadata['timezone'];
        if (timezone is! String || timezone.isEmpty) {
          throw const FormatException('Aladhan response has no IANA timezone.');
        }
        final location = tz.getLocation(timezone);
        final gregorian = _asMap(
          _asMap(day['date'], 'date')['gregorian'],
          'gregorian',
        );
        final dateParts = (gregorian['date'] as String).split('-');
        if (dateParts.length != 3) {
          throw const FormatException('Aladhan returned an invalid date.');
        }
        final localDate = (
          day: int.parse(dateParts[0]),
          month: int.parse(dateParts[1]),
          year: int.parse(dateParts[2]),
        );
        final timings = _asMap(day['timings'], 'timings');

        for (final prayerName in _prayerNames) {
          final rawTime = timings[prayerName];
          if (rawTime is! String) {
            throw FormatException('Aladhan response is missing $prayerName.');
          }
          final match = _timePattern.firstMatch(rawTime);
          if (match == null) {
            throw FormatException(
              'Aladhan returned an invalid $prayerName time.',
            );
          }
          final localTime = tz.TZDateTime(
            location,
            localDate.year,
            localDate.month,
            localDate.day,
            int.parse(match.group(1)!),
            int.parse(match.group(2)!),
          );
          final adjustment = _adjustment(source.manualAdjustments, prayerName);
          final startAt = localTime.toUtc().add(Duration(minutes: adjustment));
          if (startAt.isBefore(startAtUtc) || !startAt.isBefore(endAtUtc)) {
            continue;
          }
          final dateKey =
              '${localDate.year.toString().padLeft(4, '0')}-'
              '${localDate.month.toString().padLeft(2, '0')}-'
              '${localDate.day.toString().padLeft(2, '0')}';
          final id = '${source.id}:$dateKey:$prayerName';
          eventsById[id] = TimeEvent(
            id: id,
            title: prayerName,
            sourceId: source.id,
            startAtUtc: startAt,
            sourceTimeZone: timezone,
          );
        }
      }
    }

    final events = eventsById.values.toList()
      ..sort((left, right) => left.startAtUtc.compareTo(right.startAtUtc));
    return List.unmodifiable(events);
  }

  String _endpoint(Source source, int year, int month) {
    if (source.latitude != null) {
      return '/calendar/$year/$month';
    }
    return '/calendarByCity/$year/$month';
  }

  Map<String, Object> _parameters(Source source) {
    final method = source.calculationMethod;
    if (source.latitude != null) {
      return {
        'latitude': source.latitude!,
        'longitude': source.longitude!,
        'method': method,
      };
    }
    return {
      'city': source.city!.trim(),
      'country': source.country!.trim(),
      'method': method,
    };
  }

  int _adjustment(Map<String, int> adjustments, String title) {
    final normalizedTitle = title.toLowerCase();
    for (final entry in adjustments.entries) {
      if (entry.key.toLowerCase() == normalizedTitle) {
        return entry.value;
      }
    }
    return 0;
  }

  Map<String, dynamic> _asMap(Object? value, String field) {
    if (value is Map<String, dynamic>) return value;
    throw FormatException('Aladhan response field "$field" must be an object.');
  }
}
