import 'dart:io';

import 'package:alarm/alarm.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/data/latest.dart' as timezone_data;
import 'package:workmanager/workmanager.dart';

import 'core/background/background_sync.dart';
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
  }
  runApp(const ProviderScope(child: TimeSyncApp()));
}
