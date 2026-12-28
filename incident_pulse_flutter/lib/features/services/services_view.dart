import 'package:flutter/material.dart';
import 'package:incident_pulse_client/incident_pulse_client.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/time_format.dart';
import '../../state/pulse_controller.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/focus_ring.dart';
import '../../widgets/status_badge.dart';
import '../../widgets/uptime_bar_matrix.dart';

class ServicesView extends StatelessWidget {
  const ServicesView({
    required this.controller,
    required this.onCreate,
    required this.onEdit,
    required this.onDelete,
    required this.onInspectIncidents,
    super.key,
  });

  final PulseController controller;
  final VoidCallback onCreate;
  final ValueChanged<Service> onEdit;
  final ValueChanged<Service> onDelete;
  final ValueChanged<Service> onInspectIncidents;

  @override
  Widget build(BuildContext context) {
    final services = controller.services;
    if (services.isEmpty) {
      return EmptyStateCard(
        icon: Icons.dns_outlined,
        title: 'No services monitored yet',
        message:
            'Add your APIs, workers, or databases to track 30-day SLA uptime and link incidents.',
        actionLabel: 'Add Service',
        onAction: onCreate,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Flexible(
              child: Text(
                '${services.length} MONITORED SERVICES',
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.mono(
                  fontSize: 11,
                  color: AppPalette.textSecondary,
                ),
              ),
            ),
            const Spacer(),
            FilledButton.icon(
              onPressed: onCreate,
              icon: const Icon(Icons.add, size: 15),
              label: const OneLineText('Add Service'),
            ),
          ],
        ),
        const SizedBox(height: AppLayout.sectionGap),
        UptimeBarMatrix(
          services: services,
          incidents: controller.incidents,
          onTapService: onInspectIncidents,
        ),
        const SizedBox(height: AppLayout.sectionGap),
        Container(
          decoration: BoxDecoration(
            color: AppPalette.surface,
            borderRadius: BorderRadius.circular(AppTheme.radiusPanel),
            border: Border.all(color: AppPalette.border),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isTable = constraints.maxWidth >= 680;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (isTable)
                    Container(
                      color: AppPalette.sidebar,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppLayout.panelPadX,
                        vertical: 8,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: Text('SERVICE', style: AppTheme.labelCaps()),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            flex: 2,
                            child: Text('CATEGORY', style: AppTheme.labelCaps()),
                          ),
                          const SizedBox(width: 12),
                          SizedBox(
                            width: 120,
                            child: Text('STATUS', style: AppTheme.labelCaps()),
                          ),
                          const SizedBox(width: 12),
                          SizedBox(
                            width: 72,
                            child: Text(
                              'UPTIME',
                              textAlign: TextAlign.right,
                              style: AppTheme.labelCaps(),
                            ),
                          ),
                          const SizedBox(width: 12),
                          SizedBox(
                            width: 56,
                            child: Text(
                              'OPEN',
                              textAlign: TextAlign.right,
                              style: AppTheme.labelCaps(),
                            ),
                          ),
                          const SizedBox(width: 96),
                        ],
                      ),
                    ),
                  if (isTable) const Divider(height: 1),
                  for (var i = 0; i < services.length; i++) ...[
                    _ServiceTableRow(
                      service: services[i],
                      isTable: isTable,
                      openIncidentCount: controller.incidents
                          .where(
                            (inc) =>
                                inc.serviceId == services[i].id &&
                                inc.state != IncidentState.resolved,
                          )
                          .length,
                      onInspectIncidents: () => onInspectIncidents(services[i]),
                      onEdit: () => onEdit(services[i]),
                      onDelete: () => onDelete(services[i]),
                    ),
                    if (i < services.length - 1) const Divider(height: 1),
                  ],
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _ServiceTableRow extends StatelessWidget {
  const _ServiceTableRow({
    required this.service,
    required this.isTable,
    required this.openIncidentCount,
    required this.onInspectIncidents,
    required this.onEdit,
    required this.onDelete,
  });

  final Service service;
  final bool isTable;
  final int openIncidentCount;
  final VoidCallback onInspectIncidents;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final accent = serviceStatusColor(service.status);

    final actionButtons = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        IconButton(
          tooltip: 'View incidents',
          visualDensity: VisualDensity.compact,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
          onPressed: onInspectIncidents,
          icon: const Icon(Icons.list_alt_outlined, size: 15),
        ),
        IconButton(
          tooltip: 'Edit service',
          visualDensity: VisualDensity.compact,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
          onPressed: onEdit,
          icon: const Icon(Icons.edit_outlined, size: 15),
        ),
        IconButton(
          tooltip: 'Delete service',
          visualDensity: VisualDensity.compact,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
          onPressed: onDelete,
          icon: const Icon(
            Icons.delete_outline,
            size: 15,
            color: AppPalette.red,
          ),
        ),
      ],
    );

    if (!isTable) {
      return FocusRingInkWell(
        onTap: onInspectIncidents,
        borderRadius: BorderRadius.zero,
        semanticLabel:
            '${service.name}, ${serviceStatusLabel(service.status)}, $openIncidentCount open incidents',
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppLayout.panelPadX,
            vertical: 12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      service.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ServiceStatusBadge(status: service.status, compact: true),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                service.endpointUrl ?? service.slug,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.mono(
                  fontSize: 10.5,
                  color: AppPalette.textMuted,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 12,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    '${service.uptimePercent.toStringAsFixed(2)}% SLA',
                    style: AppTheme.mono(
                      fontSize: 11,
                      color: accent,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '$openIncidentCount open',
                    style: AppTheme.mono(
                      fontSize: 11,
                      color: openIncidentCount > 0
                          ? AppPalette.red
                          : AppPalette.textMuted,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  actionButtons,
                ],
              ),
            ],
          ),
        ),
      );
    }

    return FocusRingInkWell(
      onTap: onInspectIncidents,
      borderRadius: BorderRadius.zero,
      semanticLabel:
          '${service.name}, ${serviceStatusLabel(service.status)}, $openIncidentCount open incidents',
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppLayout.panelPadX,
          vertical: 11,
        ),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    service.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    service.endpointUrl ?? service.slug,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.mono(
                      fontSize: 10.5,
                      color: AppPalette.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: Text(
                '${service.category} · ${TimeFormat.relative(service.updatedAt)}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.mono(
                  fontSize: 10.5,
                  color: AppPalette.textSecondary,
                ),
              ),
            ),
            const SizedBox(width: 12),
            SizedBox(
              width: 120,
              child: ServiceStatusBadge(status: service.status),
            ),
            const SizedBox(width: 12),
            SizedBox(
              width: 72,
              child: Text(
                '${service.uptimePercent.toStringAsFixed(2)}%',
                textAlign: TextAlign.right,
                maxLines: 1,
                softWrap: false,
                style: AppTheme.mono(
                  fontSize: 11.5,
                  color: accent,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: 12),
            SizedBox(
              width: 56,
              child: Text(
                '$openIncidentCount',
                textAlign: TextAlign.right,
                style: AppTheme.mono(
                  fontSize: 11.5,
                  color: openIncidentCount > 0
                      ? AppPalette.red
                      : AppPalette.textMuted,
                  fontWeight:
                      openIncidentCount > 0 ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ),
            SizedBox(width: 96, child: actionButtons),
          ],
        ),
      ),
    );
  }
}
