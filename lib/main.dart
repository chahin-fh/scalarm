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
    await Alarm.init();
    await Workmanager().initialize(callbackDispatcher);
    await Workmanager().registerPeriodicTask(
      dailySyncUniqueName,
      dailySyncTaskName,
      frequency: const Duration(days: 1),
      existingWorkPolicy: ExistingPeriodicWorkPolicy.update,
    );
    final database = AppDatabase();
    try {
      await refreshWebsiteAutoScanWork(AppRepository(database));
    } finally {
      await database.close();
    }
  }
  runApp(const ProviderScope(child: ScalarmApp()));
}
