import 'dart:convert';

import 'package:alarm/alarm.dart';
import 'package:permission_handler/permission_handler.dart';

import '../domain/alarm_scheduler.dart';
import '../domain/desired_alarm.dart';
import '../domain/scheduled_alarm.dart';

class AndroidAlarmScheduler implements AlarmScheduler {
  static const _payloadPrefix = 'timesync:';
  static const _notificationStopLabel = 'Stop';

  @override
  Future<void> schedule(DesiredAlarm alarm) async {
    final notificationPermission = await Permission.notification.status;
    if (!notificationPermission.isGranted) {
      throw StateError(
        'Notification permission is required to schedule alarms.',
      );
    }
    final exactAlarmPermission = await Permission.scheduleExactAlarm.status;
    if (!exactAlarmPermission.isGranted) {
      throw StateError(
        'Exact-alarm permission is required to schedule alarms.',
      );
    }

    final numericId = _numericId(alarm.id);
    final existing = await Alarm.getAlarms();
    for (final settings in existing.where((item) => item.id == numericId)) {
      final existingPayload = settings.payload;
      if (existingPayload == null ||
          !existingPayload.startsWith(_payloadPrefix) ||
          _readPayload(existingPayload)['id'] != alarm.id) {
        throw StateError('Alarm ID collision for ${alarm.id}.');
      }
    }

    final payload = jsonEncode({
      'id': alarm.id,
      'eventId': alarm.eventId,
      'ruleId': alarm.ruleId,
      'sourceTimeZone': alarm.sourceTimeZone,
      'sound': alarm.sound,
    });
    final success = await Alarm.set(
      alarmSettings: AlarmSettings(
        id: numericId,
        dateTime: alarm.scheduledAtUtc,
        assetAudioPath: alarm.sound == 'default' ? null : alarm.sound,
        notificationSettings: NotificationSettings(
          title: alarm.label,
          body: alarm.label,
          stopButton: _notificationStopLabel,
        ),
        volumeSettings: const VolumeSettings.fixed(),
        payload: '$_payloadPrefix$payload',
        warningNotificationOnKill: false,
        allowSameSecondScheduling: true,
        androidFullScreenIntent: true,
        androidAlarmClock: true,
      ),
    );
    if (!success) {
      throw StateError('Android failed to schedule alarm ${alarm.id}.');
    }
  }

  @override
  Future<void> cancel(String alarmId) async {
    final numericId = _numericId(alarmId);
    final existing = await Alarm.getAlarms();
    final match = existing.where((item) => item.id == numericId).toList();
    if (match.isEmpty) return;
    final payload = match.single.payload;
    if (payload == null ||
        !payload.startsWith(_payloadPrefix) ||
        _readPayload(payload)['id'] != alarmId) {
      throw StateError('Refusing to cancel an alarm not owned by TimeSync.');
    }
    if (!await Alarm.stop(numericId)) {
      throw StateError('Android failed to cancel alarm $alarmId.');
    }
  }

  @override
  Future<List<ScheduledAlarm>> listScheduled() async {
    final scheduled = <ScheduledAlarm>[];
    for (final settings in await Alarm.getAlarms()) {
      final payload = settings.payload;
      if (payload == null || !payload.startsWith(_payloadPrefix)) continue;
      final data = _readPayload(payload);
      scheduled.add(
        ScheduledAlarm(
          id: _payloadString(data, 'id'),
          eventId: _payloadString(data, 'eventId'),
          ruleId: _payloadString(data, 'ruleId'),
          scheduledAtUtc: settings.dateTime.toUtc(),
          sourceTimeZone: _payloadString(data, 'sourceTimeZone'),
          label: settings.notificationSettings.title,
          sound: _payloadString(data, 'sound'),
        ),
      );
    }
    return List.unmodifiable(scheduled);
  }

  int _numericId(String id) {
    var hash = 0x811c9dc5;
    for (final byte in utf8.encode(id)) {
      hash = ((hash ^ byte) * 0x01000193) & 0xffffffff;
    }
    final positive = hash & 0x7fffffff;
    return positive == 0 ? 1 : positive;
  }

  Map<String, dynamic> _readPayload(String payload) {
    final value = jsonDecode(payload.substring(_payloadPrefix.length));
    if (value is Map<String, dynamic>) return value;
    throw const FormatException('TimeSync alarm payload must be an object.');
  }

  String _payloadString(Map<String, dynamic> data, String key) {
    final value = data[key];
    if (value is String) return value;
    throw FormatException('TimeSync alarm payload field "$key" is invalid.');
  }
}
