import 'package:alarm/alarm.dart';
import 'package:alarm/utils/alarm_set.dart';
import 'package:flutter/material.dart';

class AlarmRingingScreen extends StatefulWidget {
  const AlarmRingingScreen({super.key, required this.ringing});

  final AlarmSet ringing;

  @override
  State<AlarmRingingScreen> createState() => _AlarmRingingScreenState();
}

class _AlarmRingingScreenState extends State<AlarmRingingScreen> {
  final Set<int> _stoppingIds = {};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final alarms = widget.ringing.alarms.toList()
      ..sort((left, right) => left.dateTime.compareTo(right.dateTime));

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: theme.colorScheme.surface,
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.alarm_on_rounded,
                      size: 76,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Alarm ringing',
                      style: theme.textTheme.headlineMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    for (final alarm in alarms) ...[
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            children: [
                              Text(
                                alarm.notificationSettings.title,
                                style: theme.textTheme.titleLarge,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 16),
                              SizedBox(
                                width: double.infinity,
                                child: FilledButton.icon(
                                  onPressed: _stoppingIds.contains(alarm.id)
                                      ? null
                                      : () => _stopAlarm(alarm.id),
                                  icon: _stoppingIds.contains(alarm.id)
                                      ? const SizedBox.square(
                                          dimension: 18,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : const Icon(Icons.stop),
                                  label: Text(
                                    _stoppingIds.contains(alarm.id)
                                        ? 'Stopping…'
                                        : 'Stop alarm',
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _stopAlarm(int id) async {
    setState(() => _stoppingIds.add(id));
    try {
      if (!await Alarm.stop(id) && mounted) {
        _showMessage('Could not stop the alarm. Please try again.');
      }
    } on Object catch (error) {
      if (mounted) _showMessage('Could not stop the alarm: $error');
    } finally {
      if (mounted) setState(() => _stoppingIds.remove(id));
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}
