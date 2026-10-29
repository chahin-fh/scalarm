import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:uuid/uuid.dart';

import '../../../core/permissions/alarm_permissions.dart';
import '../../../core/providers.dart';
import '../../rules/domain/rule.dart';
import '../domain/shared_text_parser.dart';
import '../domain/source.dart';
import '../domain/time_event.dart';

class SharedImportScreen extends ConsumerStatefulWidget {
  const SharedImportScreen({
    required this.timeZone,
    required this.onImported,
    this.sharedText,
    super.key,
  });

  final String timeZone;
  final String? sharedText;
  final VoidCallback onImported;

  @override
  ConsumerState<SharedImportScreen> createState() => _SharedImportScreenState();
}

class _SharedImportScreenState extends ConsumerState<SharedImportScreen> {
  final _formKey = GlobalKey<FormState>();
  final _text = TextEditingController();
  final _keyword = TextEditingController();
  final _count = TextEditingController(text: '1');
  final _offset = TextEditingController(text: '0');
  final _spacing = TextEditingController(text: '1');
  final _label = TextEditingController();
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _text.text = widget.sharedText ?? '';
    _text.addListener(_refreshPreview);
    _keyword.addListener(_refreshPreview);
  }

  @override
  void didUpdateWidget(covariant SharedImportScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.sharedText != null &&
        widget.sharedText != oldWidget.sharedText) {
      _text.text = widget.sharedText!;
    }
  }

  @override
  void dispose() {
    _text.dispose();
    _keyword.dispose();
    _count.dispose();
    _offset.dispose();
    _spacing.dispose();
    _label.dispose();
    super.dispose();
  }

  void _refreshPreview() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final parseResult = _tryParseEvents();
    final alarmCount = int.tryParse(_count.text) ?? 0;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Import shared times',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 6),
              const Text(
                'Share text from another app to TimeSync, or paste it below. '
                'TimeSync only reads the text you choose to share.',
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _text,
                minLines: 4,
                maxLines: 8,
                decoration: const InputDecoration(
                  labelText: 'Shared text',
                  hintText: 'Paste text containing a keyword and a time',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _keyword,
                decoration: const InputDecoration(
                  labelText: 'Keyword to match',
                  hintText: 'For example: Meeting',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _offset,
                keyboardType: const TextInputType.numberWithOptions(
                  signed: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'First alarm offset in minutes',
                  helperText:
                      'Positive = after the event; negative = before it.',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => int.tryParse(value ?? '') == null
                    ? 'Enter a whole number.'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _count,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Number of alarms per matched time',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final count = int.tryParse(value ?? '');
                  return count == null || count < 1
                      ? 'Enter a positive whole number.'
                      : null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _spacing,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Minutes between alarms',
                  helperText: 'For example, 3 alarms with a 1-minute gap.',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final spacing = int.tryParse(value ?? '');
                  final count = int.tryParse(_count.text);
                  return spacing == null ||
                          spacing < 0 ||
                          (count != null && count > 1 && spacing == 0)
                      ? 'Use a positive gap when making multiple alarms.'
                      : null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _label,
                decoration: const InputDecoration(
                  labelText: 'Alarm label (optional)',
                  helperText: 'If blank, the selected keyword is used.',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              _buildPreview(parseResult.events, parseResult.error, alarmCount),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _saving ? null : _saveImport,
                icon: _saving
                    ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.alarm_add),
                label: Text(
                  _saving ? 'Saving and syncing…' : 'Save and schedule',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPreview(List<TimeEvent>? events, String? error, int alarmCount) {
    if (error != null) {
      return Text('Could not read the shared times: $error');
    }
    if (events == null) {
      return const Text(
        'Enter a keyword and share text to preview matching times.',
      );
    }
    if (events.isEmpty) {
      return const Text(
        'No times found. Each matching line must contain the keyword and a time '
        'such as 14:30. Date formats: dd/mm/yyyy or yyyy-mm-dd.',
      );
    }
    final localEvents = events.take(5).map((event) {
      final local = tz.TZDateTime.from(
        event.startAtUtc,
        tz.getLocation(widget.timeZone),
      );
      final date =
          '${local.day.toString().padLeft(2, '0')}/'
          '${local.month.toString().padLeft(2, '0')}/'
          '${local.year}';
      final time =
          '${local.hour.toString().padLeft(2, '0')}:'
          '${local.minute.toString().padLeft(2, '0')}';
      return '$date $time';
    });
    final offset = int.tryParse(_offset.text) ?? 0;
    final spacing = int.tryParse(_spacing.text) ?? 1;
    final firstReminder = offset == 0
        ? 'at the event time'
        : '${offset > 0 ? '+' : ''}$offset min from the event';
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${events.length} matching time(s); $alarmCount alarm(s) each.',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 4),
            Text(
              'First alarm: $firstReminder; next alarms every $spacing min.',
            ),
            const SizedBox(height: 8),
            for (final event in localEvents) Text(event),
            if (events.length > 5) Text('…and ${events.length - 5} more'),
            const SizedBox(height: 4),
            const Text(
              'A time without a date is scheduled for its next occurrence only.',
            ),
          ],
        ),
      ),
    );
  }

  ({List<TimeEvent>? events, String? error}) _tryParseEvents() {
    if (_text.text.trim().isEmpty || _keyword.text.trim().isEmpty) {
      return (events: null, error: null);
    }
    try {
      return (
        events: const SharedTextParser().parse(
          text: _text.text,
          keyword: _keyword.text,
          sourceId: 'preview',
          timeZone: widget.timeZone,
          nowUtc: DateTime.now().toUtc(),
        ),
        error: null,
      );
    } on Object catch (error) {
      return (events: null, error: error.toString());
    }
  }

  Future<void> _saveImport() async {
    if (!_formKey.currentState!.validate()) return;
    if (_keyword.text.trim().isEmpty) {
      _showMessage('Enter the keyword to match.');
      return;
    }

    late final List<TimeEvent> events;
    try {
      events = const SharedTextParser().parse(
        text: _text.text,
        keyword: _keyword.text,
        sourceId: 'pending',
        timeZone: widget.timeZone,
        nowUtc: DateTime.now().toUtc(),
      );
    } on Object catch (error) {
      _showMessage('Could not read the shared times: $error');
      return;
    }
    if (events.isEmpty) {
      _showMessage(
        'No matching times found. Check the keyword and shared text.',
      );
      return;
    }

    setState(() => _saving = true);
    try {
      final permissions = await AlarmPermissionState.check();
      if (!permissions.allGranted) {
        final requested = await AlarmPermissionState.request();
        ref.invalidate(alarmPermissionsProvider);
        if (!requested.allGranted) {
          _showMessage(
            'Grant notifications and exact-alarm access before scheduling.',
          );
          return;
        }
      }

      final sourceId = const Uuid().v4();
      final source = Source(
        id: sourceId,
        name: 'Shared: ${_keyword.text.trim()}',
        type: SourceType.sharedText,
        timeZone: widget.timeZone,
      );
      final storedEvents = [
        for (final event in events)
          TimeEvent(
            id: event.id.replaceFirst('pending:', '$sourceId:'),
            title: event.title,
            sourceId: sourceId,
            startAtUtc: event.startAtUtc,
            sourceTimeZone: event.sourceTimeZone,
          ),
      ];
      final rule = Rule(
        id: const Uuid().v4(),
        sourceId: sourceId,
        titleFilter: _keyword.text.trim(),
        daysOfWeek: const {},
        offsetMinutes: int.parse(_offset.text.trim()),
        reminderCount: int.parse(_count.text.trim()),
        reminderIntervalMinutes: int.parse(_spacing.text.trim()),
        label: _label.text.trim(),
      );

      await ref
          .read(appRepositoryProvider)
          .saveSharedImport(source: source, events: storedEvents, rule: rule);
      try {
        await ref.read(syncCoordinatorProvider).syncNow();
      } on Object catch (error) {
        if (mounted) {
          _showMessage(
            'Times are saved, but alarm sync failed: $error. '
            'Retry from Alarms.',
          );
          widget.onImported();
        }
        return;
      }
      ref.invalidate(scheduledAlarmsProvider);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Shared times saved and alarms scheduled.'),
          ),
        );
        widget.onImported();
      }
    } on Object catch (error) {
      if (mounted) _showMessage('Could not save shared times: $error');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}
