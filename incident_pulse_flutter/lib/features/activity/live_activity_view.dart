import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../state/pulse_controller.dart';
import '../../widgets/terminal_log_viewer.dart';

class LiveActivityView extends StatelessWidget {
  const LiveActivityView({
    required this.controller,
    super.key,
  });

  final PulseController controller;

  @override
  Widget build(BuildContext context) {
    return TerminalLogViewer(
      events: controller.events,
      connectionState: controller.connectionState,
      title: 'SERVERPOD STREAM LOG',
      channel: 'pulse.events (${controller.events.length} buffered)',
      minLinesHeight: 460,
      trailing: TextButton.icon(
        onPressed: controller.reconnectStreamNow,
        icon: const Icon(Icons.sync, size: 13, color: AppPalette.textSecondary),
        label: OneLineText(
          'RECONNECT',
          style: AppTheme.mono(
            fontSize: 10.5,
            color: AppPalette.textSecondary,
          ),
        ),
      ),
    );
  }
}
