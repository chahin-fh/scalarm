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
import '../../features/sources/data/website_auto_scanner.dart';
import '../../features/sources/data/website_time_source.dart';
import '../database/app_database.dart';
import '../database/app_repository.dart';
import 'website_auto_scan_work.dart';

const dailySyncTaskName = 'scalarm.daily.sync';
const dailySyncUniqueName = 'scalarm.daily.sync.unique';

@pragma('vm:entry-point')
void callbackDispatcher() {
  WidgetsFlutterBinding.ensureInitialized();
  Workmanager().executeTask((taskName, inputData) async {
    if (taskName != dailySyncTaskName && taskName != websiteAutoScanTaskName) {
      return true;
    }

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
      if (taskName == websiteAutoScanTaskName) {
        await WebsiteAutoScanner(
          repository: repository,
          discoverTimes: (url) => WebsiteTimeSource().discoverTimes(url: url),
          sync: () async {
            await coordinator.syncNow();
          },
        ).scanDueWebsites();
      } else {
        await coordinator.syncNow();
      }
      return true;
    } on Object catch (error, stackTrace) {
      developer.log(
        'Background sync or website auto-scan failed.',
        error: error,
        stackTrace: stackTrace,
        name: 'scalarm',
      );
      return false;
    } finally {
      await database?.close();
    }
  });
}
