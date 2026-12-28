import 'package:flutter/material.dart';
import 'package:incident_pulse_client/incident_pulse_client.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/time_format.dart';
import '../../state/pulse_controller.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/focus_ring.dart';
import '../../widgets/status_badge.dart';

class IncidentsView extends StatelessWidget {
  const IncidentsView({
    required this.controller,
    required this.onCreate,
    required this.onQuickResolve,
    required this.onOpenDetail,
    required this.onEdit,
    required this.onDelete,
    super.key,
  });

  final PulseController controller;
  final VoidCallback onCreate;
  final ValueChanged<Incident> onQuickResolve;
  final ValueChanged<Incident> onOpenDetail;
  final ValueChanged<Incident> onEdit;
  final ValueChanged<Incident> onDelete;

  @override
  Widget build(BuildContext context) {
    final incidents = controller.filteredIncidents;
    final hasServices = controller.services.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _FilterBar(
          controller: controller,
          onCreate: hasServices ? onCreate : null,
        ),
        const SizedBox(height: AppLayout.sectionGap),
        if (!hasServices)
          const EmptyStateCard(
            icon: Icons.dns_outlined,
            title: 'Create a service first',
            message:
                'Incidents belong to a Service via a foreign-key relation. Add a service or seed demo data to begin.',
          )
        else if (incidents.isEmpty)
          EmptyStateCard(
            icon: Icons.check_circle_outline,
            title: 'No matching incidents',
            message:
                'No incidents match the active filters. Clear filters or report a new incident.',
            actionLabel: 'Report Incident',
            onAction: onCreate,
          )
        else
          IncidentTablePanel(
            title: 'INCIDENTS',
            subtitle: '${incidents.length} RECORDS',
            incidents: incidents,
            serviceNameResolver: (incident) =>
                incident.service?.name ??
                controller.serviceNameById(incident.serviceId),
            onTapIncident: onOpenDetail,
            onQuickResolve: onQuickResolve,
            isResolving: controller.isResolving,
            onEditIncident: onEdit,
            onDeleteIncident: onDelete,
          ),
      ],
    );
  }
}

/// Tight, scannable incident table aligned strictly to [AppLayout.panelPadX].
class IncidentTablePanel extends StatelessWidget {
  const IncidentTablePanel({
    required this.title,
    required this.incidents,
    required this.serviceNameResolver,
    required this.onTapIncident,
    this.subtitle,
    this.trailing,
    this.onQuickResolve,
    this.isResolving,
    this.onEditIncident,
    this.onDeleteIncident,
    super.key,
  });

  final String title;
  final String? subtitle;
  final List<Incident> incidents;
  final String Function(Incident) serviceNameResolver;
  final ValueChanged<Incident> onTapIncident;
  final ValueChanged<Incident>? onQuickResolve;
  final bool Function(int incidentId)? isResolving;
  final ValueChanged<Incident>? onEditIncident;
  final ValueChanged<Incident>? onDeleteIncident;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final showEditDelete = onEditIncident != null || onDeleteIncident != null;
    final showResolve = onQuickResolve != null;
    final actionsWidth =
        (showResolve ? 78.0 : 0.0) + (showEditDelete ? 64.0 : 0.0);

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
                  title,
                  style: AppTheme.labelCaps(color: AppPalette.textSecondary),
                ),
                if (subtitle != null) ...[
                  const SizedBox(width: 10),
                  Flexible(
                    child: Text(
                      subtitle!,
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.mono(
                        fontSize: 10.5,
                        color: AppPalette.textMuted,
                      ),
                    ),
                  ),
                ],
                const Spacer(),
                if (trailing != null) trailing!,
              ],
            ),
          ),
          const Divider(height: 1),
          LayoutBuilder(
            builder: (context, constraints) {
              final isTable = constraints.maxWidth >= 560;
              final showRegion = constraints.maxWidth >= 720;

              return ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 160),
                child: Column(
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
                            SizedBox(
                              width: 58,
                              child: Text('SEV', style: AppTheme.labelCaps()),
                            ),
                            Expanded(
                              flex: 4,
                              child: Text('INCIDENT', style: AppTheme.labelCaps()),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              flex: 2,
                              child: Text('SERVICE', style: AppTheme.labelCaps()),
                            ),
                            if (showRegion) ...[
                              const SizedBox(width: 12),
                              SizedBox(
                                width: 88,
                                child: Text('REGION', style: AppTheme.labelCaps()),
                              ),
                            ],
                            const SizedBox(width: 12),
                            SizedBox(
                              width: 58,
                              child: Text(
                                'AGE',
                                textAlign: TextAlign.right,
                                style: AppTheme.labelCaps(),
                              ),
                            ),
                            const SizedBox(width: 12),
                            SizedBox(
                              width: 118,
                              child: Text(
                                'STATE',
                                textAlign: TextAlign.right,
                                style: AppTheme.labelCaps(),
                              ),
                            ),
                            if (actionsWidth > 0) SizedBox(width: actionsWidth),
                          ],
                        ),
                      ),
                    if (isTable) const Divider(height: 1),
                    if (incidents.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(AppLayout.panelPadX),
                        child: Text(
                          '> no incidents recorded',
                          style: AppTheme.mono(
                            fontSize: 11.5,
                            color: AppPalette.textMuted,
                          ),
                        ),
                      )
                    else
                      for (var i = 0; i < incidents.length; i++) ...[
                        _IncidentRow(
                          incident: incidents[i],
                          serviceName: serviceNameResolver(incidents[i]),
                          isTable: isTable,
                          showRegion: showRegion,
                          actionsWidth: actionsWidth,
                          resolving: incidents[i].id != null &&
                              (isResolving?.call(incidents[i].id!) ?? false),
                          onTap: () => onTapIncident(incidents[i]),
                          onQuickResolve: onQuickResolve == null
                              ? null
                              : () => onQuickResolve!(incidents[i]),
                          onEdit: onEditIncident == null
                              ? null
                              : () => onEditIncident!(incidents[i]),
                          onDelete: onDeleteIncident == null
                              ? null
                              : () => onDeleteIncident!(incidents[i]),
                        ),
                        if (i < incidents.length - 1) const Divider(height: 1),
                      ],
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _IncidentRow extends StatelessWidget {
  const _IncidentRow({
    required this.incident,
    required this.serviceName,
    required this.isTable,
    required this.showRegion,
    required this.actionsWidth,
    required this.resolving,
    required this.onTap,
    this.onQuickResolve,
    this.onEdit,
    this.onDelete,
  });

  final Incident incident;
  final String serviceName;
  final bool isTable;
  final bool showRegion;
  final double actionsWidth;
  final bool resolving;
  final VoidCallback onTap;
  final VoidCallback? onQuickResolve;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  Widget _resolveButton() {
    return SizedBox(
      width: 70,
      height: 26,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          minimumSize: const Size(70, 26),
          backgroundColor: AppPalette.canvas,
          foregroundColor: AppPalette.emerald,
          side: BorderSide(
            color: AppPalette.emerald.withValues(alpha: 0.45),
          ),
        ),
        onPressed: resolving ? null : onQuickResolve,
        child: resolving
            ? const SizedBox(
                width: 11,
                height: 11,
                child: CircularProgressIndicator(
                  strokeWidth: 1.6,
                  color: AppPalette.emerald,
                ),
              )
            : OneLineText(
                'Resolve',
                style: AppTheme.mono(
                  fontSize: 10.5,
                  color: AppPalette.emerald,
                  fontWeight: FontWeight.w600,
                ),
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final updateCount = incident.updates?.length ?? 0;
    final canResolve = onQuickResolve != null &&
        incident.id != null &&
        incident.state != IncidentState.resolved;

    if (!isTable) {
      return FocusRingInkWell(
        onTap: onTap,
        borderRadius: BorderRadius.zero,
        semanticLabel:
            '${severityTextLabel(incident.severity)} ${incident.title}, ${incidentStateLabel(incident.state)}',
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppLayout.panelPadX,
            vertical: 11,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SeverityBadge(severity: incident.severity),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      incident.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 10,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    serviceName,
                    style: AppTheme.mono(
                      fontSize: 10.5,
                      color: AppPalette.cyan,
                    ),
                  ),
                  Text(
                    TimeFormat.relative(incident.startedAt),
                    style: AppTheme.mono(
                      fontSize: 10.5,
                      color: AppPalette.textMuted,
                    ),
                  ),
                  IncidentStateBadge(state: incident.state),
                  if (canResolve) _resolveButton(),
                  if (onEdit != null)
                    IconButton(
                      tooltip: 'Edit incident',
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 28,
                        minHeight: 28,
                      ),
                      onPressed: onEdit,
                      icon: const Icon(Icons.edit_outlined, size: 15),
                    ),
                  if (onDelete != null)
                    IconButton(
                      tooltip: 'Delete incident',
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 28,
                        minHeight: 28,
                      ),
                      onPressed: onDelete,
                      icon: const Icon(
                        Icons.delete_outline,
                        size: 15,
                        color: AppPalette.red,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      );
    }

    return FocusRingInkWell(
      onTap: onTap,
      borderRadius: BorderRadius.zero,
      semanticLabel:
          '${severityTextLabel(incident.severity)} ${incident.title}, ${incidentStateLabel(incident.state)}',
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppLayout.panelPadX,
          vertical: 10,
        ),
        child: Row(
          children: [
            SizedBox(
              width: 58,
              child: SeverityBadge(severity: incident.severity),
            ),
            Expanded(
              flex: 4,
              child: Row(
                children: [
                  Flexible(
                    child: Text(
                      incident.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                        color: AppPalette.textPrimary,
                      ),
                    ),
                  ),
                  if (updateCount > 0) ...[
                    const SizedBox(width: 6),
                    Text(
                      '($updateCount)',
                      style: AppTheme.mono(
                        fontSize: 10.5,
                        color: AppPalette.textMuted,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: Text(
                serviceName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.mono(
                  fontSize: 11,
                  color: AppPalette.textSecondary,
                ),
              ),
            ),
            if (showRegion) ...[
              const SizedBox(width: 12),
              SizedBox(
                width: 88,
                child: Text(
                  incident.affectedRegion ?? '—',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.mono(
                    fontSize: 10.5,
                    color: AppPalette.textMuted,
                  ),
                ),
              ),
            ],
            const SizedBox(width: 12),
            SizedBox(
              width: 58,
              child: Text(
                TimeFormat.relative(incident.startedAt),
                textAlign: TextAlign.right,
                maxLines: 1,
                softWrap: false,
                style: AppTheme.mono(
                  fontSize: 10.5,
                  color: AppPalette.textMuted,
                ),
              ),
            ),
            const SizedBox(width: 12),
            SizedBox(
              width: 118,
              child: Align(
                alignment: Alignment.centerRight,
                child: IncidentStateBadge(state: incident.state),
              ),
            ),
            if (actionsWidth > 0)
              SizedBox(
                width: actionsWidth,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (canResolve) _resolveButton(),
                    if (canResolve && (onEdit != null || onDelete != null))
                      const SizedBox(width: 6),
                    if (onEdit != null)
                      IconButton(
                        tooltip: 'Edit incident',
                        visualDensity: VisualDensity.compact,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 28,
                          minHeight: 28,
                        ),
                        onPressed: onEdit,
                        icon: const Icon(Icons.edit_outlined, size: 15),
                      ),
                    if (onDelete != null)
                      IconButton(
                        tooltip: 'Delete incident',
                        visualDensity: VisualDensity.compact,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 28,
                          minHeight: 28,
                        ),
                        onPressed: onDelete,
                        icon: const Icon(
                          Icons.delete_outline,
                          size: 15,
                          color: AppPalette.red,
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

class _FilterBar extends StatelessWidget {
  const _FilterBar({
    required this.controller,
    this.onCreate,
  });

  final PulseController controller;
  final VoidCallback? onCreate;

  @override
  Widget build(BuildContext context) {
    final hasActiveFilters = controller.filterServiceId != null ||
        controller.filterState != null ||
        controller.filterSeverity != null ||
        controller.searchQuery.isNotEmpty;

    return Container(
      padding: const EdgeInsets.all(AppLayout.panelPadX),
      decoration: BoxDecoration(
        color: AppPalette.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusPanel),
        border: Border.all(color: AppPalette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: 10,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 280),
                child: TextField(
                  onChanged: controller.setSearchQuery,
                  style: const TextStyle(fontSize: 12.5),
                  decoration: const InputDecoration(
                    hintText: 'Filter title, owner, region...',
                    prefixIcon: Icon(Icons.search, size: 16),
                    isDense: true,
                  ),
                ),
              ),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 200),
                child: DropdownButtonFormField<int?>(
                  value: controller.filterServiceId,
                  dropdownColor: AppPalette.surfaceElevated,
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: AppPalette.textPrimary,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Service',
                    isDense: true,
                  ),
                  items: [
                    const DropdownMenuItem<int?>(
                      value: null,
                      child: OneLineText('All services'),
                    ),
                    ...controller.services.map(
                      (s) => DropdownMenuItem<int?>(
                        value: s.id,
                        child: OneLineText(s.name),
                      ),
                    ),
                  ],
                  onChanged: (value) {
                    if (value == null) {
                      controller.setFilters(clearService: true);
                    } else {
                      controller.setFilters(serviceId: value);
                    }
                  },
                ),
              ),
              if (hasActiveFilters)
                TextButton(
                  onPressed: controller.clearFilters,
                  child: OneLineText(
                    'CLEAR',
                    style: AppTheme.mono(
                      fontSize: 10.5,
                      color: AppPalette.textSecondary,
                    ),
                  ),
                ),
              if (onCreate != null)
                FilledButton.icon(
                  onPressed: onCreate,
                  icon: const Icon(Icons.add, size: 15),
                  label: const OneLineText('Report Incident'),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              ...IncidentState.values.map(
                (state) => FilterChip(
                  label: OneLineText(incidentStateLabel(state)),
                  selected: controller.filterState == state,
                  onSelected: (selected) => controller.setFilters(
                    state: selected ? state : null,
                    clearState: !selected,
                  ),
                  selectedColor: AppPalette.surfaceElevated,
                  checkmarkColor: incidentStateColor(state),
                  side: BorderSide(
                    color: controller.filterState == state
                        ? incidentStateColor(state)
                        : AppPalette.border,
                  ),
                ),
              ),
              ...IncidentSeverity.values.map(
                (sev) => FilterChip(
                  label: OneLineText('[${sev.name.toUpperCase()}]'),
                  selected: controller.filterSeverity == sev,
                  onSelected: (selected) => controller.setFilters(
                    severity: selected ? sev : null,
                    clearSeverity: !selected,
                  ),
                  selectedColor: AppPalette.surfaceElevated,
                  checkmarkColor: severityColor(sev),
                  side: BorderSide(
                    color: controller.filterSeverity == sev
                        ? severityColor(sev)
                        : AppPalette.border,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
