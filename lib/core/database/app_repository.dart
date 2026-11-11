import 'dart:convert';

import 'package:drift/drift.dart';

import '../../features/alarms/domain/scheduled_alarm.dart';
import '../../features/alarms/domain/sync_record.dart';
import '../../features/alarms/domain/sync_status_store.dart';
import '../../features/rules/domain/rule.dart' as domain;
import '../../features/sources/domain/source.dart';
import '../../features/sources/domain/time_event.dart';
import '../database/app_database.dart';

class AppRepository implements SyncStatusStore {
  AppRepository(this._database);

  final AppDatabase _database;

  Stream<List<Source>> watchSources() =>
      (_database.select(_database.sourceEntries)
            ..orderBy([(row) => OrderingTerm.asc(row.name)]))
          .watch()
          .map((rows) => rows.map(_sourceFromRow).toList());

  Future<List<Source>> getSources() async =>
      (await _database.select(_database.sourceEntries).get())
          .map(_sourceFromRow)
          .toList();

  Future<Source?> getSource(String sourceId) async {
    final row = await (_database.select(
      _database.sourceEntries,
    )..where((source) => source.id.equals(sourceId))).getSingleOrNull();
    return row == null ? null : _sourceFromRow(row);
  }

  Future<void> saveSource(Source source) async {
    await _database
        .into(_database.sourceEntries)
        .insertOnConflictUpdate(_sourceCompanion(source));
  }

  Future<void> saveSourceWithRules(
    Source source,
    Iterable<domain.Rule> rules,
  ) async {
    final alarmRules = rules.toList(growable: false);
    if (alarmRules.any((rule) => rule.sourceId != source.id)) {
      throw ArgumentError('Every alarm must belong to the saved source.');
    }
    await _database.transaction(() async {
      await _database
          .into(_database.sourceEntries)
          .insertOnConflictUpdate(_sourceCompanion(source));
      for (final rule in alarmRules) {
        await _database
            .into(_database.ruleEntries)
            .insertOnConflictUpdate(_ruleCompanion(rule));
      }
    });
  }

  Future<void> applyWebsiteScan({
    required String sourceId,
    required List<String> discoveredTimes,
    required Iterable<domain.Rule> updatedRules,
    required Iterable<String> removedRuleIds,
  }) async {
    final rules = updatedRules.toList(growable: false);
    final removedIds = removedRuleIds.toList(growable: false);
    if (rules.any((rule) => rule.sourceId != sourceId)) {
      throw ArgumentError('Every updated rule must belong to the source.');
    }
    await _database.transaction(() async {
      final updatedSource =
          await (_database.update(
            _database.sourceEntries,
          )..where((row) => row.id.equals(sourceId))).write(
            SourceEntriesCompanion(
              websiteTimesJson: Value(jsonEncode(discoveredTimes)),
            ),
          );
      if (updatedSource == 0) {
        throw StateError('Website source $sourceId was not found.');
      }
      for (final rule in rules) {
        await _database
            .into(_database.ruleEntries)
            .insertOnConflictUpdate(_ruleCompanion(rule));
      }
      if (removedIds.isNotEmpty) {
        await (_database.delete(
          _database.ruleEntries,
        )..where((row) => row.id.isIn(removedIds))).go();
      }
    });
  }

  Future<void> markWebsiteScanCompleted(
    String sourceId,
    String localDateKey,
  ) async {
    final updated =
        await (_database.update(
          _database.sourceEntries,
        )..where((row) => row.id.equals(sourceId))).write(
          SourceEntriesCompanion(websiteLastScanDateKey: Value(localDateKey)),
        );
    if (updated == 0) {
      throw StateError('Website source $sourceId was not found.');
    }
  }

  Future<void> updateSourceTimeZone(String sourceId, String timeZone) async {
    await (_database.update(_database.sourceEntries)
          ..where((row) => row.id.equals(sourceId)))
        .write(SourceEntriesCompanion(timeZone: Value(timeZone)));
  }

  Future<void> deleteSource(String sourceId) async {
    await _database.transaction(() async {
      await (_database.delete(
        _database.ruleEntries,
      )..where((row) => row.sourceId.equals(sourceId))).go();
      await (_database.delete(
        _database.importedEventEntries,
      )..where((row) => row.sourceId.equals(sourceId))).go();
      await (_database.delete(
        _database.sourceEntries,
      )..where((row) => row.id.equals(sourceId))).go();
    });
  }

  Stream<List<domain.Rule>> watchRules(String sourceId) =>
      (_database.select(_database.ruleEntries)
            ..where((row) => row.sourceId.equals(sourceId))
            ..orderBy([(row) => OrderingTerm.asc(row.id)]))
          .watch()
          .map((rows) => rows.map(_ruleFromRow).toList());

  Future<List<domain.Rule>> getRules({String? sourceId}) async {
    final query = _database.select(_database.ruleEntries);
    if (sourceId != null) {
      query.where((row) => row.sourceId.equals(sourceId));
    }
    return (await query.get()).map(_ruleFromRow).toList();
  }

  Future<void> saveRule(domain.Rule rule) async {
    await _database
        .into(_database.ruleEntries)
        .insertOnConflictUpdate(_ruleCompanion(rule));
  }

  Future<List<TimeEvent>> getImportedEvents({
    required String sourceId,
    required DateTime startAtUtc,
    required DateTime endAtUtc,
  }) async {
    if (!startAtUtc.isUtc ||
        !endAtUtc.isUtc ||
        !startAtUtc.isBefore(endAtUtc)) {
      throw ArgumentError(
        'Imported-event range must be a non-empty UTC range.',
      );
    }
    final rows =
        await (_database.select(_database.importedEventEntries)
              ..where(
                (row) =>
                    row.sourceId.equals(sourceId) &
                    row.startAtUtc.isBiggerOrEqualValue(
                      startAtUtc.millisecondsSinceEpoch,
                    ) &
                    row.startAtUtc.isSmallerThanValue(
                      endAtUtc.millisecondsSinceEpoch,
                    ),
              )
              ..orderBy([(row) => OrderingTerm.asc(row.startAtUtc)]))
            .get();
    return List.unmodifiable(
      rows.map(
        (row) => TimeEvent(
          id: row.id,
          title: row.title,
          sourceId: row.sourceId,
          startAtUtc: DateTime.fromMillisecondsSinceEpoch(
            row.startAtUtc,
            isUtc: true,
          ),
          sourceTimeZone: row.sourceTimeZone,
        ),
      ),
    );
  }

  Future<void> deleteRule(String ruleId) async {
    await (_database.delete(
      _database.ruleEntries,
    )..where((row) => row.id.equals(ruleId))).go();
  }

  Stream<List<ScheduledAlarm>> watchScheduledAlarms() =>
      (_database.select(_database.scheduledAlarmEntries)
            ..orderBy([(row) => OrderingTerm.asc(row.scheduledAtUtc)]))
          .watch()
          .map((rows) => rows.map(_scheduledAlarmFromRow).toList());

  Future<List<ScheduledAlarm>> getScheduledAlarms() async =>
      (await _database.select(_database.scheduledAlarmEntries).get())
          .map(_scheduledAlarmFromRow)
          .toList();

  Stream<SyncRecord?> watchSyncRecord() =>
      _database.select(_database.syncMetadataEntries).watch().map((rows) {
        final row = rows.isEmpty ? null : rows.single;
        if (row == null) return null;
        return SyncRecord(
          lastAttemptAtUtc: DateTime.fromMillisecondsSinceEpoch(
            row.lastAttemptAtUtc,
            isUtc: true,
          ),
          lastSuccessAtUtc: row.lastSuccessAtUtc == null
              ? null
              : DateTime.fromMillisecondsSinceEpoch(
                  row.lastSuccessAtUtc!,
                  isUtc: true,
                ),
          succeeded: row.succeeded,
          message: row.message,
          added: row.added,
          changed: row.changed,
          removed: row.removed,
          scheduledCount: row.scheduledCount,
        );
      });

  @override
  Future<SyncRecord?> read() async {
    final row = await _database
        .select(_database.syncMetadataEntries)
        .getSingleOrNull();
    if (row == null) return null;
    return SyncRecord(
      lastAttemptAtUtc: DateTime.fromMillisecondsSinceEpoch(
        row.lastAttemptAtUtc,
        isUtc: true,
      ),
      lastSuccessAtUtc: row.lastSuccessAtUtc == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(
              row.lastSuccessAtUtc!,
              isUtc: true,
            ),
      succeeded: row.succeeded,
      message: row.message,
      added: row.added,
      changed: row.changed,
      removed: row.removed,
      scheduledCount: row.scheduledCount,
    );
  }

  @override
  Future<void> save(
    SyncRecord record, {
    List<ScheduledAlarm>? scheduledAlarms,
  }) async {
    await _database.transaction(() async {
      await _database
          .into(_database.syncMetadataEntries)
          .insertOnConflictUpdate(
            SyncMetadataEntriesCompanion.insert(
              id: const Value(1),
              lastAttemptAtUtc: record.lastAttemptAtUtc.millisecondsSinceEpoch,
              lastSuccessAtUtc: Value(
                record.lastSuccessAtUtc?.millisecondsSinceEpoch,
              ),
              succeeded: record.succeeded,
              message: record.message,
              added: record.added,
              changed: record.changed,
              removed: record.removed,
              scheduledCount: record.scheduledCount,
            ),
          );
      if (scheduledAlarms != null) {
        await _database.delete(_database.scheduledAlarmEntries).go();
        if (scheduledAlarms.isNotEmpty) {
          await _database.batch((batch) {
            batch.insertAll(
              _database.scheduledAlarmEntries,
              scheduledAlarms
                  .map(_scheduledAlarmCompanion)
                  .toList(growable: false),
            );
          });
        }
      }
    });
  }

  Source _sourceFromRow(SourceEntry row) => Source(
    id: row.id,
    name: row.name,
    type: SourceType.values.byName(row.type),
    timeZone: row.timeZone,
    city: row.city,
    country: row.country,
    websiteUrl: row.websiteUrl,
    websiteKeyword: row.websiteKeyword,
    autoScanEnabled: row.websiteAutoScanEnabled,
    autoScanHour: row.websiteAutoScanHour,
    autoScanMinute: row.websiteAutoScanMinute,
    websiteTimes: (jsonDecode(row.websiteTimesJson) as List).cast<String>(),
    websiteLastScanDateKey: row.websiteLastScanDateKey,
    latitude: row.latitude,
    longitude: row.longitude,
    calculationMethod: row.calculationMethod,
    manualAdjustments: (jsonDecode(row.manualAdjustmentsJson) as Map).map(
      (key, value) => MapEntry(key as String, value as int),
    ),
  );

  domain.Rule _ruleFromRow(RuleEntry row) => domain.Rule(
    id: row.id,
    sourceId: row.sourceId,
    titleFilter: row.titleFilter,
    daysOfWeek: (jsonDecode(row.daysOfWeekJson) as List).cast<int>().toSet(),
    nextNEvents: row.nextNEvents,
    offsetMinutes: row.offsetMinutes,
    reminderCount: row.reminderCount,
    reminderIntervalSeconds: row.reminderIntervalSeconds,
    label: row.label,
    sound: row.sound,
    enabled: row.enabled,
  );

  ScheduledAlarm _scheduledAlarmFromRow(ScheduledAlarmEntry row) =>
      ScheduledAlarm(
        id: row.id,
        eventId: row.eventId,
        ruleId: row.ruleId,
        scheduledAtUtc: DateTime.fromMillisecondsSinceEpoch(
          row.scheduledAtUtc,
          isUtc: true,
        ),
        sourceTimeZone: row.sourceTimeZone,
        label: row.label,
        sound: row.sound,
      );

  ScheduledAlarmEntriesCompanion _scheduledAlarmCompanion(
    ScheduledAlarm alarm,
  ) => ScheduledAlarmEntriesCompanion.insert(
    id: alarm.id,
    eventId: alarm.eventId,
    ruleId: alarm.ruleId,
    scheduledAtUtc: alarm.scheduledAtUtc.millisecondsSinceEpoch,
    sourceTimeZone: alarm.sourceTimeZone,
    label: alarm.label,
    sound: alarm.sound,
  );

  SourceEntriesCompanion _sourceCompanion(Source source) =>
      SourceEntriesCompanion.insert(
        id: source.id,
        name: source.name,
        type: source.type.name,
        timeZone: source.timeZone,
        city: Value(source.city),
        country: Value(source.country),
        websiteUrl: Value(source.websiteUrl),
        websiteKeyword: Value(source.websiteKeyword),
        websiteAutoScanEnabled: Value(source.autoScanEnabled),
        websiteAutoScanHour: Value(source.autoScanHour),
        websiteAutoScanMinute: Value(source.autoScanMinute),
        websiteTimesJson: Value(jsonEncode(source.websiteTimes)),
        websiteLastScanDateKey: Value(source.websiteLastScanDateKey),
        latitude: Value(source.latitude),
        longitude: Value(source.longitude),
        calculationMethod: source.calculationMethod,
        manualAdjustmentsJson: jsonEncode(source.manualAdjustments),
      );

  RuleEntriesCompanion _ruleCompanion(domain.Rule rule) =>
      RuleEntriesCompanion.insert(
        id: rule.id,
        sourceId: rule.sourceId,
        titleFilter: Value(rule.titleFilter),
        daysOfWeekJson: jsonEncode(rule.daysOfWeek.toList()..sort()),
        nextNEvents: Value(rule.nextNEvents),
        offsetMinutes: rule.offsetMinutes,
        reminderCount: Value(rule.reminderCount),
        reminderIntervalMinutes: Value(rule.reminderIntervalMinutes),
        reminderIntervalSeconds: Value(rule.reminderIntervalSeconds),
        label: rule.label,
        sound: rule.sound,
        enabled: rule.enabled,
      );
}
