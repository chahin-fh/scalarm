import 'package:timezone/timezone.dart' as tz;

import '../../alarms/domain/desired_alarm.dart';
import '../../sources/domain/time_event.dart';
import 'rule.dart';

class RulesEngine {
  const RulesEngine();

  List<DesiredAlarm> generate({
    required Iterable<TimeEvent> events,
    required Iterable<Rule> rules,
    required DateTime nowUtc,
    Duration window = const Duration(days: 7),
  }) {
    if (!nowUtc.isUtc) {
      throw ArgumentError.value(nowUtc, 'nowUtc', 'Must be a UTC instant.');
    }
    if (window <= Duration.zero) {
      throw ArgumentError.value(window, 'window', 'Must be positive.');
    }

    final windowEnd = nowUtc.add(window);
    final eventList = events.toList();
    for (final event in eventList) {
      if (!event.startAtUtc.isUtc) {
        throw ArgumentError.value(
          event.startAtUtc,
          'event.startAtUtc',
          'Must be a UTC instant.',
        );
      }
    }
    final result = <DesiredAlarm>[];

    for (final rule in rules.where((candidate) => candidate.enabled)) {
      final candidates =
          eventList
              .where((event) => event.sourceId == rule.sourceId)
              .where((event) => _matchesTitle(event, rule.titleFilter))
              .where(
                (event) =>
                    rule.daysOfWeek.isEmpty ||
                    rule.daysOfWeek.contains(
                      tz.TZDateTime.from(
                        event.startAtUtc,
                        tz.getLocation(event.sourceTimeZone),
                      ).weekday,
                    ),
              )
              .toList()
            ..sort(
              (left, right) => left.startAtUtc.compareTo(right.startAtUtc),
            );
      final limited = rule.nextNEvents == null
          ? candidates
          : candidates.take(rule.nextNEvents!);
      final identityOccurrences = <String, int>{};

      for (final event in limited) {
        final identity = event.stableAlarmKey ?? event.id;
        final occurrence = identityOccurrences.update(
          identity,
          (count) => count + 1,
          ifAbsent: () => 0,
        );
        final stableEventKey = occurrence == 0
            ? identity
            : '$identity:$occurrence';
        for (var index = 0; index < rule.reminderCount; index++) {
          final scheduledAt = event.startAtUtc.add(
            Duration(
              seconds:
                  rule.offsetMinutes * 60 +
                  index * rule.reminderIntervalSeconds,
            ),
          );
          if (scheduledAt.isBefore(nowUtc) ||
              !scheduledAt.isBefore(windowEnd)) {
            continue;
          }
          result.add(
            DesiredAlarm(
              id: rule.reminderCount == 1
                  ? '${rule.id}:$stableEventKey'
                  : '${rule.id}:$stableEventKey:$index',
              eventId: event.id,
              ruleId: rule.id,
              scheduledAtUtc: scheduledAt,
              sourceTimeZone: event.sourceTimeZone,
              label: rule.label.isEmpty ? event.title : rule.label,
              sound: rule.sound,
            ),
          );
        }
      }
    }

    result.sort((left, right) {
      final byTime = left.scheduledAtUtc.compareTo(right.scheduledAtUtc);
      return byTime != 0 ? byTime : left.id.compareTo(right.id);
    });
    return List.unmodifiable(result);
  }

  bool _matchesTitle(TimeEvent event, String? filter) =>
      filter == null ||
      filter.trim().isEmpty ||
      event.title.toLowerCase().contains(filter.trim().toLowerCase());
}
