import 'scheduled_alarm.dart';
import 'sync_record.dart';

abstract interface class SyncStatusStore {
  Future<void> save(SyncRecord record, {List<ScheduledAlarm>? scheduledAlarms});

  Future<SyncRecord?> read();
}
