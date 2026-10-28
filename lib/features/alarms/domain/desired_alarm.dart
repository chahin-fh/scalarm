class DesiredAlarm {
  const DesiredAlarm({
    required this.id,
    required this.eventId,
    required this.ruleId,
    required this.scheduledAtUtc,
    required this.label,
    required this.sound,
  });

  final String id;
  final String eventId;
  final String ruleId;
  final DateTime scheduledAtUtc;
  final String label;
  final String sound;

  bool hasSameScheduleAs(DesiredAlarm other) =>
      id == other.id &&
      eventId == other.eventId &&
      ruleId == other.ruleId &&
      scheduledAtUtc.isAtSameMomentAs(other.scheduledAtUtc) &&
      label == other.label &&
      sound == other.sound;
}
