import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timesync/core/permissions/alarm_permissions.dart';
import 'package:timesync/core/providers.dart';
import 'package:timesync/features/alarms/domain/scheduled_alarm.dart';
import 'package:timesync/features/alarms/domain/sync_record.dart';
import 'package:timesync/features/sources/domain/source.dart';
import 'package:timesync/features/sources/presentation/time_sync_app.dart';

void main() {
  testWidgets('shows the three MVP navigation destinations', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sourcesProvider.overrideWith((ref) => Stream.value(<Source>[])),
          scheduledAlarmsProvider.overrideWith(
            (ref) async => <ScheduledAlarm>[],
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
        child: const TimeSyncApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('TimeSync'), findsOneWidget);
    expect(find.text('Sources'), findsOneWidget);
    expect(find.text('Rules'), findsOneWidget);
    expect(find.text('Alarms'), findsOneWidget);
    expect(find.text('Import'), findsNothing);
    expect(find.text('Your sources'), findsOneWidget);
    expect(find.text('Add website source'), findsOneWidget);
  });
}
