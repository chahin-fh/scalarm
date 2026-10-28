import 'desired_alarm.dart';
import 'scheduled_alarm.dart';

abstract interface class AlarmScheduler {
  Future<void> schedule(DesiredAlarm alarm);

  Future<void> cancel(String alarmId);

  Future<List<ScheduledAlarm>> listScheduled();
}
