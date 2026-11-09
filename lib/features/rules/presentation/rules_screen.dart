import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:uuid/uuid.dart';

import '../../../core/providers.dart';
import '../domain/rule.dart';
import '../../sources/domain/source.dart';
import '../../alarms/domain/desired_alarm.dart';

class RulesScreen extends ConsumerStatefulWidget {
  const RulesScreen({super.key, this.sourceId});

  final String? sourceId;

  @override
  ConsumerState<RulesScreen> createState() => _RulesScreenState();
}

class _RulesScreenState extends ConsumerState<RulesScreen> {
  String? _selectedSourceId;

  @override
  Widget build(BuildContext context) {
    final sources = ref.watch(sourcesProvider);
    return sources.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) =>
          _ErrorView(message: 'Sources could not be loaded: $error'),
      data: (items) {
        if (items.isEmpty) {
          return const _EmptyRules(
            message: 'Add a source first, then set up its alarms.',
          );
        }
        final selectedSourceId = _selectedSourceId ?? widget.sourceId;
        final sourceId = items.any((item) => item.id == selectedSourceId)
            ? selectedSourceId!
            : items.first.id;
        final source = items.firstWhere((item) => item.id == sourceId);
        final rulesAsync = ref.watch(rulesProvider(sourceId));
        final previewAsync = ref.watch(previewProvider(sourceId));
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Alarm setup',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 6),
              const Text('Choose times, active days, and alarm spacing.'),
              if (widget.sourceId == null) ...[
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: sourceId,
                  decoration: const InputDecoration(labelText: 'Source'),
                  items: [
                    for (final item in items)
                      DropdownMenuItem(value: item.id, child: Text(item.name)),
                  ],
                  onChanged: (value) =>
                      setState(() => _selectedSourceId = value),
                ),
                const SizedBox(height: 12),
              ] else
                const SizedBox(height: 12),
              Expanded(
                child: ListView(
                  children: [
                    _RulesList(
                      source: source,
                      rules: rulesAsync,
                      onEdit: (rule) => _editRule(source, rule),
                      onAdd: () => _editRule(source),
                      onDelete: _deleteRule,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Alarm preview · next 7 days',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 6),
                    _PreviewList(preview: previewAsync),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => _editRule(source),
                  icon: const Icon(Icons.add),
                  label: const Text('Add alarm setup'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _editRule(Source source, [Rule? existing]) async {
    final rule = await showDialog<Rule>(
      context: context,
      builder: (_) => _RuleDialog(sourceId: source.id, existing: existing),
    );
    if (rule == null || !mounted) return;
    try {
      await ref.read(appRepositoryProvider).saveRule(rule);
      ref.invalidate(previewProvider(source.id));
      await ref.read(syncCoordinatorProvider).syncNow();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Alarm setup saved and synced.')),
        );
      }
    } on Object catch (error) {
      if (mounted) _showError('Alarm setup saved, but sync failed: $error');
    }
  }

  Future<void> _deleteRule(Rule rule) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete alarm setup?'),
        content: Text('Delete "${rule.label}" and its scheduled alarms?'),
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
    try {
      await ref.read(appRepositoryProvider).deleteRule(rule.id);
      ref.invalidate(previewProvider(rule.sourceId));
      await ref.read(syncCoordinatorProvider).syncNow();
    } on Object catch (error) {
      if (mounted) {
        _showError('Could not delete alarm setup or sync alarms: $error');
      }
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}

class _RulesList extends StatelessWidget {
  const _RulesList({
    required this.source,
    required this.rules,
    required this.onEdit,
    required this.onAdd,
    required this.onDelete,
  });

  final Source source;
  final AsyncValue<List<Rule>> rules;
  final ValueChanged<Rule> onEdit;
  final VoidCallback onAdd;
  final ValueChanged<Rule> onDelete;

  @override
  Widget build(BuildContext context) => rules.when(
    loading: () => const LinearProgressIndicator(),
    error: (error, _) =>
        _ErrorView(message: 'Alarm setups could not be loaded: $error'),
    data: (items) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Alarm setups for ${source.name}',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            IconButton(
              onPressed: onAdd,
              tooltip: 'Add alarm setup',
              icon: const Icon(Icons.add_circle_outline),
            ),
          ],
        ),
        if (items.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Text('No alarms configured yet. Add one to get started.'),
          ),
        for (final rule in items)
          Card(
            child: ListTile(
              title: Text(rule.label),
              subtitle: Text(
                '${rule.titleFilter?.isNotEmpty == true ? rule.titleFilter : 'All events'}'
                ' · ${_weekdaySummary(rule.daysOfWeek)}'
                ' · ${_offsetSummary(rule.offsetMinutes)}'
                '${rule.reminderCount > 1 ? ' · ${rule.reminderCount} alarms every ${_intervalSummary(rule)}' : ''}',
              ),
              leading: Icon(
                rule.enabled ? Icons.alarm : Icons.alarm_off,
              ),
              onTap: () => onEdit(rule),
              trailing: PopupMenuButton<String>(
                onSelected: (action) {
                  if (action == 'edit') onEdit(rule);
                  if (action == 'delete') onDelete(rule);
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(value: 'edit', child: Text('Edit')),
                  PopupMenuItem(value: 'delete', child: Text('Delete')),
                ],
              ),
            ),
          ),
      ],
    ),
  );
}

class _PreviewList extends StatelessWidget {
  const _PreviewList({required this.preview});

  final AsyncValue<List<DesiredAlarm>> preview;

  @override
  Widget build(BuildContext context) => preview.when(
    loading: () => const Padding(
      padding: EdgeInsets.symmetric(vertical: 20),
      child: Center(child: CircularProgressIndicator()),
    ),
    error: (error, _) =>
        _ErrorView(message: 'Preview could not be loaded: $error'),
    data: (alarms) => alarms.isEmpty
        ? const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Text(
              'No alarms in the next 7 days. Add or adjust an alarm setup.',
            ),
          )
        : Column(
            children: [
              for (final alarm in alarms)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.alarm),
                  title: Text(alarm.label),
                  subtitle: Text(_formatAlarm(alarm)),
                  trailing: Text(alarm.sound),
                ),
            ],
          ),
  );
}

class _RuleDialog extends StatefulWidget {
  const _RuleDialog({required this.sourceId, this.existing});

  final String sourceId;
  final Rule? existing;

  @override
  State<_RuleDialog> createState() => _RuleDialogState();
}

class _RuleDialogState extends State<_RuleDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _filter;
  late final TextEditingController _nextN;
  late final TextEditingController _offset;
  late final TextEditingController _reminderCount;
  late final TextEditingController _reminderInterval;
  late final TextEditingController _label;
  late ReminderIntervalUnit _reminderIntervalUnit;
  late Set<int> _days;
  String? _daysError;

  static const _weekdayNames = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  @override
  void initState() {
    super.initState();
    final rule = widget.existing;
    _filter = TextEditingController(text: rule?.titleFilter ?? '');
    _nextN = TextEditingController(text: rule?.nextNEvents?.toString() ?? '7');
    _offset = TextEditingController(
      text: rule?.offsetMinutes.toString() ?? '0',
    );
    _reminderCount = TextEditingController(
      text: rule?.reminderCount.toString() ?? '1',
    );
    final intervalSeconds = rule?.reminderIntervalSeconds ?? 60;
    _reminderIntervalUnit = intervalSeconds >= 3600 &&
            intervalSeconds % 3600 == 0
        ? ReminderIntervalUnit.hours
        : intervalSeconds == 0 ||
              (intervalSeconds >= 60 && intervalSeconds % 60 == 0)
        ? ReminderIntervalUnit.minutes
        : ReminderIntervalUnit.seconds;
    _reminderInterval = TextEditingController(
      text: (intervalSeconds ~/ _reminderIntervalUnit.secondsPerUnit).toString(),
    );
    _label = TextEditingController(text: rule?.label ?? '');
    _days = rule == null || rule.daysOfWeek.isEmpty
        ? {1, 2, 3, 4, 5, 6, 7}
        : {...rule.daysOfWeek};
  }

  @override
  void dispose() {
    _filter.dispose();
    _nextN.dispose();
    _offset.dispose();
    _reminderCount.dispose();
    _reminderInterval.dispose();
    _label.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(
      widget.existing == null ? 'New alarm setup' : 'Edit alarm setup',
    ),
    content: SizedBox(
      width: 440,
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _filter,
                decoration: const InputDecoration(
                  labelText: 'Time or event name',
                  hintText: '08:30',
                ),
              ),
              TextFormField(
                controller: _nextN,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Apply to next N events (blank for all)',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) return null;
                  final parsed = int.tryParse(value);
                  return parsed == null || parsed < 1
                      ? 'Enter a positive whole number.'
                      : null;
                },
              ),
              TextFormField(
                controller: _offset,
                keyboardType: const TextInputType.numberWithOptions(
                  signed: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Offset in minutes (+ after, − before)',
                ),
                validator: (value) => int.tryParse(value ?? '') == null
                    ? 'Enter a whole number.'
                    : null,
              ),
              TextFormField(
                controller: _reminderCount,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Number of alarms per event',
                ),
                validator: (value) {
                  final count = int.tryParse(value ?? '');
                  return count == null || count < 1
                      ? 'Enter a positive whole number.'
                      : null;
                },
              ),
              TextFormField(
                controller: _reminderInterval,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Gap between alarms',
                ),
                validator: (value) {
                  final interval = int.tryParse(value ?? '');
                  final count = int.tryParse(_reminderCount.text);
                  return interval == null ||
                          interval < 0 ||
                          (count != null &&
                              count > 1 &&
                              interval *
                                      _reminderIntervalUnit.secondsPerUnit ==
                                  0)
                      ? 'Use a positive interval for multiple alarms.'
                      : null;
                },
              ),
              DropdownButtonFormField<ReminderIntervalUnit>(
                initialValue: _reminderIntervalUnit,
                decoration: const InputDecoration(labelText: 'Gap unit'),
                items: [
                  for (final unit in ReminderIntervalUnit.values)
                    DropdownMenuItem(value: unit, child: Text(unit.label)),
                ],
                onChanged: (unit) {
                  if (unit != null) {
                    setState(() => _reminderIntervalUnit = unit);
                  }
                },
              ),
              TextFormField(
                controller: _label,
                decoration: const InputDecoration(
                  labelText: 'Alarm label (optional)',
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Days of week',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              Wrap(
                spacing: 6,
                children: [
                  for (var index = 0; index < _weekdayNames.length; index++)
                    FilterChip(
                      label: Text(_weekdayNames[index]),
                      selected: _days.contains(index + 1),
                      onSelected: (selected) => setState(() {
                        if (selected) {
                          _days.add(index + 1);
                        } else {
                          _days.remove(index + 1);
                        }
                      }),
                    ),
                ],
              ),
              if (_daysError != null)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    _daysError!,
                    style: TextStyle(color: Theme.of(context).colorScheme.error),
                  ),
                ),
              const SizedBox(height: 12),
              const Text('Sound: device default'),
            ],
          ),
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(onPressed: _save, child: const Text('Save alarm setup')),
    ],
  );

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    if (_days.isEmpty) {
      setState(() => _daysError = 'Select at least one active day.');
      return;
    }
    final label = _label.text.trim();
    Navigator.pop(
      context,
      Rule(
        id: widget.existing?.id ?? const Uuid().v4(),
        sourceId: widget.sourceId,
        titleFilter: _filter.text.trim().isEmpty ? null : _filter.text.trim(),
        daysOfWeek: _days,
        nextNEvents: _nextN.text.trim().isEmpty
            ? null
            : int.parse(_nextN.text.trim()),
        offsetMinutes: int.parse(_offset.text.trim()),
        reminderCount: int.parse(_reminderCount.text.trim()),
        reminderIntervalSeconds:
            int.parse(_reminderInterval.text.trim()) *
            _reminderIntervalUnit.secondsPerUnit,
        label: label,
        sound: 'default',
        enabled: widget.existing?.enabled ?? true,
      ),
    );
  }
}

String _intervalSummary(Rule rule) {
  for (final unit in [
    ReminderIntervalUnit.hours,
    ReminderIntervalUnit.minutes,
    ReminderIntervalUnit.seconds,
  ]) {
    if (rule.reminderIntervalSeconds % unit.secondsPerUnit == 0) {
      final value = rule.reminderIntervalSeconds ~/ unit.secondsPerUnit;
      return '$value ${unit.label.toLowerCase()}';
    }
  }
  return '${rule.reminderIntervalSeconds} seconds';
}

class _EmptyRules extends StatelessWidget {
  const _EmptyRules({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Text(message, textAlign: TextAlign.center),
    ),
  );
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Text(message, textAlign: TextAlign.center),
    ),
  );
}

String _weekdaySummary(Set<int> days) {
  if (days.isEmpty) return 'Every day';
  return days
      .map((day) => ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'][day - 1])
      .join(', ');
}

String _offsetSummary(int offset) {
  if (offset == 0) return 'At event time';
  return '${offset > 0 ? '+' : ''}$offset min';
}

String _formatAlarm(DesiredAlarm alarm) {
  final local = tz.TZDateTime.from(
    alarm.scheduledAtUtc,
    tz.getLocation(alarm.sourceTimeZone),
  );
  final day = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ][local.weekday - 1];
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
  final minute = local.minute.toString().padLeft(2, '0');
  return '$day, ${local.day} $month · ${local.hour.toString().padLeft(2, '0')}:$minute ${alarm.sourceTimeZone}';
}
