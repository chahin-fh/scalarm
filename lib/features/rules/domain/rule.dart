class Rule {
  Rule({
    required this.id,
    required this.sourceId,
    required Set<int> daysOfWeek,
    required this.offsetMinutes,
    required this.label,
    this.titleFilter,
    this.nextNEvents,
    this.reminderCount = 1,
    int reminderIntervalMinutes = 0,
    int? reminderIntervalSeconds,
    this.sound = 'default',
    this.enabled = true,
  }) : reminderIntervalSeconds =
           reminderIntervalSeconds ?? reminderIntervalMinutes * 60,
       daysOfWeek = Set.unmodifiable(daysOfWeek) {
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
    if (reminderCount < 1) {
      throw ArgumentError.value(
        reminderCount,
        'reminderCount',
        'Must be positive.',
      );
    }
    if (this.reminderIntervalSeconds < 0 ||
        (reminderCount > 1 && this.reminderIntervalSeconds == 0)) {
      throw ArgumentError.value(
        this.reminderIntervalSeconds,
        'reminderIntervalSeconds',
        'Must be positive when multiple reminders are enabled.',
      );
    }
  }

  final String id;
  final String sourceId;
  final String? titleFilter;
  final Set<int> daysOfWeek;
  final int? nextNEvents;
  final int offsetMinutes;
  final int reminderCount;
  final int reminderIntervalSeconds;
  int get reminderIntervalMinutes => reminderIntervalSeconds ~/ 60;
  final String label;
  final String sound;
  final bool enabled;
}

enum ReminderIntervalUnit {
  seconds(1, 'Seconds'),
  minutes(60, 'Minutes'),
  hours(3600, 'Hours');

  const ReminderIntervalUnit(this.secondsPerUnit, this.label);

  final int secondsPerUnit;
  final String label;
}
