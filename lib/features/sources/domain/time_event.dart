class TimeEvent {
  const TimeEvent({
    required this.id,
    required this.title,
    required this.sourceId,
    required this.startAtUtc,
    required this.sourceTimeZone,
    this.stableAlarmKey,
  });

  final String id;
  final String title;
  final String sourceId;
  final DateTime startAtUtc;
  final String sourceTimeZone;
  final String? stableAlarmKey;
}
