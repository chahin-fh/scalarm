import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest.dart' as timezone_data;

import 'package:timesync/features/sources/data/website_time_source.dart';
import 'package:timesync/features/sources/domain/source.dart';

void main() {
  setUpAll(timezone_data.initializeTimeZones);

  test('extracts matching div times and repeats them each day', () async {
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
    expect(events, hasLength(4));
    expect(events.map((event) => event.title).toSet(), {'Opening'});
    expect(events.map((event) => event.startAtUtc).toList(), [
      DateTime.utc(2026, 10, 30, 8, 30),
      DateTime.utc(2026, 10, 30, 14, 45),
      DateTime.utc(2026, 10, 31, 8, 30),
      DateTime.utc(2026, 10, 31, 14, 45),
    ]);
    expect(events.map((event) => event.id).toSet(), hasLength(4));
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

  test('reports when no matching div contains a time', () async {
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

Source _websiteSource({String url = 'https://example.com/times'}) => Source(
  id: 'website',
  name: 'Opening',
  type: SourceType.website,
  timeZone: 'Etc/UTC',
  websiteUrl: url,
  websiteKeyword: 'Opening',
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
