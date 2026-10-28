import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest.dart' as timezone_data;

import 'package:timesync/features/sources/data/aladhan_source.dart';
import 'package:timesync/features/sources/domain/source.dart';

void main() {
  setUpAll(timezone_data.initializeTimeZones);

  test(
    'requests the coordinate calendar and applies named adjustments',
    () async {
      final adapter = _FixtureAdapter();
      final client = Dio(BaseOptions(baseUrl: 'https://api.aladhan.com/v1'))
        ..httpClientAdapter = adapter;
      final source = AladhanSource(dio: client);

      final events = await source.getEvents(
        source: Source(
          id: 'london',
          name: 'London',
          type: SourceType.aladhan,
          timeZone: 'UTC',
          latitude: 51.5072,
          longitude: -0.1276,
          manualAdjustments: const {'Fajr': 5},
        ),
        startAtUtc: DateTime.utc(2026, 10, 1),
        endAtUtc: DateTime.utc(2026, 10, 2),
      );

      expect(adapter.request!.path, '/calendar/2026/10');
      expect(adapter.paths, contains('/calendar/2026/9'));
      expect(adapter.request!.queryParameters['method'], 3);
      expect(adapter.request!.queryParameters['latitude'], 51.5072);
      expect(events.map((event) => event.title).toSet(), {
        'Fajr',
        'Dhuhr',
        'Asr',
        'Maghrib',
        'Isha',
      });
      expect(events.first.startAtUtc, DateTime.utc(2026, 10, 1, 4, 14));
      expect(
        events.every((event) => event.sourceTimeZone == 'Europe/London'),
        isTrue,
      );
    },
  );

  test(
    'fetches the prior month for an adjustment crossing its boundary',
    () async {
      final adapter = _FixtureAdapter();
      final source = AladhanSource(
        dio: Dio(BaseOptions(baseUrl: 'https://api.aladhan.com/v1'))
          ..httpClientAdapter = adapter,
      );

      final events = await source.getEvents(
        source: Source(
          id: 'london',
          name: 'London',
          type: SourceType.aladhan,
          timeZone: 'UTC',
          latitude: 51.5072,
          longitude: -0.1276,
          manualAdjustments: const {'Fajr': 1440},
        ),
        startAtUtc: DateTime.utc(2026, 10, 1, 4),
        endAtUtc: DateTime.utc(2026, 10, 1, 4, 30),
      );

      expect(adapter.paths, contains('/calendar/2026/9'));
      expect(events, hasLength(1));
      expect(events.single.id, 'london:2026-09-30:Fajr');
      expect(events.single.startAtUtc, DateTime.utc(2026, 10, 1, 4, 9));
    },
  );

  test(
    'uses the Aladhan city endpoint when coordinates are not supplied',
    () async {
      final adapter = _FixtureAdapter();
      final source = AladhanSource(
        dio: Dio(BaseOptions(baseUrl: 'https://api.aladhan.com/v1'))
          ..httpClientAdapter = adapter,
      );

      await source.getEvents(
        source: Source(
          id: 'london',
          name: 'London',
          type: SourceType.aladhan,
          timeZone: 'UTC',
          city: 'London',
          country: 'United Kingdom',
        ),
        startAtUtc: DateTime.utc(2026, 10, 1),
        endAtUtc: DateTime.utc(2026, 10, 2),
      );

      expect(adapter.request!.path, '/calendarByCity/2026/10');
      expect(adapter.request!.queryParameters['city'], 'London');
      expect(adapter.request!.queryParameters['country'], 'United Kingdom');
    },
  );
}

class _FixtureAdapter implements HttpClientAdapter {
  RequestOptions? request;
  final paths = <String>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    request = options;
    paths.add(options.path);
    final date = options.path.endsWith('/9') ? '30-09-2026' : '01-10-2026';
    return ResponseBody.fromString(
      '''
      {
        "code": 200,
        "status": "OK",
        "data": [
          {
            "date": {"gregorian": {"date": "$date"}},
            "meta": {"timezone": "Europe/London"},
            "timings": {
              "Fajr": "05:09 (BST)",
              "Dhuhr": "12:50 (BST)",
              "Asr": "15:57 (BST)",
              "Maghrib": "18:38 (BST)",
              "Isha": "20:23 (BST)"
            }
          }
        ]
      }
      ''',
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
