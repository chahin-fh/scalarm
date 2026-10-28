class Rule {
  Rule({
    required this.id,
    required this.sourceId,
    required Set<int> daysOfWeek,
    required this.offsetMinutes,
    required this.label,
    this.titleFilter,
    this.nextNEvents,
    this.sound = 'default',
    this.enabled = true,
  }) : daysOfWeek = Set.unmodifiable(daysOfWeek) {
    if (this.daysOfWeek.any(
      (day) => day < DateTime.monday || day > DateTime.sunday,
    )) {
      throw ArgumentError.value(
        daysOfWeek,
        'daysOfWeek',
        'Expected weekdays 1-7.',
      );
    }
    if (nextNEvents != null && nextNEvents! < 1) {
      throw ArgumentError.value(
        nextNEvents,
        'nextNEvents',
        'Must be positive.',
      );
    }
  }

  final String id;
  final String sourceId;
  final String? titleFilter;
  final Set<int> daysOfWeek;
  final int? nextNEvents;
  final int offsetMinutes;
  final String label;
  final String sound;
  final bool enabled;
}
