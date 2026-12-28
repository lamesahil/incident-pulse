import 'package:flutter/material.dart';
import 'package:incident_pulse_client/incident_pulse_client.dart';

import '../../core/theme/app_theme.dart';
import '../../state/pulse_controller.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/metric_card.dart';
import '../../widgets/terminal_log_viewer.dart';
import '../../widgets/uptime_bar_matrix.dart';
import '../incidents/incidents_view.dart';

class OverviewView extends StatelessWidget {
  const OverviewView({
    required this.controller,
    required this.onSeedDemo,
    required this.onQuickResolve,
    required this.onOpenIncident,
    required this.onViewAllIncidents,
    required this.onViewAllServices,
    required this.onViewAllActivity,
    required this.onFilterService,
    super.key,
  });

  final PulseController controller;
  final VoidCallback onSeedDemo;
  final ValueChanged<Incident> onQuickResolve;
  final ValueChanged<Incident> onOpenIncident;
  final VoidCallback onViewAllIncidents;
  final VoidCallback onViewAllServices;
  final VoidCallback onViewAllActivity;
  final ValueChanged<Service> onFilterService;

  @override
  Widget build(BuildContext context) {
    if (controller.services.isEmpty && controller.incidents.isEmpty) {
      return EmptyStateCard(
        icon: Icons.terminal_outlined,
        title: 'No monitored services configured',
        message:
            'Your Serverpod Postgres database is empty. Seed sample services, incidents, and timeline updates to stream live events immediately.',
        actionLabel: 'Seed Demo Data',
        onAction: onSeedDemo,
      );
    }

    final recentIncidents = controller.incidents.take(8).toList();
    final recentEvents = controller.events.take(12).toList();
    final operational = controller.operationalServiceCount;
    final totalServices = controller.services.length;
    final activeIncidents = controller.activeIncidentCount;
    final sev1 = controller.sev1OutageCount;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MetricStrip(
          items: [
            MetricStripItem(
              label: 'OPERATIONAL',
              value: '$operational/$totalServices',
              meta: operational == totalServices ? 'all nominal' : 'degraded',
              valueColor: operational == totalServices
                  ? AppPalette.emerald
                  : AppPalette.amber,
            ),
            MetricStripItem(
              label: 'ACTIVE INCIDENTS',
              value: '$activeIncidents',
              meta: '${controller.incidents.length} total',
              valueColor:
                  activeIncidents > 0 ? AppPalette.amber : AppPalette.emerald,
            ),
            MetricStripItem(
              label: 'SEV-1 OUTAGES',
              value: '$sev1',
              meta: sev1 == 0 ? 'clear' : 'critical',
              valueColor: sev1 > 0 ? AppPalette.red : AppPalette.emerald,
            ),
            MetricStripItem(
              label: 'AVG UPTIME (30D)',
              value: '${controller.averageUptime.toStringAsFixed(2)}%',
              meta: 'rolling SLA',
              valueColor: controller.averageUptime >= 99.9
                  ? AppPalette.emerald
                  : controller.averageUptime >= 99.0
                      ? AppPalette.amber
                      : AppPalette.red,
            ),
          ],
        ),
        const SizedBox(height: AppLayout.sectionGap),
        UptimeBarMatrix(
          services: controller.services,
          incidents: controller.incidents,
          onTapService: onFilterService,
          trailing: TextButton(
            onPressed: onViewAllServices,
            child: OneLineText(
              'MANAGE →',
              style: AppTheme.mono(
                fontSize: 10.5,
                color: AppPalette.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
        const SizedBox(height: AppLayout.sectionGap),
        LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 900;

            final incidentsPanel = IncidentTablePanel(
              title: 'RECENT INCIDENTS',
              subtitle: '${recentIncidents.length} SHOWN',
              incidents: recentIncidents,
              serviceNameResolver: (incident) =>
                  incident.service?.name ??
                  controller.serviceNameById(incident.serviceId),
              onTapIncident: onOpenIncident,
              onQuickResolve: onQuickResolve,
              isResolving: controller.isResolving,
              trailing: TextButton(
                onPressed: onViewAllIncidents,
                child: OneLineText(
                  'VIEW ALL →',
                  style: AppTheme.mono(
                    fontSize: 10.5,
                    color: AppPalette.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            );

            final terminalPanel = TerminalLogViewer(
              events: recentEvents,
              connectionState: controller.connectionState,
              minLinesHeight: 252,
              trailing: TextButton(
                onPressed: onViewAllActivity,
                child: OneLineText(
                  'FULL LOG →',
                  style: AppTheme.mono(
                    fontSize: 10.5,
                    color: AppPalette.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            );

            if (!isWide) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  incidentsPanel,
                  const SizedBox(height: AppLayout.sectionGap),
                  terminalPanel,
                ],
              );
            }

            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: incidentsPanel),
                const SizedBox(width: AppLayout.sectionGap),
                Expanded(flex: 2, child: terminalPanel),
              ],
            );
          },
        ),
      ],
    );
  }
}
