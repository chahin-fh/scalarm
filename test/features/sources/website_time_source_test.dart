import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest.dart' as timezone_data;

import 'package:scalarm/features/sources/data/website_time_source.dart';
import 'package:scalarm/features/sources/domain/source.dart';

void main() {
  setUpAll(timezone_data.initializeTimeZones);

  test('extracts page times and repeats them each day', () async {
    final adapter = _FixtureAdapter('''
      <div>Opening time: 8:30 AM and ١٤:٤٥</div>
      <div>Other event: 10:00</div>
      <div><span>opening time: 08:30 AM</span></div>
    ''');
    final source = WebsiteTimeSource(dio: Dio()..httpClientAdapter = adapter);

    final events = await source.getEvents(
      source: _websiteSource(),
      startAtUtc: DateTime.utc(2026, 10, 30),
      endAtUtc: DateTime.utc(2026, 11, 1),
    );

    expect(adapter.request!.uri.toString(), 'https://example.com/times');
    expect(events, hasLength(6));
    expect(events.map((event) => event.title).toSet(), {
      'Opening 08:30',
      'Opening 10:00',
      'Opening 14:45',
    });
    expect(events.map((event) => event.startAtUtc).toList(), [
      DateTime.utc(2026, 10, 30, 8, 30),
      DateTime.utc(2026, 10, 30, 10),
      DateTime.utc(2026, 10, 30, 14, 45),
      DateTime.utc(2026, 10, 31, 8, 30),
      DateTime.utc(2026, 10, 31, 10),
      DateTime.utc(2026, 10, 31, 14, 45),
    ]);
    expect(events.map((event) => event.id).toSet(), hasLength(6));
  });

  test('uses previously discovered times without fetching again', () async {
    final adapter = _FixtureAdapter('<div>Opening 23:59</div>');
    final source = WebsiteTimeSource(dio: Dio()..httpClientAdapter = adapter);

    final events = await source.getEvents(
      source: _websiteSource(times: const ['08:30']),
      startAtUtc: DateTime.utc(2026, 10, 30),
      endAtUtc: DateTime.utc(2026, 10, 31),
    );

    expect(adapter.request, isNull);
    expect(events.single.title, 'Opening 08:30');
    expect(events.single.startAtUtc, DateTime.utc(2026, 10, 30, 8, 30));
  });

  test('discovers and normalizes all times from the page', () async {
    final source = WebsiteTimeSource(
      dio: Dio()
        ..httpClientAdapter = _FixtureAdapter('''
          <body><p>Opening at 8:30 AM</p><footer>١٤:٤٥</footer></body>
          <script>const refreshAt = "23:59";</script>
        '''),
    );

    expect(await source.discoverTimes(url: 'https://example.com/times'), [
      '08:30',
      '14:45',
    ]);
  });

  test('rejects website URLs that do not use HTTPS', () async {
    final source = WebsiteTimeSource(
      dio: Dio()
        ..httpClientAdapter = _FixtureAdapter('<div>Opening 08:30</div>'),
    );

    await expectLater(
      source.getEvents(
        source: _websiteSource(url: 'http://example.com/times'),
        startAtUtc: DateTime.utc(2026, 10, 30),
        endAtUtc: DateTime.utc(2026, 10, 31),
      ),
      throwsArgumentError,
    );
  });

  test('reports when the page contains no times', () async {
    final source = WebsiteTimeSource(
      dio: Dio()
        ..httpClientAdapter = _FixtureAdapter('<div>Opening soon</div>'),
    );

    await expectLater(
      source.getEvents(
        source: _websiteSource(),
        startAtUtc: DateTime.utc(2026, 10, 30),
        endAtUtc: DateTime.utc(2026, 10, 31),
      ),
      throwsStateError,
    );
  });
}

Source _websiteSource({
  String url = 'https://example.com/times',
  List<String> times = const [],
}) => Source(
  id: 'website',
  name: 'Opening',
  type: SourceType.website,
  timeZone: 'Etc/UTC',
  websiteUrl: url,
  websiteKeyword: 'Opening',
  websiteTimes: times,
);

class _FixtureAdapter implements HttpClientAdapter {
  _FixtureAdapter(this.body);

  final String body;
  RequestOptions? request;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    request = options;
    return ResponseBody.fromString(
      body,
      200,
      headers: {
        Headers.contentTypeHeader: ['text/html; charset=utf-8'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
