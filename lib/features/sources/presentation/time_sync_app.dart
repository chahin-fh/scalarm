import 'dart:io';

import 'package:alarm/alarm.dart';
import 'package:alarm/utils/alarm_set.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../alarms/presentation/alarms_screen.dart';
import '../../alarms/presentation/alarm_ringing_screen.dart';
import 'sources_screen.dart';

class ScalarmApp extends StatelessWidget {
  const ScalarmApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'scalarm',
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xff136b61),
        brightness: Brightness.light,
      ),
      useMaterial3: true,
    ),
    home: const _AlarmAwareHome(),
  );
}

class _AlarmAwareHome extends StatelessWidget {
  const _AlarmAwareHome();

  @override
  Widget build(BuildContext context) => StreamBuilder<AlarmSet>(
    stream: Alarm.ringing,
    initialData: Alarm.ringing.value,
    builder: (context, snapshot) {
      final ringing = snapshot.data;
      return ringing == null || ringing.alarms.isEmpty
          ? const _ScalarmShell()
          : AlarmRingingScreen(ringing: ringing);
    },
  );
}

class _ScalarmShell extends StatefulWidget {
  const _ScalarmShell();

  @override
  State<_ScalarmShell> createState() => _ScalarmShellState();
}

class _ScalarmShellState extends State<_ScalarmShell> {
  static const _deviceChannel = MethodChannel(
    'com.scalarm.scalarm/device_timezone',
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
    appBar: AppBar(title: const Text('scalarm')),
    body: IndexedStack(
      index: _selectedIndex,
      children: [
        SourcesScreen(timeZone: _timeZone),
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
          icon: Icon(Icons.alarm_outlined),
          selectedIcon: Icon(Icons.alarm),
          label: 'Alarms',
        ),
      ],
    ),
  );
}
