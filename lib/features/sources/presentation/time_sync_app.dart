import 'package:flutter/material.dart';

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
  int _selectedIndex = 0;

  static const _pages = [SourcesScreen(), RulesScreen(), AlarmsScreen()];

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('TimeSync')),
    body: IndexedStack(index: _selectedIndex, children: _pages),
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
