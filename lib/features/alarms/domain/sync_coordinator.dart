import 'dart:async';

import '../../../core/database/app_repository.dart';
import '../../rules/domain/rules_engine.dart';
import '../../sources/domain/time_event.dart';
import '../../sources/domain/time_source.dart';
import 'desired_alarm.dart';
import 'sync_engine.dart';
import 'sync_record.dart';

class SyncCoordinator {
  SyncCoordinator({
    required this.repository,
    required this.timeSource,
    required this.rulesEngine,
    required this.syncEngine,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  static const alarmWindow = Duration(days: 7);
  final AppRepository repository;
  final TimeSource timeSource;
  final RulesEngine rulesEngine;
  final SyncEngine syncEngine;
  final DateTime Function() _clock;

  /// Tail of the sync queue. A sync is a read-modify-write pass over the
  /// native alarm schedule, so overlapping runs (button, auto-scan, source
  /// edit, WorkManager) could cancel each other's additions. Runs are queued
  /// instead of joined: a caller that queued after a database edit must see
  /// that edit.
  Future<void> _syncTail = Future<void>.value();

  Future<SyncRecord> syncNow() async {
    final previous = _syncTail;
    final gate = Completer<void>();
    _syncTail = gate.future;
    await previous;
    try {
      return await _syncOnce();
    } finally {
      gate.complete();
    }
  }

  Future<List<DesiredAlarm>> preview(String sourceId) async {
    final nowUtc = _clock().toUtc();
    return _desiredAlarms(nowUtc: nowUtc, sourceId: sourceId);
  }

  Future<SyncRecord> _syncOnce() async {
    final nowUtc = _clock().toUtc();
    late final List<DesiredAlarm> desired;
    try {
      desired = await _desiredAlarms(nowUtc: nowUtc);
    } on Object catch (error, stackTrace) {
      await _recordFetchFailure(nowUtc, error);
      Error.throwWithStackTrace(error, stackTrace);
    }
    return syncEngine.sync(desired);
  }

  Future<void> _recordFetchFailure(DateTime nowUtc, Object error) async {
    try {
      final previous = await repository.read();
      await repository.save(
        SyncRecord(
          lastAttemptAtUtc: nowUtc,
          lastSuccessAtUtc: previous?.lastSuccessAtUtc,
          succeeded: false,
          message: error.toString(),
          added: 0,
          changed: 0,
          removed: 0,
          scheduledCount: previous?.scheduledCount ?? 0,
        ),
      );
    } on Object {
      // Best effort: the fetch error is the one the caller needs.
    }
  }

  Future<List<DesiredAlarm>> _desiredAlarms({
    required DateTime nowUtc,
    String? sourceId,
  }) async {
    final sources = await repository.getSources();
    final rules = (await repository.getRules(sourceId: sourceId))
        .where((rule) => rule.enabled)
        .toList();
    if (sourceId != null && !sources.any((source) => source.id == sourceId)) {
      throw StateError('Source $sourceId was not found.');
    }

    final events = <TimeEvent>[];
    for (final source in sources.where(
      (item) => sourceId == null || item.id == sourceId,
    )) {
      final sourceRules = rules
          .where((rule) => rule.sourceId == source.id)
          .toList();
      if (sourceRules.isEmpty) continue;

      final offsets = sourceRules.expand(
        (rule) => [
          rule.offsetMinutes * 60,
          rule.offsetMinutes * 60 +
              (rule.reminderCount - 1) * rule.reminderIntervalSeconds,
        ],
      );
      final minOffset = offsets.reduce(
        (left, right) => left < right ? left : right,
      );
      final maxOffset = offsets.reduce(
        (left, right) => left > right ? left : right,
      );
      final List<TimeEvent> sourceEvents;
      try {
        sourceEvents = await timeSource.getEvents(
          source: source,
          startAtUtc: nowUtc.subtract(Duration(seconds: maxOffset)),
          endAtUtc: nowUtc
              .add(alarmWindow)
              .subtract(Duration(seconds: minOffset)),
        );
      } on Object catch (error, stackTrace) {
        // Include the source in the failure so the UI explains which one
        // blocked the sync. All alarms for every source are left untouched.
        Error.throwWithStackTrace(
          StateError(
            'Could not read ${source.type.name} source "${source.name}": '
            '$error',
          ),
          stackTrace,
        );
      }
      if (sourceEvents.isNotEmpty &&
          source.timeZone != sourceEvents.first.sourceTimeZone) {
        await repository.updateSourceTimeZone(
          source.id,
          sourceEvents.first.sourceTimeZone,
        );
      }
      events.addAll(sourceEvents);
    }

    return rulesEngine.generate(
      events: events,
      rules: rules,
      nowUtc: nowUtc,
      window: alarmWindow,
    );
  }
}
