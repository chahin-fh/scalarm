import 'desired_alarm.dart';
import 'scheduled_alarm.dart';

abstract interface class AlarmScheduler {
  Future<void> schedule(DesiredAlarm alarm);

  Future<void> cancel(String alarmId);

  Future<List<ScheduledAlarm>> listScheduled();
}

/// Optional capability for schedulers that require a platform permission
/// preflight. The sync engine invokes this once per run so a revoked
/// permission fails the sync before any alarm is mutated.
abstract interface class AlarmPermissionGate {
  Future<void> ensureCanSchedule();
}
