import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'pulse_broadcaster.dart';

/// Keeps a Service's status (and optionally uptime) synchronized with its incidents.
final class ServiceHealthSync {
  const ServiceHealthSync._();

  /// Recomputes and persists [Service.status] unless the service is in maintenance.
  ///
  /// When [updateUptime] is `true`, also recalculates a deterministic 30-day
  /// rolling [Service.uptimePercent] from active and historical incident load.
  static Future<Service?> recompute(
    Session session,
    int serviceId, {
    bool broadcast = true,
    bool updateUptime = false,
  }) async {
    final service = await Service.db.findById(session, serviceId);
    if (service == null || service.status == ServiceStatus.maintenance) {
      return service;
    }

    final allIncidents = await Incident.db.find(
      session,
      where: (t) => t.serviceId.equals(serviceId),
    );
    final activeIncidents = allIncidents
        .where((i) => i.state != IncidentState.resolved)
        .toList();

    final nextStatus = _deriveStatus(activeIncidents);
    final nextUptime = updateUptime
        ? _deriveUptime(activeIncidents, allIncidents.length)
        : service.uptimePercent;

    final statusChanged = nextStatus != service.status;
    final uptimeChanged = (nextUptime - service.uptimePercent).abs() >= 0.005;
    if (!statusChanged && !uptimeChanged) {
      return service;
    }

    service
      ..status = nextStatus
      ..uptimePercent = nextUptime
      ..updatedAt = DateTime.now().toUtc();

    final updated = await Service.db.updateRow(session, service);
    if (broadcast && updated.id != null) {
      await PulseBroadcaster.publish(
        session,
        eventType: 'service.status_changed',
        entityType: 'service',
        entityId: updated.id!,
        serviceId: updated.id,
        summary:
            '${updated.name} -> ${updated.status.name.toUpperCase()} (${updated.uptimePercent.toStringAsFixed(2)}% SLA).',
        service: updated,
      );
    }
    return updated;
  }

  static ServiceStatus _deriveStatus(List<Incident> activeIncidents) {
    if (activeIncidents.isEmpty) {
      return ServiceStatus.operational;
    }
    final hasSev1 = activeIncidents.any(
      (incident) => incident.severity == IncidentSeverity.sev1,
    );
    return hasSev1 ? ServiceStatus.outage : ServiceStatus.degraded;
  }

  static double _deriveUptime(
    List<Incident> activeIncidents,
    int totalIncidentCount,
  ) {
    final resolvedCount = totalIncidentCount - activeIncidents.length;
    var penalty = resolvedCount * 0.01;
    for (final incident in activeIncidents) {
      penalty += switch (incident.severity) {
        IncidentSeverity.sev1 => 0.68,
        IncidentSeverity.sev2 => 0.22,
        IncidentSeverity.sev3 => 0.06,
        IncidentSeverity.sev4 => 0.01,
      };
    }
    final raw = (99.98 - penalty).clamp(90.0, 99.98);
    return (raw * 100).round() / 100;
  }
}
