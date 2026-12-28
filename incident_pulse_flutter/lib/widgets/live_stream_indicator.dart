import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import '../state/pulse_controller.dart';
import 'focus_ring.dart';

/// Compact terminal-style WebSocket connection badge pairing color with explicit text.
class LiveStreamIndicator extends StatefulWidget {
  const LiveStreamIndicator({
    required this.state,
    required this.onTap,
    super.key,
  });

  final PulseConnectionState state;
  final VoidCallback onTap;

  @override
  State<LiveStreamIndicator> createState() => _LiveStreamIndicatorState();
}

class _LiveStreamIndicatorState extends State<LiveStreamIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (widget.state) {
      PulseConnectionState.live => ('LIVE', AppPalette.emerald),
      PulseConnectionState.connecting => ('CONNECTING', AppPalette.amber),
      PulseConnectionState.reconnecting => ('RECONNECTING', AppPalette.amber),
    };
    final isReconnecting = widget.state == PulseConnectionState.reconnecting;

    return Tooltip(
      message: isReconnecting
          ? 'WebSocket disconnected — reconnecting automatically (click to retry now)'
          : 'WebSocket stream status: $label (click to reconnect)',
      child: FocusRingInkWell(
        onTap: widget.onTap,
        semanticLabel: 'WebSocket stream $label, press to reconnect',
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
          decoration: BoxDecoration(
            color: AppPalette.terminal,
            borderRadius: BorderRadius.circular(AppTheme.radiusSharp),
            border: Border.all(
              color: isReconnecting
                  ? AppPalette.amber.withValues(alpha: 0.7)
                  : AppPalette.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Animated opacity applied to a single dot layer (no overlap fade glitches).
              AnimatedBuilder(
                animation: _pulse,
                builder: (_, child) {
                  final shouldPulse = widget.state == PulseConnectionState.live ||
                      widget.state == PulseConnectionState.connecting ||
                      isReconnecting;
                  final opacity =
                      shouldPulse ? 0.4 + (_pulse.value * 0.6) : 1.0;
                  return Opacity(opacity: opacity, child: child);
                },
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: color.withValues(alpha: 0.28),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 7),
              Text(
                label,
                maxLines: 1,
                softWrap: false,
                style: AppTheme.mono(
                  fontSize: 10.5,
                  color: color,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
