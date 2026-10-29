import '../domain/source.dart';
import '../domain/time_event.dart';
import '../domain/time_source.dart';
import '../../../core/database/app_repository.dart';
import 'aladhan_source.dart';

class AppTimeSource implements TimeSource {
  const AppTimeSource({required this.aladhan, required this.repository});

  final AladhanSource aladhan;
  final AppRepository repository;

  @override
  Future<List<TimeEvent>> getEvents({
    required Source source,
    required DateTime startAtUtc,
    required DateTime endAtUtc,
  }) {
    return switch (source.type) {
      SourceType.aladhan => aladhan.getEvents(
        source: source,
        startAtUtc: startAtUtc,
        endAtUtc: endAtUtc,
      ),
      SourceType.sharedText => repository.getImportedEvents(
        sourceId: source.id,
        startAtUtc: startAtUtc,
        endAtUtc: endAtUtc,
      ),
      _ => throw UnsupportedError(
        'The ${source.type.name} time source is not available yet.',
      ),
    };
  }
}
