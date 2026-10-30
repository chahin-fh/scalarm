import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/alarms/data/android_alarm_scheduler.dart';
import '../features/alarms/data/ios_alarm_scheduler.dart';
import '../features/alarms/domain/alarm_scheduler.dart';
import '../features/alarms/domain/desired_alarm.dart';
import '../features/alarms/domain/sync_coordinator.dart';
import '../features/alarms/domain/sync_engine.dart';
import '../features/alarms/domain/sync_record.dart';
import '../features/alarms/domain/scheduled_alarm.dart';
import '../features/rules/domain/rule.dart';
import '../features/rules/domain/rules_engine.dart';
import '../features/sources/data/aladhan_source.dart';
import '../features/sources/data/app_time_source.dart';
import '../features/sources/data/website_time_source.dart';
import '../features/sources/domain/source.dart';
import '../features/sources/domain/time_source.dart';
import 'database/app_database.dart';
import 'database/app_repository.dart';
import 'permissions/alarm_permissions.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(() => database.close());
  return database;
});

final appRepositoryProvider = Provider<AppRepository>(
  (ref) => AppRepository(ref.watch(appDatabaseProvider)),
);

final timeSourceProvider = Provider<TimeSource>((ref) {
  return AppTimeSource(
    aladhan: ref.watch(aladhanSourceProvider),
    repository: ref.watch(appRepositoryProvider),
    website: ref.watch(websiteTimeSourceProvider),
  );
});

final aladhanSourceProvider = Provider<AladhanSource>((ref) => AladhanSource());

final websiteTimeSourceProvider = Provider<WebsiteTimeSource>(
  (ref) => WebsiteTimeSource(),
);

final rulesEngineProvider = Provider<RulesEngine>((ref) => const RulesEngine());

final alarmSchedulerProvider = Provider<AlarmScheduler>((ref) {
  if (Platform.isAndroid) return AndroidAlarmScheduler();
  return IosAlarmScheduler();
});

final syncEngineProvider = Provider<SyncEngine>((ref) {
  final repository = ref.watch(appRepositoryProvider);
  return SyncEngine(
    scheduler: ref.watch(alarmSchedulerProvider),
    statusStore: repository,
  );
});

final syncCoordinatorProvider = Provider<SyncCoordinator>((ref) {
  return SyncCoordinator(
    repository: ref.watch(appRepositoryProvider),
    timeSource: ref.watch(timeSourceProvider),
    rulesEngine: ref.watch(rulesEngineProvider),
    syncEngine: ref.watch(syncEngineProvider),
  );
});

final sourcesProvider = StreamProvider<List<Source>>(
  (ref) => ref.watch(appRepositoryProvider).watchSources(),
);

final rulesProvider = StreamProvider.family<List<Rule>, String>(
  (ref, sourceId) => ref.watch(appRepositoryProvider).watchRules(sourceId),
);

final scheduledAlarmsProvider = FutureProvider<List<ScheduledAlarm>>(
  (ref) => ref.watch(alarmSchedulerProvider).listScheduled(),
);

final syncRecordProvider = StreamProvider<SyncRecord?>(
  (ref) => ref.watch(appRepositoryProvider).watchSyncRecord(),
);

final previewProvider = FutureProvider.family<List<DesiredAlarm>, String>((
  ref,
  sourceId,
) {
  ref.watch(rulesProvider(sourceId));
  return ref.watch(syncCoordinatorProvider).preview(sourceId);
});

final alarmPermissionsProvider = FutureProvider<AlarmPermissionState>(
  (ref) => AlarmPermissionState.check(),
);
