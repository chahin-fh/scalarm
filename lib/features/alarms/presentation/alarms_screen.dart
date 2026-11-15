import 'dart:async';

import 'package:alarm/alarm.dart';
import 'package:alarm/utils/alarm_set.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../../core/providers.dart';
import '../../../core/permissions/alarm_permissions.dart';
import '../domain/scheduled_alarm.dart';
import '../domain/sync_record.dart';

class AlarmsScreen extends ConsumerStatefulWidget {
  const AlarmsScreen({super.key});

  @override
  ConsumerState<AlarmsScreen> createState() => _AlarmsScreenState();
}

class _AlarmsScreenState extends ConsumerState<AlarmsScreen>
    with WidgetsBindingObserver {
  bool _syncing = false;
  bool _requestingPermissions = false;
  final Set<String> _deletingAlarmIds = {};
  late final StreamSubscription<AlarmSet> _alarmSubscription;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _alarmSubscription = Alarm.scheduled.listen((_) {
      ref.invalidate(scheduledAlarmsProvider);
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      ref.invalidate(scheduledAlarmsProvider);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _alarmSubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final alarms = ref.watch(scheduledAlarmsProvider);
    final record = ref.watch(syncRecordProvider);
    final permissions = ref.watch(alarmPermissionsProvider);
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Alarms', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 6),
          const Text('Scheduled alarms in the rolling 7-day window.'),
          const SizedBox(height: 12),
          permissions.when(
            loading: () => const LinearProgressIndicator(),
            error: (error, _) => _InfoCard(
              message: 'Alarm permissions could not be checked: $error',
              isWarning: true,
            ),
            data: (state) => state.allGranted
                ? const SizedBox.shrink()
                : _PermissionCard(
                    state: state,
                    busy: _requestingPermissions,
                    onRequest: _requestPermissions,
                  ),
          ),
          const SizedBox(height: 8),
          record.when(
            loading: () => const LinearProgressIndicator(),
            error: (error, _) => _InfoCard(
              message: 'Sync status could not be loaded: $error',
              isWarning: true,
            ),
            data: (value) => _SyncStatus(record: value),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _syncing ? null : _syncNow,
              icon: _syncing
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.sync),
              label: Text(_syncing ? 'Syncing…' : 'Sync now'),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: alarms.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => _InfoCard(
                message: 'Scheduled alarms could not be loaded: $error',
                isWarning: true,
              ),
              data: (items) => items.isEmpty
                  ? const Center(
                      child: Text(
                        'No alarms scheduled.\nAdd a source, set up alarms, then sync.',
                        textAlign: TextAlign.center,
                      ),
                    )
                  : ListView.separated(
                      itemCount: items.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final alarm = items[index];
                        return _AlarmCard(
                          alarm: alarm,
                          deleting: _deletingAlarmIds.contains(alarm.id),
                          onDelete: () => _deleteAlarm(alarm),
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _requestPermissions() async {
    setState(() => _requestingPermissions = true);
    try {
      await AlarmPermissionState.request();
      ref.invalidate(alarmPermissionsProvider);
    } on Object catch (error) {
      if (mounted) {
        _showMessage('Could not request alarm permissions: $error');
      }
    } finally {
      if (mounted) setState(() => _requestingPermissions = false);
    }
  }

  Future<void> _syncNow() async {
    setState(() => _syncing = true);
    try {
      final permissions = await AlarmPermissionState.check();
      if (!permissions.allGranted) {
        final requested = await AlarmPermissionState.request();
        ref.invalidate(alarmPermissionsProvider);
        if (!requested.allGranted) {
          _showMessage(
            'Grant notifications and exact-alarm access before syncing.',
          );
          return;
        }
      }
      await ref.read(syncCoordinatorProvider).syncNow();
      ref.invalidate(scheduledAlarmsProvider);
    } on Object catch (error) {
      if (mounted) _showMessage('Sync failed: $error');
    } finally {
      if (mounted) setState(() => _syncing = false);
    }
  }

  Future<void> _deleteAlarm(ScheduledAlarm alarm) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete alarm?'),
        content: Text(
          'Delete "${alarm.label}" scheduled for ${_formatAlarm(alarm)}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _deletingAlarmIds.add(alarm.id));
    try {
      await ref.read(alarmSchedulerProvider).cancel(alarm.id);
      ref.invalidate(scheduledAlarmsProvider);
    } on Object catch (error) {
      if (mounted) _showMessage('Could not delete alarm: $error');
    } finally {
      if (mounted) setState(() => _deletingAlarmIds.remove(alarm.id));
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}

class _PermissionCard extends StatelessWidget {
  const _PermissionCard({
    required this.state,
    required this.busy,
    required this.onRequest,
  });

  final AlarmPermissionState state;
  final bool busy;
  final VoidCallback onRequest;

  @override
  Widget build(BuildContext context) => Card(
    color: Theme.of(context).colorScheme.errorContainer,
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Alarm permissions needed'),
          Text(
            'Notifications: ${state.notificationsGranted ? 'granted' : 'not granted'}'
            ' · Exact alarms: ${state.exactAlarmsGranted ? 'granted' : 'not granted'}',
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: busy ? null : onRequest,
              child: Text(busy ? 'Opening settings…' : 'Grant permissions'),
            ),
          ),
        ],
      ),
    ),
  );
}

class _SyncStatus extends StatelessWidget {
  const _SyncStatus({required this.record});

  final SyncRecord? record;

  @override
  Widget build(BuildContext context) {
    final value = record;
    if (value == null) {
      return const _InfoCard(message: 'Not synced yet.', isWarning: true);
    }
    final stale = value.hasWarningAt(DateTime.now().toUtc());
    final message = !value.succeeded
        ? 'Last sync failed: ${value.message}'
              '${value.lastSuccessAtUtc == null ? ' No successful sync yet.' : ' Last success: ${_formatPhoneTime(value.lastSuccessAtUtc!)}.'}'
        : stale
        ? 'Last successful sync (${_formatPhoneTime(value.lastSuccessAtUtc!)}) is older than 24 hours.'
        : 'Last synced ${_formatPhoneTime(value.lastSuccessAtUtc!)}'
              ' · +${value.added} changed ${value.changed} removed ${value.removed}';
    return _InfoCard(message: message, isWarning: stale);
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.message, required this.isWarning});

  final String message;
  final bool isWarning;

  @override
  Widget build(BuildContext context) => Card(
    color: isWarning
        ? Theme.of(context).colorScheme.errorContainer
        : Theme.of(context).colorScheme.secondaryContainer,
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Icon(isWarning ? Icons.warning_amber : Icons.check_circle_outline),
          const SizedBox(width: 10),
          Expanded(child: Text(message)),
        ],
      ),
    ),
  );
}

class _AlarmCard extends StatelessWidget {
  const _AlarmCard({
    required this.alarm,
    required this.deleting,
    required this.onDelete,
  });

  final ScheduledAlarm alarm;
  final bool deleting;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      leading: const CircleAvatar(child: Icon(Icons.alarm)),
      title: Text(alarm.label),
      subtitle: Text(
        '${_formatAlarm(alarm)}\n${alarm.sourceTimeZone} · ${alarm.sound}',
      ),
      isThreeLine: true,
      trailing: IconButton(
        tooltip: 'Delete alarm',
        onPressed: deleting ? null : onDelete,
        icon: deleting
            ? const SizedBox.square(
                dimension: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(Icons.delete_outline),
      ),
    ),
  );
}

String _formatAlarm(ScheduledAlarm alarm) {
  final local = tz.TZDateTime.from(
    alarm.scheduledAtUtc,
    tz.getLocation(alarm.sourceTimeZone),
  );
  final month = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ][local.month - 1];
  final weekday = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ][local.weekday - 1];
  return '$weekday, ${local.day} $month · ${local.hour.toString().padLeft(2, '0')}:${local.minute.toString().padLeft(2, '0')}';
}

String _formatPhoneTime(DateTime utc) {
  final local = utc.toLocal();
  return '${local.year}-${local.month.toString().padLeft(2, '0')}-${local.day.toString().padLeft(2, '0')}'
      ' ${local.hour.toString().padLeft(2, '0')}:${local.minute.toString().padLeft(2, '0')}';
}
