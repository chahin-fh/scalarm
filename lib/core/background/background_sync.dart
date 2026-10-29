import 'dart:developer' as developer;

import 'package:alarm/alarm.dart';
import 'package:flutter/widgets.dart';
import 'package:timezone/data/latest.dart' as timezone_data;
import 'package:workmanager/workmanager.dart';

import '../../features/alarms/data/android_alarm_scheduler.dart';
import '../../features/alarms/domain/sync_coordinator.dart';
import '../../features/alarms/domain/sync_engine.dart';
import '../../features/rules/domain/rules_engine.dart';
import '../../features/sources/data/app_time_source.dart';
import '../../features/sources/data/aladhan_source.dart';
import '../database/app_database.dart';
import '../database/app_repository.dart';

const dailySyncTaskName = 'timesync.daily.sync';
const dailySyncUniqueName = 'timesync.daily.sync.unique';

@pragma('vm:entry-point')
void callbackDispatcher() {
  WidgetsFlutterBinding.ensureInitialized();
  Workmanager().executeTask((taskName, inputData) async {
    if (taskName != dailySyncTaskName) return true;

    AppDatabase? database;
    try {
      timezone_data.initializeTimeZones();
      await Alarm.init();
      database = AppDatabase();
      final repository = AppRepository(database);
      final syncEngine = SyncEngine(
        scheduler: AndroidAlarmScheduler(),
        statusStore: repository,
      );
      final coordinator = SyncCoordinator(
        repository: repository,
        timeSource: AppTimeSource(
          aladhan: AladhanSource(),
          repository: repository,
        ),
        rulesEngine: const RulesEngine(),
        syncEngine: syncEngine,
      );
      await coordinator.syncNow();
      return true;
    } on Object catch (error, stackTrace) {
      developer.log(
        'Background alarm sync failed.',
        error: error,
        stackTrace: stackTrace,
        name: 'TimeSync',
      );
      return false;
    } finally {
      await database?.close();
    }
  });
}
