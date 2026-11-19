import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:uuid/uuid.dart';

import '../../../core/background/website_auto_scan_work.dart';
import '../../../core/providers.dart';
import '../../rules/domain/rule.dart';
import '../../rules/presentation/rules_screen.dart';
import '../data/website_auto_scanner.dart';
import '../domain/source.dart';

class SourcesScreen extends ConsumerWidget {
  const SourcesScreen({super.key, required this.timeZone});

  final String timeZone;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sources = ref.watch(sourcesProvider);
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your sources',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 6),
          const Text('Choose where scalarm gets its event times.'),
          const SizedBox(height: 16),
          Expanded(
            child: sources.when(
              data: (items) => items.isEmpty
                  ? const _EmptySources()
                  : ListView.separated(
                      itemCount: items.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (context, index) =>
                          _SourceCard(source: items[index]),
                    ),
              error: (error, _) =>
                  _ErrorMessage(message: 'Sources could not be loaded: $error'),
              loading: () => const Center(child: CircularProgressIndicator()),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () async {
                final saved = await showDialog<bool>(
                  context: context,
                  builder: (_) => _AddWebsiteDialog(timeZone: timeZone),
                );
                if (saved == true && context.mounted) {
                  try {
                    await ref.read(syncCoordinatorProvider).syncNow();
                  } on Object catch (error) {
                    if (context.mounted) {
                      _showSourceMessage(
                        context,
                        'Source and alarms saved, but sync failed: $error',
                      );
                    }
                  }
                }
              },
              icon: const Icon(Icons.language),
              label: const Text('Add website source'),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptySources extends StatelessWidget {
  const _EmptySources();

  @override
  Widget build(BuildContext context) => const Center(
    child: Padding(
      padding: EdgeInsets.all(24),
      child: Text(
        'No sources yet.\nAdd a website source to set up alarms.',
        textAlign: TextAlign.center,
      ),
    ),
  );
}

class _SourceCard extends ConsumerStatefulWidget {
  const _SourceCard({required this.source});

  final Source source;

  @override
  ConsumerState<_SourceCard> createState() => _SourceCardState();
}

class _SourceCardState extends ConsumerState<_SourceCard> {
  bool _refreshing = false;

  @override
  Widget build(BuildContext context) {
    final source = widget.source;
    final location = switch (source.type) {
      SourceType.sharedText => 'Imported text',
      SourceType.website => source.websiteUrl ?? 'Website',
      _ =>
        source.latitude == null
            ? '${source.city}, ${source.country}'
            : '${source.latitude}, ${source.longitude}',
    };
    return Card(
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.public)),
        title: Text(source.name),
        subtitle: Text(switch (source.type) {
          SourceType.aladhan =>
            '$location\n${source.timeZone} · method ${source.calculationMethod}',
          SourceType.website => '${source.timeZone}\n$location',
          _ => '$location\n${source.timeZone}',
        }),
        isThreeLine: true,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (source.type == SourceType.website)
              IconButton(
                tooltip: 'Refresh website source',
                onPressed: _refreshing ? null : _refreshWebsite,
                icon: _refreshing
                    ? const SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.refresh),
              ),
            PopupMenuButton<String>(
              onSelected: (action) async {
                switch (action) {
                  case 'alarms':
                    await Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => Scaffold(
                          appBar: AppBar(
                            title: Text('Alarms · ${source.name}'),
                          ),
                          body: RulesScreen(sourceId: source.id),
                        ),
                      ),
                    );
                  case 'edit':
                    final saved = await showDialog<bool>(
                      context: context,
                      builder: (_) => source.type == SourceType.website
                          ? _EditWebsiteDialog(source: source)
                          : source.type == SourceType.aladhan
                          ? _AddAladhanDialog(existing: source)
                          : _EditBasicSourceDialog(source: source),
                    );
                    if (saved == true && context.mounted) {
                      try {
                        await ref.read(syncCoordinatorProvider).syncNow();
                      } on Object catch (error) {
                        if (context.mounted) {
                          _showSourceMessage(
                            context,
                            'Source saved, but alarms could not be refreshed: $error',
                          );
                        }
                      }
                    }
                  case 'delete':
                    final confirmed = await showDialog<bool>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Delete source?'),
                        content: Text(
                          'This also deletes all alarm setups for ${source.name}.',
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
                    if (confirmed == true && context.mounted) {
                      final repository = ref.read(appRepositoryProvider);
                      final coordinator = ref.read(syncCoordinatorProvider);
                      try {
                        await repository.deleteSource(source.id);
                        await refreshWebsiteAutoScanWork(repository);
                        await coordinator.syncNow();
                      } on Object catch (error) {
                        if (context.mounted) {
                          _showSourceMessage(
                            context,
                            'Could not delete source or refresh alarms: $error',
                          );
                        }
                      }
                    }
                }
              },
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'alarms', child: Text('Manage alarms')),
                PopupMenuItem(value: 'edit', child: Text('Edit source')),
                PopupMenuItem(value: 'delete', child: Text('Delete source')),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _refreshWebsite() async {
    setState(() => _refreshing = true);
    // Capture providers before awaiting so a disposed card cannot make the
    // scanner callbacks read a disposed ref.
    final repository = ref.read(appRepositoryProvider);
    final website = ref.read(websiteTimeSourceProvider);
    final coordinator = ref.read(syncCoordinatorProvider);
    try {
      await WebsiteAutoScanner(
        repository: repository,
        discoverTimes: (url) => website.discoverTimes(url: url),
        sync: () => coordinator.syncNow(),
      ).scanWebsiteNow(widget.source.id);
      if (!mounted) return;
      ref.invalidate(scheduledAlarmsProvider);
      _showSourceMessage(context, 'Website source refreshed.');
    } on Object catch (error) {
      if (mounted) {
        _showSourceMessage(context, 'Could not refresh website source: $error');
      }
    } finally {
      if (mounted) setState(() => _refreshing = false);
    }
  }
}

void _showSourceMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}

class _AddAladhanDialog extends ConsumerStatefulWidget {
  const _AddAladhanDialog({this.existing});

  final Source? existing;

  @override
  ConsumerState<_AddAladhanDialog> createState() => _AddAladhanDialogState();
}

class _AddAladhanDialogState extends ConsumerState<_AddAladhanDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.existing?.name ?? '');
  late final _city = TextEditingController(
    text: widget.existing?.city ?? 'London',
  );
  late final _country = TextEditingController(
    text: widget.existing?.country ?? 'United Kingdom',
  );
  late final _latitude = TextEditingController(
    text: widget.existing?.latitude?.toString() ?? '',
  );
  late final _longitude = TextEditingController(
    text: widget.existing?.longitude?.toString() ?? '',
  );
  late final _adjustments = {
    for (final name in ['Fajr', 'Dhuhr', 'Asr', 'Maghrib', 'Isha'])
      name: TextEditingController(
        text: (widget.existing?.manualAdjustments[name] ?? 0).toString(),
      ),
  };
  late bool _useCoordinates = widget.existing?.latitude != null;
  bool _saving = false;
  late int _method = widget.existing?.calculationMethod ?? 3;

  @override
  void dispose() {
    _name.dispose();
    _city.dispose();
    _country.dispose();
    _latitude.dispose();
    _longitude.dispose();
    for (final adjustment in _adjustments.values) {
      adjustment.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.existing == null ? 'Add Aladhan source' : 'Edit source'),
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
                controller: _name,
                decoration: const InputDecoration(labelText: 'Source name'),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter a name.'
                    : null,
              ),
              const SizedBox(height: 12),
              SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(value: false, label: Text('City')),
                  ButtonSegment(value: true, label: Text('Coordinates')),
                ],
                selected: {_useCoordinates},
                onSelectionChanged: (selection) =>
                    setState(() => _useCoordinates = selection.single),
              ),
              if (_useCoordinates) ...[
                const SizedBox(height: 8),
                TextFormField(
                  controller: _latitude,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                    signed: true,
                  ),
                  decoration: const InputDecoration(labelText: 'Latitude'),
                  validator: (value) =>
                      _coordinateError(value, minimum: -90, maximum: 90),
                ),
                TextFormField(
                  controller: _longitude,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                    signed: true,
                  ),
                  decoration: const InputDecoration(labelText: 'Longitude'),
                  validator: (value) =>
                      _coordinateError(value, minimum: -180, maximum: 180),
                ),
              ] else ...[
                TextFormField(
                  controller: _city,
                  decoration: const InputDecoration(labelText: 'City'),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Enter a city.'
                      : null,
                ),
                TextFormField(
                  controller: _country,
                  decoration: const InputDecoration(labelText: 'Country'),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Enter a country.'
                      : null,
                ),
              ],
              const SizedBox(height: 8),
              DropdownButtonFormField<int>(
                initialValue: _method,
                decoration: const InputDecoration(
                  labelText: 'Calculation method',
                ),
                items: const [
                  DropdownMenuItem(value: 1, child: Text('Karachi')),
                  DropdownMenuItem(value: 2, child: Text('ISNA')),
                  DropdownMenuItem(
                    value: 3,
                    child: Text('Muslim World League'),
                  ),
                  DropdownMenuItem(value: 4, child: Text('Umm Al-Qura')),
                  DropdownMenuItem(value: 5, child: Text('Egypt')),
                  DropdownMenuItem(value: 13, child: Text('Turkey')),
                ],
                onChanged: (value) =>
                    setState(() => _method = value ?? _method),
              ),
              const SizedBox(height: 16),
              Text(
                'Manual adjustment (minutes)',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              for (final prayer in _adjustments.entries)
                TextFormField(
                  controller: prayer.value,
                  keyboardType: const TextInputType.numberWithOptions(
                    signed: true,
                  ),
                  decoration: InputDecoration(labelText: prayer.key),
                  validator: (value) => int.tryParse(value ?? '') == null
                      ? 'Enter a whole number.'
                      : null,
                ),
            ],
          ),
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: _saving ? null : () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(
        onPressed: _saving ? null : _save,
        child: _saving
            ? const SizedBox.square(
                dimension: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Text('Save source'),
      ),
    ],
  );

  String? _coordinateError(
    String? value, {
    required double minimum,
    required double maximum,
  }) {
    final number = double.tryParse(value?.trim() ?? '');
    if (number == null || number < minimum || number > maximum) {
      return 'Enter a value between $minimum and $maximum.';
    }
    return null;
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final city = _useCoordinates ? null : _city.text.trim();
    final country = _useCoordinates ? null : _country.text.trim();
    final source = Source(
      id: widget.existing?.id ?? const Uuid().v4(),
      name: _name.text.trim().isEmpty
          ? (_useCoordinates ? 'Aladhan location' : city!)
          : _name.text.trim(),
      type: SourceType.aladhan,
      timeZone: widget.existing?.timeZone ?? 'UTC',
      city: city,
      country: country,
      latitude: _useCoordinates ? double.parse(_latitude.text.trim()) : null,
      longitude: _useCoordinates ? double.parse(_longitude.text.trim()) : null,
      calculationMethod: _method,
      manualAdjustments: {
        for (final entry in _adjustments.entries)
          entry.key: int.parse(entry.value.text.trim()),
      },
    );

    setState(() => _saving = true);
    try {
      await ref.read(appRepositoryProvider).saveSource(source);
      if (mounted) Navigator.pop(context, true);
    } on Object catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not save source: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }
}

class _AddWebsiteDialog extends ConsumerStatefulWidget {
  const _AddWebsiteDialog({required this.timeZone});

  final String timeZone;

  @override
  ConsumerState<_AddWebsiteDialog> createState() => _AddWebsiteDialogState();
}

class _AddWebsiteDialogState extends ConsumerState<_AddWebsiteDialog> {
  static const _weekdayNames = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _url = TextEditingController();
  final _alarmCount = TextEditingController(text: '1');
  final _alarmGap = TextEditingController(text: '10');
  ReminderIntervalUnit _alarmGapUnit = ReminderIntervalUnit.minutes;
  late final TextEditingController _timeZone = TextEditingController(
    text: widget.timeZone,
  );
  bool _autoScanEnabled = false;
  TimeOfDay _autoScanTime = const TimeOfDay(hour: 9, minute: 0);
  List<String>? _availableTimes;
  Set<String> _selectedTimes = {};
  final Set<int> _days = {1, 2, 3, 4, 5, 6, 7};
  bool _scanning = false;
  bool _saving = false;
  String? _scanError;

  @override
  void dispose() {
    _name.dispose();
    _url.dispose();
    _alarmCount.dispose();
    _alarmGap.dispose();
    _timeZone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Add website source'),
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
                controller: _name,
                decoration: const InputDecoration(
                  labelText: 'Source name (optional)',
                ),
              ),
              TextFormField(
                controller: _url,
                keyboardType: TextInputType.url,
                decoration: const InputDecoration(
                  labelText: 'Website URL',
                  hintText: 'https://example.com',
                ),
                validator: _validateUrl,
              ),
              TextFormField(
                controller: _timeZone,
                decoration: const InputDecoration(
                  labelText: 'Time zone (IANA)',
                  helperText: 'Times without dates repeat daily.',
                ),
                validator: _validateTimeZone,
              ),
              if (websiteAutoScanSupported)
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Automatically scan daily'),
                  subtitle: const Text('Best-effort; Android may delay scans.'),
                  value: _autoScanEnabled,
                  onChanged: (enabled) =>
                      setState(() => _autoScanEnabled = enabled),
                ),
              if (websiteAutoScanSupported && _autoScanEnabled)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Daily scan time'),
                  subtitle: Text(_autoScanTime.format(context)),
                  trailing: const Icon(Icons.schedule),
                  onTap: _pickAutoScanTime,
                ),
              if (_availableTimes != null) ...[
                const SizedBox(height: 12),
                Text(
                  'Choose times for alarms',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                for (final time in _availableTimes!)
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    title: Text(time),
                    value: _selectedTimes.contains(time),
                    onChanged: (selected) => setState(() {
                      if (selected == true) {
                        _selectedTimes.add(time);
                      } else {
                        _selectedTimes.remove(time);
                      }
                    }),
                  ),
                TextFormField(
                  controller: _alarmCount,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Number of alarms per selected time',
                  ),
                  validator: (value) {
                    if (_availableTimes == null) return null;
                    final count = int.tryParse(value ?? '');
                    return count == null || count < 1
                        ? 'Enter a positive whole number.'
                        : null;
                  },
                ),
                TextFormField(
                  controller: _alarmGap,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Gap between alarms',
                  ),
                  validator: (value) {
                    if (_availableTimes == null) return null;
                    final gap = int.tryParse(value ?? '');
                    final count = int.tryParse(_alarmCount.text);
                    return gap == null ||
                            gap < 0 ||
                            (count != null &&
                                count > 1 &&
                                gap * _alarmGapUnit.secondsPerUnit == 0)
                        ? 'Use a positive gap for multiple alarms.'
                        : null;
                  },
                ),
                DropdownButtonFormField<ReminderIntervalUnit>(
                  initialValue: _alarmGapUnit,
                  decoration: const InputDecoration(labelText: 'Gap unit'),
                  items: [
                    for (final unit in ReminderIntervalUnit.values)
                      DropdownMenuItem(value: unit, child: Text(unit.label)),
                  ],
                  onChanged: (unit) {
                    if (unit != null) setState(() => _alarmGapUnit = unit);
                  },
                ),
                const SizedBox(height: 12),
                Text(
                  'Active days',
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
                if (_scanError != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      _scanError!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
              ] else if (_scanError != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    _scanError!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: _scanning || _saving ? null : () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      if (_availableTimes != null)
        TextButton(
          onPressed: _scanning || _saving ? null : _scan,
          child: const Text('Rescan'),
        ),
      FilledButton(
        onPressed: _scanning || _saving
            ? null
            : _availableTimes == null
            ? _scan
            : _save,
        child: _scanning || _saving
            ? const SizedBox.square(
                dimension: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Text(_availableTimes == null ? 'Scan website' : 'Create alarms'),
      ),
    ],
  );

  String? _validateUrl(String? value) {
    final uri = Uri.tryParse(value?.trim() ?? '');
    if (uri == null ||
        !uri.hasAuthority ||
        uri.host.isEmpty ||
        uri.scheme != 'https' ||
        uri.userInfo.isNotEmpty) {
      return 'Enter a valid HTTPS URL.';
    }
    return null;
  }

  String? _validateTimeZone(String? value) {
    final timeZone = value?.trim() ?? '';
    if (timeZone.isEmpty ||
        !tz.timeZoneDatabase.locations.containsKey(timeZone)) {
      return 'Enter a valid IANA time zone.';
    }
    return null;
  }

  Future<void> _pickAutoScanTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: _autoScanTime,
    );
    if (time != null) setState(() => _autoScanTime = time);
  }

  Future<void> _scan() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _scanning = true;
      _scanError = null;
    });
    try {
      final times = await ref
          .read(websiteTimeSourceProvider)
          .discoverTimes(url: _url.text.trim());
      if (!mounted) return;
      setState(() {
        _availableTimes = times;
        _selectedTimes = times.toSet();
      });
    } on Object catch (error) {
      if (mounted) {
        setState(() => _scanError = 'Could not scan this page: $error');
      }
    } finally {
      if (mounted) setState(() => _scanning = false);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedTimes.isEmpty) {
      setState(() => _scanError = 'Select at least one time.');
      return;
    }
    if (_days.isEmpty) {
      setState(() => _scanError = 'Select at least one active day.');
      return;
    }

    final uri = Uri.parse(_url.text.trim());
    final source = Source(
      id: const Uuid().v4(),
      name: _name.text.trim().isEmpty ? uri.host : _name.text.trim(),
      type: SourceType.website,
      timeZone: _timeZone.text.trim(),
      websiteUrl: uri.toString(),
      autoScanEnabled: _autoScanEnabled,
      autoScanHour: _autoScanTime.hour,
      autoScanMinute: _autoScanTime.minute,
      websiteTimes: _availableTimes!,
    );
    final count = int.parse(_alarmCount.text.trim());
    final gap = int.parse(_alarmGap.text.trim()) * _alarmGapUnit.secondsPerUnit;
    final rules = _selectedTimes.map(
      (time) => Rule(
        id: const Uuid().v4(),
        sourceId: source.id,
        titleFilter: time,
        daysOfWeek: _days,
        offsetMinutes: 0,
        reminderCount: count,
        reminderIntervalSeconds: gap,
        label: time,
      ),
    );

    final repository = ref.read(appRepositoryProvider);
    setState(() => _saving = true);
    try {
      await repository.saveSourceWithRules(source, rules);
      await refreshWebsiteAutoScanWork(repository);
      if (mounted) Navigator.pop(context, true);
    } on Object catch (error) {
      if (mounted) setState(() => _scanError = 'Could not save source: $error');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }
}

class _EditWebsiteDialog extends ConsumerStatefulWidget {
  const _EditWebsiteDialog({required this.source});

  final Source source;

  @override
  ConsumerState<_EditWebsiteDialog> createState() => _EditWebsiteDialogState();
}

class _EditWebsiteDialogState extends ConsumerState<_EditWebsiteDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.source.name);
  late final _url = TextEditingController(text: widget.source.websiteUrl);
  late final _timeZone = TextEditingController(text: widget.source.timeZone);
  late bool _autoScanEnabled = widget.source.autoScanEnabled;
  late TimeOfDay _autoScanTime = TimeOfDay(
    hour: widget.source.autoScanHour,
    minute: widget.source.autoScanMinute,
  );
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _url.dispose();
    _timeZone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Edit source'),
    content: SizedBox(
      width: 440,
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Source name'),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Enter a name.'
                  : null,
            ),
            TextFormField(
              controller: _url,
              keyboardType: TextInputType.url,
              decoration: const InputDecoration(labelText: 'Website URL'),
              validator: (value) {
                final uri = Uri.tryParse(value?.trim() ?? '');
                return uri == null ||
                        !uri.hasAuthority ||
                        uri.host.isEmpty ||
                        uri.scheme != 'https' ||
                        uri.userInfo.isNotEmpty
                    ? 'Enter a valid HTTPS URL.'
                    : null;
              },
            ),
            TextFormField(
              controller: _timeZone,
              decoration: const InputDecoration(labelText: 'Time zone (IANA)'),
              validator: (value) =>
                  value == null ||
                      !tz.timeZoneDatabase.locations.containsKey(value.trim())
                  ? 'Enter a valid IANA time zone.'
                  : null,
            ),
            if (websiteAutoScanSupported)
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Automatically scan daily'),
                subtitle: const Text('Best-effort; Android may delay scans.'),
                value: _autoScanEnabled,
                onChanged: (enabled) =>
                    setState(() => _autoScanEnabled = enabled),
              ),
            if (websiteAutoScanSupported && _autoScanEnabled)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Daily scan time'),
                subtitle: Text(_autoScanTime.format(context)),
                trailing: const Icon(Icons.schedule),
                onTap: _pickAutoScanTime,
              ),
          ],
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: _saving ? null : () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(
        onPressed: _saving ? null : _save,
        child: _saving
            ? const SizedBox.square(
                dimension: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Text('Save source'),
      ),
    ],
  );

  Future<void> _pickAutoScanTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: _autoScanTime,
    );
    if (time != null) setState(() => _autoScanTime = time);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final websiteUrl = Uri.parse(_url.text.trim()).toString();
    final sameWebsite = websiteUrl == widget.source.websiteUrl;
    final source = Source(
      id: widget.source.id,
      name: _name.text.trim(),
      type: SourceType.website,
      timeZone: _timeZone.text.trim(),
      websiteUrl: websiteUrl,
      websiteKeyword: widget.source.websiteKeyword,
      autoScanEnabled: _autoScanEnabled,
      autoScanHour: _autoScanTime.hour,
      autoScanMinute: _autoScanTime.minute,
      websiteTimes: sameWebsite ? widget.source.websiteTimes : const [],
      websiteLastScanDateKey: sameWebsite
          ? widget.source.websiteLastScanDateKey
          : null,
    );
    final repository = ref.read(appRepositoryProvider);
    setState(() => _saving = true);
    try {
      await repository.saveSource(source);
      await refreshWebsiteAutoScanWork(repository);
      if (mounted) Navigator.pop(context, true);
    } on Object catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not save source: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }
}

class _EditBasicSourceDialog extends ConsumerStatefulWidget {
  const _EditBasicSourceDialog({required this.source});

  final Source source;

  @override
  ConsumerState<_EditBasicSourceDialog> createState() =>
      _EditBasicSourceDialogState();
}

class _EditBasicSourceDialogState
    extends ConsumerState<_EditBasicSourceDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.source.name);
  late final _timeZone = TextEditingController(text: widget.source.timeZone);
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _timeZone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Edit source'),
    content: SizedBox(
      width: 440,
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Source name'),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Enter a name.'
                  : null,
            ),
            TextFormField(
              controller: _timeZone,
              decoration: const InputDecoration(labelText: 'Time zone (IANA)'),
              validator: (value) =>
                  value == null ||
                      !tz.timeZoneDatabase.locations.containsKey(value.trim())
                  ? 'Enter a valid IANA time zone.'
                  : null,
            ),
          ],
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: _saving ? null : () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(
        onPressed: _saving ? null : _save,
        child: _saving
            ? const SizedBox.square(
                dimension: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Text('Save source'),
      ),
    ],
  );

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final old = widget.source;
    final source = Source(
      id: old.id,
      name: _name.text.trim(),
      type: old.type,
      timeZone: _timeZone.text.trim(),
      city: old.city,
      country: old.country,
      websiteUrl: old.websiteUrl,
      websiteKeyword: old.websiteKeyword,
      latitude: old.latitude,
      longitude: old.longitude,
      calculationMethod: old.calculationMethod,
      manualAdjustments: old.manualAdjustments,
    );
    setState(() => _saving = true);
    try {
      await ref.read(appRepositoryProvider).saveSource(source);
      if (mounted) Navigator.pop(context, true);
    } on Object catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not save source: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }
}

class _ErrorMessage extends StatelessWidget {
  const _ErrorMessage({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Text(message, textAlign: TextAlign.center),
    ),
  );
}
