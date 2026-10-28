class ScheduledAlarm {
  const ScheduledAlarm({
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

  bool matchesDesired(
    String desiredId,
    String desiredEventId,
    String desiredRuleId,
    DateTime desiredAtUtc,
    String desiredLabel,
    String desiredSound,
  ) =>
      id == desiredId &&
      eventId == desiredEventId &&
      ruleId == desiredRuleId &&
      scheduledAtUtc.isAtSameMomentAs(desiredAtUtc) &&
      label == desiredLabel &&
      sound == desiredSound;
}
