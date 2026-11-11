import 'package:flutter/foundation.dart';
import 'package:workmanager/workmanager.dart';

import '../../features/sources/domain/source.dart';
import '../database/app_repository.dart';

const websiteAutoScanTaskName = 'scalarm.website.auto.scan';
const websiteAutoScanUniqueName = 'scalarm.website.auto.scan.unique';

bool get websiteAutoScanSupported =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

Future<void> refreshWebsiteAutoScanWork(AppRepository repository) async {
  if (!websiteAutoScanSupported) return;

  final hasEnabledWebsite = (await repository.getSources()).any(
    (source) => source.type == SourceType.website && source.autoScanEnabled,
  );
  final workmanager = Workmanager();
  if (hasEnabledWebsite) {
    await workmanager.registerPeriodicTask(
      websiteAutoScanUniqueName,
      websiteAutoScanTaskName,
      frequency: const Duration(minutes: 15),
      existingWorkPolicy: ExistingPeriodicWorkPolicy.update,
    );
  } else {
    await workmanager.cancelByUniqueName(websiteAutoScanUniqueName);
  }
}
