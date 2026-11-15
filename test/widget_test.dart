import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:scalarm/core/permissions/alarm_permissions.dart';
import 'package:scalarm/core/providers.dart';
import 'package:scalarm/features/alarms/domain/scheduled_alarm.dart';
import 'package:scalarm/features/alarms/domain/sync_record.dart';
import 'package:scalarm/features/sources/domain/source.dart';
import 'package:scalarm/features/sources/presentation/time_sync_app.dart';

void main() {
  testWidgets('shows the two MVP navigation destinations', (tester) async {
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
        child: const ScalarmApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('scalarm'), findsOneWidget);
    expect(find.text('Sources'), findsOneWidget);
    expect(find.text('Rules'), findsNothing);
    expect(find.text('Alarms'), findsOneWidget);
    expect(find.text('Import'), findsNothing);
    expect(find.text('Your sources'), findsOneWidget);
    expect(find.text('Add website source'), findsOneWidget);
    expect(find.text('Add Aladhan source'), findsNothing);
  });
}
