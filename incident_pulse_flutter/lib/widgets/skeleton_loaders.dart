import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';

/// Obsidian-toned shimmer loader strictly using our neutral Zinc gray palette
/// (`#111113` base, `#1B1B1F` subtle sweep, `#222225` hairlines) and exact
/// panel geometry to prevent blank flashes or layout shifts on initial load.
class DashboardSkeleton extends StatefulWidget {
  const DashboardSkeleton({super.key});

  @override
  State<DashboardSkeleton> createState() => _DashboardSkeletonState();
}

class _DashboardSkeletonState extends State<DashboardSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _shimmer;

  @override
  void initState() {
    super.initState();
    _shimmer = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1450),
    )..repeat();
  }

  @override
  void dispose() {
    _shimmer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _shimmer,
      builder: (context, _) {
        final t = _shimmer.value;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _MetricStripSkeleton(progress: t),
            const SizedBox(height: AppLayout.sectionGap),
            _UptimeMatrixSkeleton(progress: t),
            const SizedBox(height: AppLayout.sectionGap),
            LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 900;
                final incidents = _IncidentsSkeleton(progress: t);
                final terminal = _TerminalSkeleton(progress: t);
                if (!isWide) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      incidents,
                      const SizedBox(height: AppLayout.sectionGap),
                      terminal,
                    ],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: incidents),
                    const SizedBox(width: AppLayout.sectionGap),
                    Expanded(flex: 2, child: terminal),
                  ],
                );
              },
            ),
          ],
        );
      },
    );
  }
}

class _ShimmerBar extends StatelessWidget {
  const _ShimmerBar({
    required this.progress,
    required this.height,
    this.width,
    this.radius = 2,
  });

  final double progress;
  final double height;
  final double? width;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final shift = (progress * 3.0) - 1.5;
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: LinearGradient(
          begin: Alignment(shift - 0.8, 0),
          end: Alignment(shift + 0.8, 0),
          colors: const [
            AppPalette.surfaceElevated,
            AppPalette.border,
            AppPalette.surfaceElevated,
          ],
        ),
      ),
    );
  }
}

class _MetricStripSkeleton extends StatelessWidget {
  const _MetricStripSkeleton({required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusPanel),
        border: Border.all(color: AppPalette.border),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final singleRow = constraints.maxWidth >= 700;
          Widget cell() => ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 74),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppLayout.panelPadX,
                    vertical: 14,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _ShimmerBar(progress: progress, width: 82, height: 10),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          _ShimmerBar(progress: progress, width: 52, height: 22),
                          const SizedBox(width: 8),
                          _ShimmerBar(progress: progress, width: 46, height: 11),
                        ],
                      ),
                    ],
                  ),
                ),
              );

          if (singleRow) {
            return IntrinsicHeight(
              child: Row(
                children: [
                  for (var i = 0; i < 4; i++) ...[
                    Expanded(child: cell()),
                    if (i < 3) const VerticalDivider(width: 1),
                  ],
                ],
              ),
            );
          }

          return Column(
            children: [
              IntrinsicHeight(
                child: Row(
                  children: [
                    Expanded(child: cell()),
                    const VerticalDivider(width: 1),
                    Expanded(child: cell()),
                  ],
                ),
              ),
              const Divider(height: 1),
              IntrinsicHeight(
                child: Row(
                  children: [
                    Expanded(child: cell()),
                    const VerticalDivider(width: 1),
                    Expanded(child: cell()),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _UptimeMatrixSkeleton extends StatelessWidget {
  const _UptimeMatrixSkeleton({required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppPalette.surface,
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
            child: Row(
              children: [
                Text(
                  'SERVICE HEALTH',
                  style: AppTheme.labelCaps(color: AppPalette.textSecondary),
                ),
                const SizedBox(width: 10),
                Text(
                  'SYNCING 30D SLA...',
                  style: AppTheme.mono(
                    fontSize: 10.5,
                    color: AppPalette.textMuted,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          for (var r = 0; r < 4; r++) ...[
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppLayout.panelPadX,
                vertical: 12,
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 148,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _ShimmerBar(progress: progress, width: 104, height: 12),
                        const SizedBox(height: 5),
                        _ShimmerBar(progress: progress, width: 72, height: 9),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Row(
                      children: [
                        for (var t = 0; t < 20; t++) ...[
                          Expanded(
                            child: _ShimmerBar(
                              progress: (progress + (t * 0.02)) % 1.0,
                              height: 18,
                              radius: 1.5,
                            ),
                          ),
                          if (t < 19) const SizedBox(width: 3),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  _ShimmerBar(progress: progress, width: 52, height: 12),
                ],
              ),
            ),
            if (r < 3) const Divider(height: 1),
          ],
          const Divider(height: 1),
          Container(
            height: 32,
            padding: const EdgeInsets.symmetric(
              horizontal: AppLayout.panelPadX,
            ),
            alignment: Alignment.centerLeft,
            child: _ShimmerBar(progress: progress, width: 124, height: 9),
          ),
        ],
      ),
    );
  }
}

class _IncidentsSkeleton extends StatelessWidget {
  const _IncidentsSkeleton({required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppPalette.surface,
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
            child: Row(
              children: [
                Text(
                  'RECENT INCIDENTS',
                  style: AppTheme.labelCaps(color: AppPalette.textSecondary),
                ),
                const SizedBox(width: 10),
                Text(
                  'LOADING...',
                  style: AppTheme.mono(
                    fontSize: 10.5,
                    color: AppPalette.textMuted,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          for (var r = 0; r < 5; r++) ...[
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppLayout.panelPadX,
                vertical: 12,
              ),
              child: Row(
                children: [
                  _ShimmerBar(progress: progress, width: 46, height: 12),
                  const SizedBox(width: 14),
                  Expanded(
                    flex: 3,
                    child: _ShimmerBar(progress: progress, height: 12),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _ShimmerBar(progress: progress, height: 12),
                  ),
                  const SizedBox(width: 14),
                  _ShimmerBar(progress: progress, width: 88, height: 18),
                ],
              ),
            ),
            if (r < 4) const Divider(height: 1),
          ],
        ],
      ),
    );
  }
}

class _TerminalSkeleton extends StatelessWidget {
  const _TerminalSkeleton({required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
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
                Text(
                  'LIVE STREAM FEED',
                  style: AppTheme.labelCaps(color: AppPalette.textSecondary),
                ),
                const SizedBox(width: 10),
                Text(
                  'pulse.events',
                  style: AppTheme.mono(
                    fontSize: 10.5,
                    color: AppPalette.textMuted,
                  ),
                ),
              ],
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 252),
            child: Padding(
              padding: const EdgeInsets.all(AppLayout.panelPadX),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '> establishing websocket stream...',
                    style: AppTheme.mono(
                      fontSize: 11.5,
                      color: AppPalette.textMuted,
                    ),
                  ),
                  const SizedBox(height: 14),
                  _ShimmerBar(progress: progress, width: 220, height: 11),
                  const SizedBox(height: 10),
                  _ShimmerBar(progress: progress, width: 180, height: 11),
                  const SizedBox(height: 10),
                  _ShimmerBar(progress: progress, width: 250, height: 11),
                  const SizedBox(height: 10),
                  _ShimmerBar(progress: progress, width: 160, height: 11),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
