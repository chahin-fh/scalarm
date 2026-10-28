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

  bool matchesDesired(
    String desiredId,
    String desiredEventId,
    String desiredRuleId,
    DateTime desiredAtUtc,
    String desiredTimeZone,
    String desiredLabel,
    String desiredSound,
  ) =>
      id == desiredId &&
      eventId == desiredEventId &&
      ruleId == desiredRuleId &&
      scheduledAtUtc.isAtSameMomentAs(desiredAtUtc) &&
      sourceTimeZone == desiredTimeZone &&
      label == desiredLabel &&
      sound == desiredSound;
}
