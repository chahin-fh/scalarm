import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:uuid/uuid.dart';

import '../../../core/providers.dart';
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
          const Text('Choose where TimeSync gets its event times.'),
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
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () => showDialog<void>(
                      context: context,
                      builder: (_) => const _AddAladhanDialog(),
                    ),
                    icon: const Icon(Icons.add),
                    label: const Text('Add Aladhan source'),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => showDialog<void>(
                      context: context,
                      builder: (_) => _AddWebsiteDialog(timeZone: timeZone),
                    ),
                    icon: const Icon(Icons.language),
                    label: const Text('Add website source'),
                  ),
                ),
              ],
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
        'No sources yet.\nAdd an Aladhan or website source to start creating alarms.',
        textAlign: TextAlign.center,
      ),
    ),
  );
}

class _SourceCard extends StatelessWidget {
  const _SourceCard({required this.source});

  final Source source;

  @override
  Widget build(BuildContext context) {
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
          SourceType.website =>
            '${source.websiteKeyword} · ${source.timeZone}\n$location',
          _ => '$location\n${source.timeZone}',
        }),
        isThreeLine: true,
      ),
    );
  }
}

class _AddAladhanDialog extends ConsumerStatefulWidget {
  const _AddAladhanDialog();

  @override
  ConsumerState<_AddAladhanDialog> createState() => _AddAladhanDialogState();
}

class _AddAladhanDialogState extends ConsumerState<_AddAladhanDialog> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _city = TextEditingController(text: 'London');
  final _country = TextEditingController(text: 'United Kingdom');
  final _latitude = TextEditingController();
  final _longitude = TextEditingController();
  final _adjustments = {
    'Fajr': TextEditingController(text: '0'),
    'Dhuhr': TextEditingController(text: '0'),
    'Asr': TextEditingController(text: '0'),
    'Maghrib': TextEditingController(text: '0'),
    'Isha': TextEditingController(text: '0'),
  };
  bool _useCoordinates = false;
  bool _saving = false;
  int _method = 3;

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
    title: const Text('Add Aladhan source'),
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
      id: const Uuid().v4(),
      name: _name.text.trim().isEmpty
          ? (_useCoordinates ? 'Aladhan location' : city!)
          : _name.text.trim(),
      type: SourceType.aladhan,
      timeZone: 'UTC',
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
      if (mounted) Navigator.pop(context);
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
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _url = TextEditingController();
  final _keyword = TextEditingController();
  late final TextEditingController _timeZone = TextEditingController(
    text: widget.timeZone,
  );
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _url.dispose();
    _keyword.dispose();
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
                decoration: const InputDecoration(
                  labelText: 'Website URL',
                  hintText: 'https://example.com',
                ),
                validator: _validateUrl,
              ),
              TextFormField(
                controller: _keyword,
                decoration: const InputDecoration(
                  labelText: 'Keyword in the div',
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter the keyword to find.'
                    : null,
              ),
              TextFormField(
                controller: _timeZone,
                decoration: const InputDecoration(
                  labelText: 'Time zone (IANA)',
                  helperText: 'Times without dates repeat daily.',
                ),
                validator: _validateTimeZone,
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

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final uri = Uri.parse(_url.text.trim());
    final source = Source(
      id: const Uuid().v4(),
      name: _name.text.trim(),
      type: SourceType.website,
      timeZone: _timeZone.text.trim(),
      websiteUrl: uri.toString(),
      websiteKeyword: _keyword.text.trim(),
    );

    setState(() => _saving = true);
    try {
      await ref.read(appRepositoryProvider).saveSource(source);
      if (mounted) Navigator.pop(context);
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
