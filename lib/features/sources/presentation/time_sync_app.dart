import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../alarms/presentation/alarms_screen.dart';
import '../../rules/presentation/rules_screen.dart';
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
  static const _deviceChannel = MethodChannel(
    'com.timesync.timesync/device_timezone',
  );

  int _selectedIndex = 0;
  String _timeZone = 'Etc/UTC';

  @override
  void initState() {
    super.initState();
    if (Platform.isAndroid) _initializeTimeZone();
  }

  Future<void> _initializeTimeZone() async {
    final timeZone = await _deviceChannel.invokeMethod<String>('getTimeZone');
    if (!mounted || timeZone == null) return;
    if (timeZone.isNotEmpty) {
      setState(() => _timeZone = timeZone);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('TimeSync')),
    body: IndexedStack(
      index: _selectedIndex,
      children: [
        SourcesScreen(timeZone: _timeZone),
        const RulesScreen(),
        const AlarmsScreen(),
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
      ],
    ),
  );
}
