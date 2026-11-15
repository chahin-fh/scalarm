import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scalarm/core/permissions/alarm_permissions.dart';
import 'package:scalarm/core/providers.dart';
import 'package:scalarm/features/alarms/domain/alarm_scheduler.dart';
import 'package:scalarm/features/alarms/domain/desired_alarm.dart';
import 'package:scalarm/features/alarms/domain/scheduled_alarm.dart';
import 'package:scalarm/features/alarms/domain/sync_record.dart';
import 'package:scalarm/features/alarms/presentation/alarms_screen.dart';
import 'package:timezone/data/latest.dart' as timezone_data;

void main() {
  setUpAll(timezone_data.initializeTimeZones);

  testWidgets('deletes a scheduled alarm after confirmation', (tester) async {
    final scheduler = _FakeAlarmScheduler()
      ..alarms['alarm-1'] = ScheduledAlarm(
        id: 'alarm-1',
        eventId: 'event-1',
        ruleId: 'rule-1',
        scheduledAtUtc: DateTime.utc(2026, 11, 16, 5),
        sourceTimeZone: 'Etc/UTC',
        label: 'Morning',
        sound: 'default',
      );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          alarmSchedulerProvider.overrideWith((ref) => scheduler),
          scheduledAlarmsProvider.overrideWith(
            (ref) => ref.watch(alarmSchedulerProvider).listScheduled(),
          ),
          syncRecordProvider.overrideWith(
            (ref) => Stream<SyncRecord?>.value(null),
          ),
          alarmPermissionsProvider.overrideWith(
            (ref) async => const AlarmPermissionState(
              notificationsGranted: true,
              exactAlarmsGranted: true,
            ),
          ),
        ],
        child: const MaterialApp(home: Scaffold(body: AlarmsScreen())),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Morning'), findsOneWidget);
    await tester.tap(find.byTooltip('Delete alarm'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
    await tester.pumpAndSettle();

    expect(scheduler.cancelledIds, ['alarm-1']);
    expect(find.text('Morning'), findsNothing);
  });
}

class _FakeAlarmScheduler implements AlarmScheduler {
  final alarms = <String, ScheduledAlarm>{};
  final cancelledIds = <String>[];

  @override
  Future<void> cancel(String alarmId) async {
    cancelledIds.add(alarmId);
    alarms.remove(alarmId);
  }

  @override
  Future<List<ScheduledAlarm>> listScheduled() async =>
      List.unmodifiable(alarms.values);

  @override
  Future<void> schedule(DesiredAlarm alarm) async {
    throw UnimplementedError();
  }
}
