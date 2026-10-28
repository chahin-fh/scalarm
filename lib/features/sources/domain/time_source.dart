import 'time_event.dart';
import 'source.dart';

abstract interface class TimeSource {
  Future<List<TimeEvent>> getEvents({
    required Source source,
    required DateTime startAtUtc,
    required DateTime endAtUtc,
  });
}
