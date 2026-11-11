import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

class SourceEntries extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get type => text()();
  TextColumn get timeZone => text()();
  TextColumn get city => text().nullable()();
  TextColumn get country => text().nullable()();
  TextColumn get websiteUrl => text().nullable()();
  TextColumn get websiteKeyword => text().nullable()();
  BoolColumn get websiteAutoScanEnabled =>
      boolean().withDefault(const Constant(false))();
  IntColumn get websiteAutoScanHour =>
      integer().withDefault(const Constant(9))();
  IntColumn get websiteAutoScanMinute =>
      integer().withDefault(const Constant(0))();
  TextColumn get websiteTimesJson => text().withDefault(const Constant('[]'))();
  TextColumn get websiteLastScanDateKey => text().nullable()();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  IntColumn get calculationMethod => integer()();
  TextColumn get manualAdjustmentsJson => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class RuleEntries extends Table {
  TextColumn get id => text()();
  TextColumn get sourceId => text()();
  TextColumn get titleFilter => text().nullable()();
  TextColumn get daysOfWeekJson => text()();
  IntColumn get nextNEvents => integer().nullable()();
  IntColumn get offsetMinutes => integer()();
  IntColumn get reminderCount => integer().withDefault(const Constant(1))();
  IntColumn get reminderIntervalMinutes =>
      integer().withDefault(const Constant(0))();
  IntColumn get reminderIntervalSeconds =>
      integer().withDefault(const Constant(0))();
  TextColumn get label => text()();
  TextColumn get sound => text()();
  BoolColumn get enabled => boolean()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class ImportedEventEntries extends Table {
  TextColumn get id => text()();
  TextColumn get sourceId => text()();
  TextColumn get title => text()();
  IntColumn get startAtUtc => integer()();
  TextColumn get sourceTimeZone => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class ScheduledAlarmEntries extends Table {
  TextColumn get id => text()();
  TextColumn get eventId => text()();
  TextColumn get ruleId => text()();
  IntColumn get scheduledAtUtc => integer()();
  TextColumn get sourceTimeZone => text()();
  TextColumn get label => text()();
  TextColumn get sound => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class SyncMetadataEntries extends Table {
  IntColumn get id => integer()();
  IntColumn get lastAttemptAtUtc => integer()();
  IntColumn get lastSuccessAtUtc => integer().nullable()();
  BoolColumn get succeeded => boolean()();
  TextColumn get message => text()();
  IntColumn get added => integer()();
  IntColumn get changed => integer()();
  IntColumn get removed => integer()();
  IntColumn get scheduledCount => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    SourceEntries,
    RuleEntries,
    ImportedEventEntries,
    ScheduledAlarmEntries,
    SyncMetadataEntries,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'scalarm'));

  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 5;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(ruleEntries, ruleEntries.reminderCount);
        await m.addColumn(ruleEntries, ruleEntries.reminderIntervalMinutes);
        await m.createTable(importedEventEntries);
      }
      if (from < 3) {
        await m.addColumn(sourceEntries, sourceEntries.websiteUrl);
        await m.addColumn(sourceEntries, sourceEntries.websiteKeyword);
      }
      if (from < 4) {
        await m.addColumn(ruleEntries, ruleEntries.reminderIntervalSeconds);
        await customStatement(
          'UPDATE rule_entries '
          'SET reminder_interval_seconds = reminder_interval_minutes * 60',
        );
      }
      if (from < 5) {
        await m.addColumn(sourceEntries, sourceEntries.websiteAutoScanEnabled);
        await m.addColumn(sourceEntries, sourceEntries.websiteAutoScanHour);
        await m.addColumn(sourceEntries, sourceEntries.websiteAutoScanMinute);
        await m.addColumn(sourceEntries, sourceEntries.websiteTimesJson);
        await m.addColumn(sourceEntries, sourceEntries.websiteLastScanDateKey);
      }
    },
  );
}
