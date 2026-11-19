import 'dart:developer' as developer;
import 'dart:io';

import 'package:alarm/alarm.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/data/latest.dart' as timezone_data;
import 'package:workmanager/workmanager.dart';

import 'core/background/background_sync.dart';
import 'core/background/website_auto_scan_work.dart';
import 'core/database/app_database.dart';
import 'core/database/app_repository.dart';
import 'features/sources/presentation/time_sync_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  timezone_data.initializeTimeZones();
  if (Platform.isAndroid) {
    // Initialization failures should still let the user reach the UI and see
    // the sync/permission warnings instead of a blank launch.
    try {
      await Alarm.init();
    } on Object catch (error, stackTrace) {
      developer.log(
        'Alarm initialization failed.',
        error: error,
        stackTrace: stackTrace,
        name: 'scalarm',
      );
    }
    try {
      await Workmanager().initialize(callbackDispatcher);
      await Workmanager().registerPeriodicTask(
        dailySyncUniqueName,
        dailySyncTaskName,
        frequency: const Duration(days: 1),
        existingWorkPolicy: ExistingPeriodicWorkPolicy.update,
      );
    } on Object catch (error, stackTrace) {
      developer.log(
        'Background sync registration failed.',
        error: error,
        stackTrace: stackTrace,
        name: 'scalarm',
      );
    }
    final database = AppDatabase();
    try {
      await refreshWebsiteAutoScanWork(AppRepository(database));
    } on Object catch (error, stackTrace) {
      developer.log(
        'Website auto-scan registration failed.',
        error: error,
        stackTrace: stackTrace,
        name: 'scalarm',
      );
    } finally {
      await database.close();
    }
  }
  runApp(const ProviderScope(child: ScalarmApp()));
}
