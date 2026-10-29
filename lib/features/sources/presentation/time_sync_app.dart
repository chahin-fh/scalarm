import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../alarms/presentation/alarms_screen.dart';
import '../../rules/presentation/rules_screen.dart';
import 'shared_import_screen.dart';
import 'sources_screen.dart';

class TimeSyncApp extends StatelessWidget {
  const TimeSyncApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'TimeSync',
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xff136b61),
        brightness: Brightness.light,
      ),
      useMaterial3: true,
    ),
    home: const _TimeSyncShell(),
  );
}

class _TimeSyncShell extends StatefulWidget {
  const _TimeSyncShell();

  @override
  State<_TimeSyncShell> createState() => _TimeSyncShellState();
}

class _TimeSyncShellState extends State<_TimeSyncShell> {
  static const _sharingChannel = MethodChannel(
    'com.timesync.timesync/shared_text',
  );

  int _selectedIndex = 0;
  String _timeZone = 'UTC';
  String? _sharedText;

  @override
  void initState() {
    super.initState();
    if (Platform.isAndroid) _initializeSharing();
  }

  Future<void> _initializeSharing() async {
    _sharingChannel.setMethodCallHandler((call) async {
      if (call.method != 'sharedText') {
        throw MissingPluginException(
          'Unsupported sharing method: ${call.method}',
        );
      }
      _acceptSharedText(call.arguments);
    });
    final response = await _sharingChannel.invokeMapMethod<String, Object?>(
      'markReady',
    );
    if (!mounted || response == null) return;
    final timeZone = response['timeZone'];
    if (timeZone is String && timeZone.isNotEmpty) {
      setState(() => _timeZone = timeZone);
    }
    final sharedTexts = response['sharedTexts'];
    if (sharedTexts is List) {
      for (final sharedText in sharedTexts) {
        _acceptSharedText(sharedText);
      }
    }
  }

  void _acceptSharedText(Object? payload) {
    if (payload is! Map) {
      throw const FormatException('Shared text payload must be an object.');
    }
    final text = payload['text'];
    final timeZone = payload['timeZone'];
    if (text is! String || timeZone is! String) {
      throw const FormatException('Shared text payload is incomplete.');
    }
    if (!mounted) return;
    setState(() {
      _sharedText = text;
      _timeZone = timeZone;
      _selectedIndex = 3;
    });
  }

  void _onImportCompleted() {
    setState(() {
      _sharedText = null;
      _selectedIndex = 2;
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('TimeSync')),
    body: IndexedStack(
      index: _selectedIndex,
      children: [
        const SourcesScreen(),
        const RulesScreen(),
        const AlarmsScreen(),
        SharedImportScreen(
          sharedText: _sharedText,
          timeZone: _timeZone,
          onImported: _onImportCompleted,
        ),
      ],
    ),
    bottomNavigationBar: NavigationBar(
      selectedIndex: _selectedIndex,
      onDestinationSelected: (index) => setState(() => _selectedIndex = index),
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.source_outlined),
          selectedIcon: Icon(Icons.source),
          label: 'Sources',
        ),
        NavigationDestination(
          icon: Icon(Icons.rule_outlined),
          selectedIcon: Icon(Icons.rule),
          label: 'Rules',
        ),
        NavigationDestination(
          icon: Icon(Icons.alarm_outlined),
          selectedIcon: Icon(Icons.alarm),
          label: 'Alarms',
        ),
        NavigationDestination(
          icon: Icon(Icons.text_snippet_outlined),
          selectedIcon: Icon(Icons.text_snippet),
          label: 'Import',
        ),
      ],
    ),
  );
}
