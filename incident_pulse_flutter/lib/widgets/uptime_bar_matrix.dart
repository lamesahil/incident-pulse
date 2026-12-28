import 'package:flutter/material.dart';
import 'package:incident_pulse_client/incident_pulse_client.dart';

import '../core/theme/app_theme.dart';
import 'focus_ring.dart';
import 'status_badge.dart';

/// BetterStack / GitHub Status style 30-day uptime bar matrix.
class UptimeBarMatrix extends StatelessWidget {
  const UptimeBarMatrix({
    required this.services,
    required this.incidents,
    required this.onTapService,
    this.trailing,
    super.key,
  });

  final List<Service> services;
  final List<Incident> incidents;
  final ValueChanged<Service> onTapService;
  final Widget? trailing;

  static const int _days = 30;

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
                Flexible(
                  child: Text(
                    '30D SLA MATRIX',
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
                if (trailing != null) trailing!,
              ],
            ),
          ),
          const Divider(height: 1),
          for (var i = 0; i < services.length; i++) ...[
            _ServiceUptimeRow(
              service: services[i],
              serviceIncidents: incidents
                  .where((inc) => inc.serviceId == services[i].id)
                  .toList(),
              days: _days,
              onTap: () => onTapService(services[i]),
            ),
            if (i < services.length - 1) const Divider(height: 1),
          ],
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppLayout.panelPadX,
              vertical: 9,
            ),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 16,
              runSpacing: 6,
              children: [
                Text(
                  '30 DAYS AGO → TODAY',
                  style: AppTheme.mono(
                    fontSize: 10.5,
                    color: AppPalette.textMuted,
                  ),
                ),
                const Wrap(
                  spacing: 14,
                  runSpacing: 4,
                  children: [
                    _LegendItem(color: AppPalette.emerald, label: 'OK'),
                    _LegendItem(color: AppPalette.amber, label: 'DEGRADED'),
                    _LegendItem(color: AppPalette.red, label: 'OUTAGE'),
                    _LegendItem(color: AppPalette.cyan, label: 'MAINT'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 4,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(1),
          ),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: AppTheme.mono(fontSize: 10.5, color: AppPalette.textMuted),
        ),
      ],
    );
  }
}

class _ServiceUptimeRow extends StatelessWidget {
  const _ServiceUptimeRow({
    required this.service,
    required this.serviceIncidents,
    required this.days,
    required this.onTap,
  });

  final Service service;
  final List<Incident> serviceIncidents;
  final int days;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final statusColor = serviceStatusColor(service.status);
    final statusText = serviceStatusLabel(service.status);
    final buckets = _buildBuckets(service, serviceIncidents, days);

    return FocusRingInkWell(
      onTap: onTap,
      borderRadius: BorderRadius.zero,
      semanticLabel:
          '${service.name}, $statusText, ${service.uptimePercent.toStringAsFixed(2)} percent uptime',
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppLayout.panelPadX,
          vertical: 11,
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final compact = constraints.maxWidth < 680;
            final showStatusText = constraints.maxWidth >= 820;

            final ticks = SizedBox(
              height: 22,
              child: Row(
                children: [
                  for (var i = 0; i < buckets.length; i++) ...[
                    Expanded(
                      child: Tooltip(
                        message: buckets[i].tooltip,
                        child: Container(
                          height: 20,
                          decoration: BoxDecoration(
                            color: buckets[i].color,
                            borderRadius: BorderRadius.circular(1.5),
                          ),
                        ),
                      ),
                    ),
                    if (i < buckets.length - 1) const SizedBox(width: 2),
                  ],
                ],
              ),
            );

            final identity = Row(
              children: [
                StatusDot(color: statusColor),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        service.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: AppPalette.textPrimary,
                        ),
                      ),
                      Text(
                        service.slug,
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
              ],
            );

            final uptimeText = SizedBox(
              width: 72,
              child: Text(
                '${service.uptimePercent.toStringAsFixed(2)}%',
                textAlign: TextAlign.right,
                maxLines: 1,
                softWrap: false,
                style: AppTheme.mono(
                  fontSize: 12,
                  color: statusColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            );

            if (compact) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(child: identity),
                      const SizedBox(width: 8),
                      ServiceStatusBadge(status: service.status, compact: true),
                      uptimeText,
                    ],
                  ),
                  const SizedBox(height: 8),
                  ticks,
                ],
              );
            }

            return Row(
              children: [
                SizedBox(width: 196, child: identity),
                if (showStatusText) ...[
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 86,
                    child: ServiceStatusBadge(
                      status: service.status,
                      compact: true,
                    ),
                  ),
                ],
                const SizedBox(width: 16),
                Expanded(child: ticks),
                const SizedBox(width: 16),
                uptimeText,
              ],
            );
          },
        ),
      ),
    );
  }

  List<_DayBucket> _buildBuckets(
    Service service,
    List<Incident> serviceIncidents,
    int totalDays,
  ) {
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);
    final buckets = <_DayBucket>[];

    for (var dayOffset = totalDays - 1; dayOffset >= 0; dayOffset--) {
      final dayStart = todayStart.subtract(Duration(days: dayOffset));
      final dayEnd = dayStart.add(const Duration(days: 1));
      final label = dayOffset == 0 ? 'Today' : '${dayOffset}d ago';

      final dayIncidents = serviceIncidents.where((inc) {
        final start = inc.startedAt.toLocal();
        final end = (inc.resolvedAt ?? now).toLocal();
        return start.isBefore(dayEnd) && end.isAfter(dayStart);
      }).toList();

      Color color = AppPalette.emerald.withValues(alpha: 0.88);
      String detail = 'Operational';

      if (dayOffset == 0 && service.status == ServiceStatus.maintenance) {
        color = AppPalette.cyan;
        detail = 'Maintenance';
      } else if (dayIncidents.isNotEmpty) {
        final hasSev1 =
            dayIncidents.any((i) => i.severity == IncidentSeverity.sev1);
        final hasSev2 =
            dayIncidents.any((i) => i.severity == IncidentSeverity.sev2);
        if (hasSev1) {
          color = AppPalette.red;
          detail =
              'SEV-1 Outage (${dayIncidents.length} incident${dayIncidents.length == 1 ? '' : 's'})';
        } else if (hasSev2) {
          color = AppPalette.amber;
          detail =
              'SEV-2 Degraded (${dayIncidents.length} incident${dayIncidents.length == 1 ? '' : 's'})';
        } else {
          color = AppPalette.amber.withValues(alpha: 0.78);
          detail =
              'Minor (${dayIncidents.length} incident${dayIncidents.length == 1 ? '' : 's'})';
        }
      } else if (dayOffset == 0) {
        if (service.status == ServiceStatus.outage) {
          color = AppPalette.red;
          detail = 'Outage';
        } else if (service.status == ServiceStatus.degraded) {
          color = AppPalette.amber;
          detail = 'Degraded';
        }
      }

      buckets.add(_DayBucket(color: color, tooltip: '$label · $detail'));
    }

    return buckets;
  }
}

class _DayBucket {
  const _DayBucket({required this.color, required this.tooltip});

  final Color color;
  final String tooltip;
}
