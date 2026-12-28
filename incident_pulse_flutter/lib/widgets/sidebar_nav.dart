import 'package:flutter/material.dart';

import '../core/config/env_config.dart';
import '../core/theme/app_theme.dart';
import 'focus_ring.dart';

enum NavSection {
  overview,
  services,
  incidents,
  activity,
}

/// Crisp architectural left navigation rail aligned to [AppLayout] metrics.
class SidebarNav extends StatelessWidget {
  const SidebarNav({
    required this.selected,
    required this.activeIncidents,
    required this.eventCount,
    required this.onSelect,
    required this.onOpenDemoVideo,
    super.key,
  });

  final NavSection selected;
  final int activeIncidents;
  final int eventCount;
  final ValueChanged<NavSection> onSelect;
  final VoidCallback onOpenDemoVideo;

  String get _apiHost {
    final uri = Uri.tryParse(EnvConfig.serverUrl);
    return uri?.host.isNotEmpty == true ? uri!.host : EnvConfig.serverUrl;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppLayout.sidebarWidth,
      decoration: const BoxDecoration(
        color: AppPalette.sidebar,
        border: Border(right: BorderSide(color: AppPalette.border)),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: AppLayout.topBarHeight,
              padding: const EdgeInsets.symmetric(
                horizontal: AppLayout.panelPadX,
              ),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: AppPalette.border)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 22,
                    height: 22,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppPalette.textPrimary,
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppPalette.canvas,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text(
                      'Incident Pulse',
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.2,
                        color: AppPalette.textPrimary,
                      ),
                    ),
                  ),
                  Text(
                    'v4.2',
                    style: AppTheme.mono(
                      fontSize: 10.5,
                      color: AppPalette.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppLayout.panelPadX,
              ),
              child: Text('MONITORING', style: AppTheme.labelCaps()),
            ),
            const SizedBox(height: 8),
            _NavItem(
              icon: Icons.grid_view_sharp,
              label: 'Overview',
              isSelected: selected == NavSection.overview,
              onTap: () => onSelect(NavSection.overview),
            ),
            _NavItem(
              icon: Icons.dns_outlined,
              label: 'Services',
              isSelected: selected == NavSection.services,
              onTap: () => onSelect(NavSection.services),
            ),
            _NavItem(
              icon: Icons.report_problem_outlined,
              label: 'Incidents',
              badge: activeIncidents > 0 ? '$activeIncidents' : null,
              badgeColor: AppPalette.red,
              isSelected: selected == NavSection.incidents,
              onTap: () => onSelect(NavSection.incidents),
            ),
            _NavItem(
              icon: Icons.terminal_outlined,
              label: 'Live Stream',
              badge: eventCount > 0 ? '$eventCount' : null,
              badgeColor: AppPalette.emerald,
              isSelected: selected == NavSection.activity,
              onTap: () => onSelect(NavSection.activity),
            ),
            const SizedBox(height: 18),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppLayout.panelPadX,
              ),
              child: Text('RESOURCES', style: AppTheme.labelCaps()),
            ),
            const SizedBox(height: 8),
            _NavItem(
              icon: Icons.play_circle_outline,
              label: 'Demo Video',
              badge: '0:48',
              badgeColor: AppPalette.cyan,
              isSelected: false,
              onTap: onOpenDemoVideo,
            ),
            const Spacer(),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.all(AppLayout.panelPadX),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.link_rounded,
                        size: 13,
                        color: AppPalette.iconMuted,
                      ),
                      const SizedBox(width: 6),
                      Text('API HOST', style: AppTheme.labelCaps(fontSize: 10)),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    _apiHost,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.mono(
                      fontSize: 10.5,
                      color: AppPalette.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.badge,
    this.badgeColor = AppPalette.cyan,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final String? badge;
  final Color badgeColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
      child: Material(
        color: isSelected ? AppPalette.surfaceElevated : Colors.transparent,
        borderRadius: BorderRadius.circular(AppTheme.radiusSharp),
        child: FocusRingInkWell(
          onTap: onTap,
          hoverColor: AppPalette.surface,
          semanticLabel:
              badge != null ? '$label, $badge active' : label,
          child: SizedBox(
            height: 36,
            child: Row(
              children: [
                Container(
                  width: 2,
                  height: 18,
                  color: isSelected ? AppPalette.cyan : Colors.transparent,
                ),
                const SizedBox(width: 10),
                Icon(
                  icon,
                  size: 15,
                  color: isSelected
                      ? AppPalette.textPrimary
                      : AppPalette.iconMuted,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w500,
                      color: isSelected
                          ? AppPalette.textPrimary
                          : AppPalette.textSecondary,
                    ),
                  ),
                ),
                if (badge != null) ...[
                  Text(
                    badge!.padLeft(2, '0'),
                    style: AppTheme.mono(
                      fontSize: 11,
                      color: badgeColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 10),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
