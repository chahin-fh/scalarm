import 'package:timezone/timezone.dart' as tz;

import '../domain/desired_alarm.dart';
import '../domain/scheduled_alarm.dart';

const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
const _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

/// Formats a scheduled instant in the source time zone.
///
/// Falls back to UTC when the persisted IANA identifier is unknown instead of
/// throwing while building the list.
String formatScheduledAlarm(
  ScheduledAlarm alarm, {
  bool includeTimeZone = false,
}) => _format(alarm.scheduledAtUtc, alarm.sourceTimeZone, includeTimeZone);

/// Formats a desired alarm (used by the 7-day preview) including its zone.
String formatDesiredAlarm(DesiredAlarm alarm) =>
    _format(alarm.scheduledAtUtc, alarm.sourceTimeZone, true);

String _format(DateTime scheduledAtUtc, String timeZone, bool includeTimeZone) {
  late final tz.TZDateTime local;
  try {
    local = tz.TZDateTime.from(scheduledAtUtc, tz.getLocation(timeZone));
  } on Object {
    local = tz.TZDateTime.from(scheduledAtUtc, tz.UTC);
  }
  final minute = local.minute.toString().padLeft(2, '0');
  final zone = includeTimeZone ? ' $timeZone' : '';
  return '${_weekdays[local.weekday - 1]}, ${local.day} '
      '${_months[local.month - 1]} · '
      '${local.hour.toString().padLeft(2, '0')}:$minute$zone';
}
