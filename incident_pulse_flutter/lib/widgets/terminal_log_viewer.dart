import 'package:flutter/material.dart';
import 'package:incident_pulse_client/incident_pulse_client.dart';

import '../core/theme/app_theme.dart';
import '../core/utils/time_format.dart';
import '../state/pulse_controller.dart';
import 'status_badge.dart';

/// Developer terminal style live WebSocket log viewer (`> 17:53:25 [event] ...`).
class TerminalLogViewer extends StatefulWidget {
  const TerminalLogViewer({
    required this.events,
    required this.connectionState,
    this.title = 'LIVE STREAM FEED',
    this.channel = 'pulse.events',
    this.trailing,
    this.minLinesHeight = 252,
    super.key,
  });

  final List<PulseEvent> events;
  final PulseConnectionState connectionState;
  final String title;
  final String channel;
  final Widget? trailing;
  final double minLinesHeight;

  @override
  State<TerminalLogViewer> createState() => _TerminalLogViewerState();
}

class _TerminalLogViewerState extends State<TerminalLogViewer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _cursorBlink;

  @override
  void initState() {
    super.initState();
    _cursorBlink = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _cursorBlink.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final (dotColor, statusText) = switch (widget.connectionState) {
      PulseConnectionState.live => (AppPalette.emerald, 'connected'),
      PulseConnectionState.connecting => (AppPalette.amber, 'connecting'),
      PulseConnectionState.reconnecting => (AppPalette.amber, 'reconnecting'),
    };

    return Container(
      decoration: BoxDecoration(
        color: AppPalette.terminal,
        borderRadius: BorderRadius.circular(AppTheme.radiusPanel),
        border: Border.all(color: AppPalette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: AppLayout.panelHeaderHeight,
            padding: const EdgeInsets.symmetric(
              horizontal: AppLayout.panelPadX,
            ),
            decoration: const BoxDecoration(
              color: AppPalette.surface,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(AppTheme.radiusPanel),
              ),
              border: Border(bottom: BorderSide(color: AppPalette.border)),
            ),
            child: Row(
              children: [
                StatusDot(color: dotColor, size: 6),
                const SizedBox(width: 8),
                Text(
                  widget.title,
                  style: AppTheme.labelCaps(color: AppPalette.textSecondary),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    widget.channel,
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.mono(
                      fontSize: 10.5,
                      color: AppPalette.textMuted,
                    ),
                  ),
                ),
                const Spacer(),
                if (widget.trailing != null) widget.trailing!,
              ],
            ),
          ),
          ConstrainedBox(
            constraints: BoxConstraints(minHeight: widget.minLinesHeight),
            child: Padding(
              padding: const EdgeInsets.all(AppLayout.panelPadX),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (widget.events.isEmpty)
                    Text(
                      '> subscribed to ${widget.channel} [$statusText]',
                      style: AppTheme.mono(
                        fontSize: 11.5,
                        color: widget.connectionState ==
                                PulseConnectionState.reconnecting
                            ? AppPalette.red
                            : AppPalette.textMuted,
                        height: 1.55,
                      ),
                    )
                  else
                    for (final event in widget.events)
                      TerminalLogLine(event: event),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Text(
                          widget.connectionState ==
                                  PulseConnectionState.reconnecting
                              ? '> stream disconnected — retrying '
                              : '> awaiting events ',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTheme.mono(
                            fontSize: 11.5,
                            color: widget.connectionState ==
                                    PulseConnectionState.reconnecting
                                ? AppPalette.red
                                : AppPalette.textMuted,
                          ),
                        ),
                      ),
                      FadeTransition(
                        opacity: _cursorBlink,
                        child: Container(
                          width: 7,
                          height: 13,
                          color: dotColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TerminalLogLine extends StatelessWidget {
  const TerminalLogLine({required this.event, super.key});

  final PulseEvent event;

  @override
  Widget build(BuildContext context) {
    final tagColor = _eventColor(event.eventType);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.5),
      child: SelectableText.rich(
        TextSpan(
          style: AppTheme.mono(
            fontSize: 11.5,
            color: AppPalette.textSecondary,
            height: 1.5,
          ),
          children: [
            TextSpan(
              text: '> ',
              style: AppTheme.mono(
                fontSize: 11.5,
                color: AppPalette.textMuted,
                fontWeight: FontWeight.w600,
              ),
            ),
            TextSpan(
              text: '${TimeFormat.clock(event.timestamp)} ',
              style: AppTheme.mono(
                fontSize: 11.5,
                color: AppPalette.textMuted,
              ),
            ),
            TextSpan(
              text: '[${event.eventType}] ',
              style: AppTheme.mono(
                fontSize: 11.5,
                color: tagColor,
                fontWeight: FontWeight.w600,
              ),
            ),
            TextSpan(
              text: event.summary,
              style: AppTheme.mono(
                fontSize: 11.5,
                color: AppPalette.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _eventColor(String type) {
    if (type == 'incident.simulated') return AppPalette.red;
    if (type == 'incident.resolved') return AppPalette.emerald;
    if (type.startsWith('stream.') || type.startsWith('system.')) {
      return AppPalette.emerald;
    }
    if (type.contains('deleted')) return AppPalette.red;
    if (type.startsWith('incident.')) return AppPalette.amber;
    if (type.startsWith('status_update.')) return AppPalette.cyan;
    return AppPalette.cyan;
  }
}
