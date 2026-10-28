import '../domain/alarm_scheduler.dart';
import '../domain/desired_alarm.dart';
import '../domain/scheduled_alarm.dart';

class IosAlarmScheduler implements AlarmScheduler {
  @override
  Future<void> schedule(DesiredAlarm alarm) =>
      throw UnsupportedError('iOS alarms will be implemented with AlarmKit.');

  @override
  Future<void> cancel(String alarmId) =>
      throw UnsupportedError('iOS alarms will be implemented with AlarmKit.');

  @override
  Future<List<ScheduledAlarm>> listScheduled() =>
      throw UnsupportedError('iOS alarms will be implemented with AlarmKit.');
}
