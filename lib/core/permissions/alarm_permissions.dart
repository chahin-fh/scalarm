import 'package:permission_handler/permission_handler.dart';

class AlarmPermissionState {
  const AlarmPermissionState({
    required this.notificationsGranted,
    required this.exactAlarmsGranted,
  });

  final bool notificationsGranted;
  final bool exactAlarmsGranted;

  bool get allGranted => notificationsGranted && exactAlarmsGranted;

  static Future<AlarmPermissionState> check() async => AlarmPermissionState(
    notificationsGranted: await Permission.notification.isGranted,
    exactAlarmsGranted: await Permission.scheduleExactAlarm.isGranted,
  );

  static Future<AlarmPermissionState> request() async {
    final notificationStatus = await Permission.notification.request();
    final exactAlarmStatus = await Permission.scheduleExactAlarm.request();
    return AlarmPermissionState(
      notificationsGranted: notificationStatus.isGranted,
      exactAlarmsGranted: exactAlarmStatus.isGranted,
    );
  }
}
