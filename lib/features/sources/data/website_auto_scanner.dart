import '../../../core/database/app_repository.dart';
import '../../rules/domain/rule.dart';
import '../domain/source.dart';

class WebsiteAutoScanner {
  WebsiteAutoScanner({
    required this.repository,
    required this.discoverTimes,
    required this.sync,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final AppRepository repository;
  final Future<List<String>> Function(String url) discoverTimes;
  final Future<void> Function() sync;
  final DateTime Function() _clock;

  Future<int> scanDueWebsites() async {
    final now = _clock().toLocal();
    final dateKey = _dateKey(now);
    final completedSourceIds = <String>[];
    var scanned = 0;

    for (final source in await repository.getSources()) {
      if (!_isDue(source, now, dateKey)) continue;
      if (await _scanSource(
        source,
        now: now,
        dateKey: dateKey,
        requireDue: true,
      )) {
        completedSourceIds.add(source.id);
        scanned++;
      }
    }

    if (completedSourceIds.isEmpty) return 0;

    await sync();
    for (final sourceId in completedSourceIds) {
      await repository.markWebsiteScanCompleted(sourceId, dateKey);
    }
    return scanned;
  }

  Future<void> scanWebsiteNow(String sourceId) async {
    final source = await repository.getSource(sourceId);
    if (source == null) {
      throw StateError('Website source $sourceId was not found.');
    }
    if (source.type != SourceType.website) {
      throw ArgumentError.value(source.type, 'source.type');
    }

    final now = _clock().toLocal();
    final dateKey = _dateKey(now);
    if (!await _scanSource(source, now: now, dateKey: dateKey)) {
      throw StateError('Website source $sourceId changed during the scan.');
    }

    await sync();
    await repository.markWebsiteScanCompleted(source.id, dateKey);
  }

  Future<bool> _scanSource(
    Source source, {
    required DateTime now,
    required String dateKey,
    bool requireDue = false,
  }) async {
    final url = source.websiteUrl;
    if (url == null || url.trim().isEmpty) {
      throw StateError('Website source ${source.id} has no URL.');
    }

    final discoveredTimes = (await discoverTimes(url)).toSet().toList()
      ..sort();
    if (discoveredTimes.isEmpty) {
      throw StateError('No times were found on ${source.websiteUrl}.');
    }

    final currentSource = await repository.getSource(source.id);
    if (currentSource == null ||
        currentSource.type != SourceType.website ||
        currentSource.websiteUrl != url ||
        (requireDue && !_isDue(currentSource, now, dateKey))) {
      return false;
    }

    final rules = await repository.getRules(sourceId: currentSource.id);
    final selectedRules = _updatedRules(
      source: currentSource,
      rules: rules,
      discoveredTimes: discoveredTimes,
    );
    final updatedRuleIds = selectedRules.map((rule) => rule.id).toSet();
    final currentTimes = discoveredTimes.toSet();
    final removedRuleIds = rules
        .where((rule) {
          final time = rule.titleFilter?.trim();
          return _isTimeValue(time) &&
              !currentTimes.contains(time) &&
              !updatedRuleIds.contains(rule.id);
        })
        .map((rule) => rule.id)
        .toList(growable: false);

    await repository.applyWebsiteScan(
      sourceId: currentSource.id,
      discoveredTimes: discoveredTimes,
      updatedRules: selectedRules,
      removedRuleIds: removedRuleIds,
    );
    return true;
  }

  List<Rule> _updatedRules({
    required Source source,
    required List<Rule> rules,
    required List<String> discoveredTimes,
  }) {
    final previousTimes = source.websiteTimes.isEmpty
        ? rules
              .map((rule) => rule.titleFilter?.trim())
              .where(_isTimeValue)
              .cast<String>()
              .toSet()
        : source.websiteTimes.toSet();
    final currentTimes = discoveredTimes.toSet();
    final disappeared = previousTimes.difference(currentTimes);
    final appeared = currentTimes.difference(previousTimes);
    if (disappeared.length != 1 || appeared.length != 1) {
      return const [];
    }

    final previousTime = disappeared.single;
    final nextTime = appeared.single;
    return rules
        .where((rule) => rule.titleFilter?.trim() == previousTime)
        .map(
          (rule) => Rule(
            id: rule.id,
            sourceId: rule.sourceId,
            titleFilter: nextTime,
            daysOfWeek: rule.daysOfWeek,
            nextNEvents: rule.nextNEvents,
            offsetMinutes: rule.offsetMinutes,
            reminderCount: rule.reminderCount,
            reminderIntervalSeconds: rule.reminderIntervalSeconds,
            label: rule.label == previousTime ? nextTime : rule.label,
            sound: rule.sound,
            enabled: rule.enabled,
          ),
        )
        .toList(growable: false);
  }

  bool _isDue(Source source, DateTime now, String dateKey) {
    if (source.type != SourceType.website ||
        !source.autoScanEnabled ||
        source.websiteLastScanDateKey == dateKey) {
      return false;
    }
    final scheduledTime = DateTime(
      now.year,
      now.month,
      now.day,
      source.autoScanHour,
      source.autoScanMinute,
    );
    return !now.isBefore(scheduledTime);
  }

  bool _isTimeValue(String? value) =>
      value != null && RegExp(r'^\d{2}:\d{2}$').hasMatch(value);

  String _dateKey(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';
}
