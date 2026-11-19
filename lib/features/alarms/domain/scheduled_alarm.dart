import 'desired_alarm.dart';

class ScheduledAlarm {
  const ScheduledAlarm({
    required this.id,
    required this.eventId,
    required this.ruleId,
    required this.scheduledAtUtc,
    required this.sourceTimeZone,
    required this.label,
    required this.sound,
  });

  final String id;
  final String eventId;
  final String ruleId;
  final DateTime scheduledAtUtc;
  final String sourceTimeZone;
  final String label;
  final String sound;

  bool matchesDesired(DesiredAlarm desired) =>
      id == desired.id &&
      eventId == desired.eventId &&
      ruleId == desired.ruleId &&
      scheduledAtUtc.isAtSameMomentAs(desired.scheduledAtUtc) &&
      sourceTimeZone == desired.sourceTimeZone &&
      label == desired.label &&
      sound == desired.sound;
}
