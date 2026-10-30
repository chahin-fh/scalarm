import '../domain/source.dart';
import '../domain/time_event.dart';
import '../domain/time_source.dart';
import '../../../core/database/app_repository.dart';
import 'aladhan_source.dart';
import 'website_time_source.dart';

class AppTimeSource implements TimeSource {
  AppTimeSource({
    required this.aladhan,
    required this.repository,
    WebsiteTimeSource? website,
  }) : website = website ?? WebsiteTimeSource();

  final AladhanSource aladhan;
  final WebsiteTimeSource website;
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
      SourceType.website => website.getEvents(
        source: source,
        startAtUtc: startAtUtc,
        endAtUtc: endAtUtc,
      ),
      _ => throw UnsupportedError(
        'The ${source.type.name} time source is not available yet.',
      ),
    };
  }
}
