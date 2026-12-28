import 'package:flutter/material.dart';
import 'package:incident_pulse_client/incident_pulse_client.dart';

import '../core/theme/app_theme.dart';

Color serviceStatusColor(ServiceStatus status) {
  return switch (status) {
    ServiceStatus.operational => AppPalette.emerald,
    ServiceStatus.degraded => AppPalette.amber,
    ServiceStatus.outage => AppPalette.red,
    ServiceStatus.maintenance => AppPalette.cyan,
  };
}

String serviceStatusLabel(ServiceStatus status) {
  return switch (status) {
    ServiceStatus.operational => 'OPERATIONAL',
    ServiceStatus.degraded => 'DEGRADED',
    ServiceStatus.outage => 'OUTAGE',
    ServiceStatus.maintenance => 'MAINTENANCE',
  };
}

String serviceStatusShortLabel(ServiceStatus status) {
  return switch (status) {
    ServiceStatus.operational => 'OK',
    ServiceStatus.degraded => 'DEGRADED',
    ServiceStatus.outage => 'OUTAGE',
    ServiceStatus.maintenance => 'MAINT',
  };
}

Color severityColor(IncidentSeverity severity) {
  return switch (severity) {
    IncidentSeverity.sev1 => AppPalette.red,
    IncidentSeverity.sev2 => AppPalette.amber,
    IncidentSeverity.sev3 => AppPalette.cyan,
    IncidentSeverity.sev4 => AppPalette.textMuted,
  };
}

String severityTextLabel(IncidentSeverity severity) {
  return switch (severity) {
    IncidentSeverity.sev1 => 'SEV-1 CRITICAL',
    IncidentSeverity.sev2 => 'SEV-2 MAJOR',
    IncidentSeverity.sev3 => 'SEV-3 MINOR',
    IncidentSeverity.sev4 => 'SEV-4 LOW',
  };
}

Color incidentStateColor(IncidentState state) {
  return switch (state) {
    IncidentState.investigating => AppPalette.amber,
    IncidentState.identified => AppPalette.cyan,
    IncidentState.monitoring => AppPalette.cyan,
    IncidentState.resolved => AppPalette.emerald,
  };
}

String incidentStateLabel(IncidentState state) {
  return switch (state) {
    IncidentState.investigating => 'INVESTIGATING',
    IncidentState.identified => 'IDENTIFIED',
    IncidentState.monitoring => 'MONITORING',
    IncidentState.resolved => 'RESOLVED',
  };
}

/// Flat status dot paired with explicit text labels (never color-only).
class StatusDot extends StatelessWidget {
  const StatusDot({
    required this.color,
    this.size = 7,
    super.key,
  });

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

/// Service status indicator pairing semantic color dot with explicit label.
class ServiceStatusBadge extends StatelessWidget {
  const ServiceStatusBadge({
    required this.status,
    this.compact = false,
    super.key,
  });

  final ServiceStatus status;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final color = serviceStatusColor(status);
    final label =
        compact ? serviceStatusShortLabel(status) : serviceStatusLabel(status);
    return Semantics(
      label: 'Service status: ${serviceStatusLabel(status)}',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          StatusDot(color: color),
          const SizedBox(width: 7),
          Text(
            label,
            maxLines: 1,
            softWrap: false,
            style: AppTheme.mono(
              fontSize: 10.5,
              color: color,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.4,
            ),
          ),
        ],
      ),
    );
  }
}

/// Pill-less bracketed monospace severity tag: `[SEV1]`, `[SEV2]`, `[SEV3]`, `[SEV4]`.
class SeverityBadge extends StatelessWidget {
  const SeverityBadge({required this.severity, super.key});

  final IncidentSeverity severity;

  @override
  Widget build(BuildContext context) {
    final color = severityColor(severity);
    return Semantics(
      label: severityTextLabel(severity),
      child: Text(
        '[${severity.name.toUpperCase()}]',
        maxLines: 1,
        softWrap: false,
        style: AppTheme.mono(
          fontSize: 11,
          color: color,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}

/// Minimal hairline state tag for incidents pairing a square marker with text.
class IncidentStateBadge extends StatelessWidget {
  const IncidentStateBadge({required this.state, super.key});

  final IncidentState state;

  @override
  Widget build(BuildContext context) {
    final color = incidentStateColor(state);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: AppPalette.canvas,
        borderRadius: BorderRadius.circular(AppTheme.radiusSharp),
        border: Border.all(color: AppPalette.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 5, height: 5, color: color),
          const SizedBox(width: 6),
          Text(
            incidentStateLabel(state),
            maxLines: 1,
            softWrap: false,
            style: AppTheme.mono(
              fontSize: 10.5,
              color: color,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.35,
            ),
          ),
        ],
      ),
    );
  }
}
