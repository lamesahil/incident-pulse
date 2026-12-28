import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/dashboard/dashboard_screen.dart';
import 'state/pulse_controller.dart';

class IncidentPulseApp extends StatefulWidget {
  const IncidentPulseApp({
    required this.controller,
    super.key,
  });

  final PulseController controller;

  @override
  State<IncidentPulseApp> createState() => _IncidentPulseAppState();
}

class _IncidentPulseAppState extends State<IncidentPulseApp> {
  @override
  void initState() {
    super.initState();
    widget.controller.start();
  }

  @override
  void dispose() {
    widget.controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Incident Pulse — Real-Time Status & Incident Command',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      themeMode: ThemeMode.dark,
      home: DashboardScreen(controller: widget.controller),
    );
  }
}
