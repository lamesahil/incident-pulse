import 'package:flutter/material.dart';
import 'package:incident_pulse_client/incident_pulse_client.dart';

import '../../core/theme/app_theme.dart';
import '../../state/pulse_controller.dart';
import '../../widgets/live_stream_indicator.dart';
import '../../widgets/sidebar_nav.dart';
import '../../widgets/skeleton_loaders.dart';
import '../activity/live_activity_view.dart';
import '../demo/demo_video_dialog.dart';
import '../incidents/incident_detail_drawer.dart';
import '../incidents/incident_dialog.dart';
import '../incidents/incidents_view.dart';
import '../overview/overview_view.dart';
import '../services/service_dialog.dart';
import '../services/services_view.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    required this.controller,
    super.key,
  });

  final PulseController controller;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  NavSection _section = NavSection.overview;

  PulseController get _ctrl => widget.controller;

  String get _sectionTitle => switch (_section) {
        NavSection.overview => 'Overview',
        NavSection.services => 'Services',
        NavSection.incidents => 'Incidents',
        NavSection.activity => 'Live Stream',
      };

  Future<void> _seedDemo() async {
    try {
      await _ctrl.seedDemoData();
      _showSnack('seeded demo services, incidents, and timeline updates');
    } catch (err) {
      _showSnack('error: seed failed — $err', isError: true);
    }
  }

  Future<void> _simulateOutage() async {
    if (_ctrl.services.isEmpty) {
      _showSnack('error: seed demo data or add a service first', isError: true);
      return;
    }
    try {
      final created = await _ctrl.simulateOutage();
      _showSnack(
        'simulated [${created.severity.name.toUpperCase()}] ${created.title}',
      );
    } catch (err) {
      _showSnack('error: simulate failed — $err', isError: true);
    }
  }

  Future<void> _quickResolve(Incident incident) async {
    final id = incident.id;
    if (id == null) return;
    try {
      await _ctrl.quickResolve(id);
      _showSnack('resolved "${incident.title}"');
    } catch (err) {
      _showSnack('error: resolve failed — $err', isError: true);
    }
  }

  Future<void> _openServiceDialog({Service? existing}) async {
    final result = await ServiceDialog.show(context, existing: existing);
    if (result == null) return;
    try {
      await _ctrl.saveService(result);
      _showSnack(existing == null ? 'service created' : 'service updated');
    } catch (err) {
      _showSnack('error: save service failed — $err', isError: true);
    }
  }

  Future<void> _confirmDeleteService(Service service) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Service?'),
        content: Text(
          'Deleting "${service.name}" cascades to all linked incidents and status updates.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const OneLineText('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppPalette.red,
              foregroundColor: AppPalette.canvas,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const OneLineText('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || service.id == null) return;
    try {
      await _ctrl.deleteService(service.id!);
      _showSnack('deleted ${service.slug}');
    } catch (err) {
      _showSnack('error: delete service failed — $err', isError: true);
    }
  }

  Future<void> _openIncidentDialog({
    Incident? existing,
    int? initialServiceId,
  }) async {
    if (_ctrl.services.isEmpty) {
      _showSnack('error: add at least one service first', isError: true);
      return;
    }
    final result = await IncidentDialog.show(
      context,
      services: _ctrl.services,
      existing: existing,
      initialServiceId: initialServiceId,
    );
    if (result == null) return;
    try {
      await _ctrl.saveIncident(result);
      _showSnack(existing == null ? 'incident reported' : 'incident updated');
    } catch (err) {
      _showSnack('error: save incident failed — $err', isError: true);
    }
  }

  Future<void> _confirmDeleteIncident(Incident incident) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Incident?'),
        content: Text(
          'Deleting "${incident.title}" removes its timeline updates and recomputes service health.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const OneLineText('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppPalette.red,
              foregroundColor: AppPalette.canvas,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const OneLineText('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || incident.id == null) return;
    try {
      await _ctrl.deleteIncident(incident.id!);
      _showSnack('incident deleted');
    } catch (err) {
      _showSnack('error: delete incident failed — $err', isError: true);
    }
  }

  void _openDetail(Incident incident) {
    IncidentDetailDrawer.show(
      context,
      controller: _ctrl,
      incident: incident,
    );
  }

  void _selectServiceFilter(Service service) {
    _ctrl.setFilters(serviceId: service.id);
    setState(() => _section = NavSection.incidents);
  }

  void _showSnack(String message, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isError ? '[ERR] $message' : '> $message',
          style: AppTheme.mono(
            fontSize: 11.5,
            color: isError ? AppPalette.red : AppPalette.textPrimary,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _ctrl,
      builder: (context, _) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop =
                constraints.maxWidth >= AppLayout.desktopBreakpoint;
            final gutter = AppLayout.gutterFor(isDesktop);
            final sidebar = SidebarNav(
              selected: _section,
              activeIncidents: _ctrl.activeIncidentCount,
              eventCount: _ctrl.events.length,
              onSelect: (next) {
                setState(() => _section = next);
                if (!isDesktop && Navigator.of(context).canPop()) {
                  Navigator.of(context).pop();
                }
              },
              onOpenDemoVideo: () {
                if (!isDesktop && Navigator.of(context).canPop()) {
                  Navigator.of(context).pop();
                }
                DemoVideoDialog.show(context);
              },
            );

            return Scaffold(
              drawer: isDesktop
                  ? null
                  : Drawer(
                      backgroundColor: AppPalette.sidebar,
                      shape: const RoundedRectangleBorder(),
                      child: sidebar,
                    ),
              body: Row(
                children: [
                  if (isDesktop) sidebar,
                  Expanded(
                    child: Column(
                      children: [
                        _TopBar(
                          title: _sectionTitle,
                          gutter: gutter,
                          showMenuButton: !isDesktop,
                          compactActions: constraints.maxWidth < 1040,
                          controller: _ctrl,
                          onSeedDemo: _seedDemo,
                          onSimulateOutage: _simulateOutage,
                          onNewIncident: _openIncidentDialog,
                          onNewService: _openServiceDialog,
                        ),
                        const Divider(height: 1),
                        _GuestDemoBanner(gutter: gutter),
                        const Divider(height: 1),
                        if (_ctrl.error != null)
                          _ErrorBanner(
                            gutter: gutter,
                            message: _ctrl.error!,
                            onRetry: () => _ctrl.refreshAll(),
                          ),
                        Expanded(
                          child: SingleChildScrollView(
                            padding: EdgeInsets.all(gutter),
                            child: Center(
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(
                                  maxWidth: AppLayout.maxContentWidth,
                                ),
                                child: _ctrl.loading
                                    ? const DashboardSkeleton()
                                    : AnimatedSwitcher(
                                        duration: AppTheme.fastDuration,
                                        switchInCurve: AppTheme.fastCurve,
                                        switchOutCurve: AppTheme.fastCurve,
                                        child: KeyedSubtree(
                                          key: ValueKey(_section),
                                          child: _buildBody(),
                                        ),
                                      ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildBody() {
    return switch (_section) {
      NavSection.overview => OverviewView(
          controller: _ctrl,
          onSeedDemo: _seedDemo,
          onQuickResolve: _quickResolve,
          onOpenIncident: _openDetail,
          onViewAllIncidents: () =>
              setState(() => _section = NavSection.incidents),
          onViewAllServices: () =>
              setState(() => _section = NavSection.services),
          onViewAllActivity: () =>
              setState(() => _section = NavSection.activity),
          onFilterService: _selectServiceFilter,
        ),
      NavSection.services => ServicesView(
          controller: _ctrl,
          onCreate: () => _openServiceDialog(),
          onEdit: (s) => _openServiceDialog(existing: s),
          onDelete: _confirmDeleteService,
          onInspectIncidents: _selectServiceFilter,
        ),
      NavSection.incidents => IncidentsView(
          controller: _ctrl,
          onCreate: () => _openIncidentDialog(
            initialServiceId: _ctrl.filterServiceId,
          ),
          onQuickResolve: _quickResolve,
          onOpenDetail: _openDetail,
          onEdit: (i) => _openIncidentDialog(existing: i),
          onDelete: _confirmDeleteIncident,
        ),
      NavSection.activity => LiveActivityView(controller: _ctrl),
    };
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.title,
    required this.gutter,
    required this.showMenuButton,
    required this.compactActions,
    required this.controller,
    required this.onSeedDemo,
    required this.onSimulateOutage,
    required this.onNewIncident,
    required this.onNewService,
  });

  final String title;
  final double gutter;
  final bool showMenuButton;
  final bool compactActions;
  final PulseController controller;
  final VoidCallback onSeedDemo;
  final VoidCallback onSimulateOutage;
  final VoidCallback onNewIncident;
  final VoidCallback onNewService;

  @override
  Widget build(BuildContext context) {
    final simulateButton = _SimulateOutageButton(
      compact: compactActions,
      simulating: controller.simulating,
      enabled: controller.services.isNotEmpty,
      onPressed: onSimulateOutage,
    );

    return Container(
      height: AppLayout.topBarHeight,
      color: AppPalette.sidebar,
      padding: EdgeInsets.symmetric(horizontal: gutter),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppLayout.maxContentWidth,
          ),
          child: Row(
            children: [
              if (showMenuButton) ...[
                Builder(
                  builder: (ctx) => IconButton(
                    tooltip: 'Open navigation menu',
                    onPressed: () => Scaffold.of(ctx).openDrawer(),
                    icon: const Icon(Icons.menu, size: 18),
                    visualDensity: VisualDensity.compact,
                  ),
                ),
                const SizedBox(width: 6),
              ],
              Flexible(
                child: Text(
                  title,
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.2,
                    color: AppPalette.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              LiveStreamIndicator(
                state: controller.connectionState,
                onTap: controller.reconnectStreamNow,
              ),
              const Spacer(),
              IconButton(
                tooltip: 'Refresh from Serverpod',
                onPressed:
                    controller.busy ? null : () => controller.refreshAll(),
                icon: const Icon(Icons.refresh, size: 17),
                visualDensity: VisualDensity.compact,
              ),
              if (controller.services.isNotEmpty) ...[
                const SizedBox(width: 6),
                simulateButton,
              ],
              if (!compactActions && controller.services.isEmpty) ...[
                const SizedBox(width: 8),
                OutlinedButton(
                  onPressed: controller.busy ? null : onSeedDemo,
                  child: const OneLineText('Seed Demo'),
                ),
              ],
              if (!compactActions) ...[
                const SizedBox(width: 8),
                OutlinedButton.icon(
                  onPressed: controller.busy ? null : onNewService,
                  icon: const Icon(Icons.add, size: 14),
                  label: const OneLineText('Service'),
                ),
                const SizedBox(width: 8),
                FilledButton.icon(
                  onPressed: controller.busy || controller.services.isEmpty
                      ? null
                      : onNewIncident,
                  icon: const Icon(Icons.add, size: 14),
                  label: const OneLineText('Report Incident'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Subtle fixed-height top banner explaining the login-free Guest Demo quota.
class _GuestDemoBanner extends StatelessWidget {
  const _GuestDemoBanner({required this.gutter});

  final double gutter;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 28,
      width: double.infinity,
      color: AppPalette.terminal,
      padding: EdgeInsets.symmetric(horizontal: gutter),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppLayout.maxContentWidth,
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final text = constraints.maxWidth >= 520
                  ? 'Guest Demo Mode — 60 actions/min per session · Live WebSocket sync active'
                  : 'Guest Demo · 60/min/session · Live WS';
              return Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  text,
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.mono(
                    fontSize: 10.5,
                    color: AppPalette.textMuted,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({
    required this.gutter,
    required this.message,
    required this.onRetry,
  });

  final double gutter;
  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: gutter, vertical: 8),
      decoration: const BoxDecoration(
        color: AppPalette.terminal,
        border: Border(bottom: BorderSide(color: AppPalette.red)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppLayout.maxContentWidth,
          ),
          child: Row(
            children: [
              Text(
                '[ERROR]',
                style: AppTheme.mono(
                  fontSize: 11,
                  color: AppPalette.red,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  message,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.mono(
                    fontSize: 11,
                    color: AppPalette.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              TextButton(
                onPressed: onRetry,
                child: OneLineText(
                  'RETRY',
                  style: AppTheme.mono(
                    fontSize: 10.5,
                    color: AppPalette.cyan,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Prominent single-line Live Demo CTA featuring an amber semantic border
/// and flat pulsing status dot matching the obsidian command-center theme.
class _SimulateOutageButton extends StatefulWidget {
  const _SimulateOutageButton({
    required this.compact,
    required this.simulating,
    required this.enabled,
    required this.onPressed,
  });

  final bool compact;
  final bool simulating;
  final bool enabled;
  final VoidCallback onPressed;

  @override
  State<_SimulateOutageButton> createState() => _SimulateOutageButtonState();
}

class _SimulateOutageButtonState extends State<_SimulateOutageButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = widget.compact ? 116.0 : 158.0;
    final active = widget.enabled && !widget.simulating;

    return SizedBox(
      width: width,
      height: 34,
      child: OutlinedButton(
        style: ButtonStyle(
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 10),
          ),
          minimumSize: WidgetStatePropertyAll(Size(width, 34)),
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (!widget.enabled) return AppPalette.surface;
            if (states.contains(WidgetState.hovered)) {
              return AppPalette.amber.withValues(alpha: 0.16);
            }
            return AppPalette.amber.withValues(alpha: 0.08);
          }),
          side: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.focused)) {
              return const BorderSide(color: AppPalette.cyan, width: 1.5);
            }
            if (!widget.enabled) {
              return const BorderSide(color: AppPalette.border);
            }
            return BorderSide(
              color: states.contains(WidgetState.hovered)
                  ? AppPalette.amber
                  : AppPalette.amber.withValues(alpha: 0.72),
            );
          }),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppTheme.radiusSharp),
            ),
          ),
        ),
        onPressed: active ? widget.onPressed : null,
        child: widget.simulating
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(
                    width: 12,
                    height: 12,
                    child: CircularProgressIndicator(
                      strokeWidth: 1.7,
                      color: AppPalette.amber,
                    ),
                  ),
                  const SizedBox(width: 7),
                  OneLineText(
                    widget.compact ? 'Firing...' : 'Simulating...',
                    style: AppTheme.mono(
                      fontSize: 11,
                      color: AppPalette.amber,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimatedBuilder(
                    animation: _pulse,
                    builder: (_, child) {
                      final opacity =
                          widget.enabled ? 0.45 + (_pulse.value * 0.55) : 0.3;
                      return Opacity(opacity: opacity, child: child);
                    },
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: AppPalette.amber,
                        shape: BoxShape.circle,
                        boxShadow: widget.enabled
                            ? [
                                BoxShadow(
                                  color:
                                      AppPalette.amber.withValues(alpha: 0.3),
                                  blurRadius: 5,
                                ),
                              ]
                            : null,
                      ),
                    ),
                  ),
                  const SizedBox(width: 7),
                  OneLineText(
                    widget.compact ? 'Simulate' : 'Simulate Outage',
                    style: AppTheme.mono(
                      fontSize: 11,
                      color: widget.enabled
                          ? AppPalette.textPrimary
                          : AppPalette.textMuted,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
