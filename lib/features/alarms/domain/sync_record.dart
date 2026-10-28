class SyncRecord {
  const SyncRecord({
    required this.lastAttemptAtUtc,
    required this.lastSuccessAtUtc,
    required this.succeeded,
    required this.message,
    required this.added,
    required this.changed,
    required this.removed,
    required this.scheduledCount,
  });

  final DateTime lastAttemptAtUtc;
  final DateTime? lastSuccessAtUtc;
  final bool succeeded;
  final String message;
  final int added;
  final int changed;
  final int removed;
  final int scheduledCount;

  bool hasWarningAt(DateTime nowUtc) =>
      !succeeded ||
      lastSuccessAtUtc == null ||
      nowUtc.difference(lastSuccessAtUtc!) > const Duration(hours: 24);
}
