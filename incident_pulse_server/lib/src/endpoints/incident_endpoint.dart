import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/demo_simulator.dart';
import '../services/mutation_rate_limiter.dart';
import '../services/post_mortem_generator.dart';
import '../services/pulse_broadcaster.dart';
import '../services/service_health_sync.dart';

/// CRUD endpoints for [Incident] records with optional relational includes and filtering.
class IncidentEndpoint extends Endpoint {
  /// Lists incidents filtered by optional [serviceId], [state], or [severity].
  Future<List<Incident>> list(
    Session session, {
    int? serviceId,
    IncidentState? state,
    IncidentSeverity? severity,
    int limit = 100,
  }) {
    return Incident.db.find(
      session,
      where: (t) {
        final conditions = <Expression<dynamic>>[];
        if (serviceId != null) {
          conditions.add(t.serviceId.equals(serviceId));
        }
        if (state != null) {
          conditions.add(t.state.equals(state));
        }
        if (severity != null) {
          conditions.add(t.severity.equals(severity));
        }
        if (conditions.isEmpty) {
          return Constant.bool(true);
        }
        return conditions.reduce((acc, next) => acc & next);
      },
      orderBy: (t) => t.startedAt.desc(),
      limit: limit.clamp(1, 500),
      include: Incident.include(
        service: Service.include(),
        updates: StatusUpdate.includeList(
          orderBy: (t) => t.createdAt.desc(),
        ),
      ),
    );
  }

  /// Fetches a single incident with its parent service and full update timeline.
  Future<Incident?> getById(Session session, int id) {
    return Incident.db.findById(
      session,
      id,
      include: Incident.include(
        service: Service.include(),
        updates: StatusUpdate.includeList(
          orderBy: (t) => t.createdAt.desc(),
        ),
      ),
    );
  }

  /// Creates an incident, records an opening status update, and syncs service health.
  ///
  /// Includes a 5-second idempotency guard against accidental double-clicks.
  Future<Incident> create(Session session, Incident incident) async {
    MutationRateLimiter.enforce(session, action: 'incident.create');
    final title = incident.title.trim();
    if (title.isEmpty) {
      throw ArgumentError.value(incident.title, 'title', 'Title is required.');
    }

    final parent = await Service.db.findById(session, incident.serviceId);
    if (parent == null) {
      throw ArgumentError.value(
        incident.serviceId,
        'serviceId',
        'Referenced service does not exist.',
      );
    }

    final now = DateTime.now().toUtc();
    final duplicateWindowStart = now.subtract(const Duration(seconds: 5));
    final recentMatch = await Incident.db.findFirstRow(
      session,
      where: (t) =>
          t.serviceId.equals(incident.serviceId) &
          t.title.ilike(title) &
          (t.startedAt > duplicateWindowStart),
      orderBy: (t) => t.startedAt.desc(),
    );
    if (recentMatch?.id != null) {
      return (await getById(session, recentMatch!.id!)) ?? recentMatch;
    }

    final isResolved = incident.state == IncidentState.resolved;
    final created = await Incident.db.insertRow(
      session,
      Incident(
        serviceId: incident.serviceId,
        title: title,
        summary: incident.summary.trim(),
        severity: incident.severity,
        state: incident.state,
        affectedRegion: _cleanOptional(incident.affectedRegion),
        assignee: _cleanOptional(incident.assignee),
        startedAt: now,
        resolvedAt: isResolved ? now : null,
        updatedAt: now,
      ),
    );

    await StatusUpdate.db.insertRow(
      session,
      StatusUpdate(
        incidentId: created.id!,
        message: 'Incident opened: ${created.title}',
        author: _cleanOptional(created.assignee) ?? 'On-Call System',
        stateAfter: created.state,
        createdAt: now,
      ),
    );

    await ServiceHealthSync.recompute(session, created.serviceId);
    final hydrated = await getById(session, created.id!) ?? created;

    await PulseBroadcaster.publish(
      session,
      eventType: 'incident.created',
      entityType: 'incident',
      entityId: created.id!,
      serviceId: created.serviceId,
      incidentId: created.id,
      summary: '[${created.severity.name.toUpperCase()}] ${created.title}',
      incident: hydrated,
    );
    return hydrated;
  }

  /// Updates an existing incident and recalculates affected service health.
  Future<Incident?> update(Session session, Incident incident) async {
    MutationRateLimiter.enforce(session, action: 'incident.update');
    final id = incident.id;
    if (id == null) {
      throw ArgumentError.notNull('incident.id');
    }

    final existing = await Incident.db.findById(session, id);
    if (existing == null) {
      return null;
    }

    final previousServiceId = existing.serviceId;
    if (incident.serviceId != previousServiceId) {
      final newParent = await Service.db.findById(session, incident.serviceId);
      if (newParent == null) {
        throw ArgumentError.value(
          incident.serviceId,
          'serviceId',
          'Target service does not exist.',
        );
      }
    }

    final title = incident.title.trim();
    if (title.isEmpty) {
      throw ArgumentError.value(incident.title, 'title', 'Title is required.');
    }

    final now = DateTime.now().toUtc();
    existing
      ..serviceId = incident.serviceId
      ..title = title
      ..summary = incident.summary.trim()
      ..severity = incident.severity
      ..state = incident.state
      ..affectedRegion = _cleanOptional(incident.affectedRegion)
      ..assignee = _cleanOptional(incident.assignee)
      ..resolvedAt = incident.state == IncidentState.resolved
          ? (existing.resolvedAt ?? now)
          : null
      ..updatedAt = now;

    await Incident.db.updateRow(session, existing);

    if (previousServiceId != existing.serviceId) {
      await ServiceHealthSync.recompute(session, previousServiceId);
    }
    await ServiceHealthSync.recompute(session, existing.serviceId);

    final hydrated = await getById(session, id) ?? existing;
    await PulseBroadcaster.publish(
      session,
      eventType: 'incident.updated',
      entityType: 'incident',
      entityId: id,
      serviceId: hydrated.serviceId,
      incidentId: id,
      summary: '${hydrated.title} is now ${hydrated.state.name}.',
      incident: hydrated,
    );
    return hydrated;
  }

  /// Deletes an incident (cascading to its status updates) and resyncs service health.
  Future<bool> delete(Session session, int id) async {
    MutationRateLimiter.enforce(session, action: 'incident.delete');
    final existing = await Incident.db.findById(session, id);
    if (existing == null) {
      return false;
    }

    final serviceId = existing.serviceId;
    await Incident.db.deleteRow(session, existing);
    await ServiceHealthSync.recompute(session, serviceId);

    await PulseBroadcaster.publish(
      session,
      eventType: 'incident.deleted',
      entityType: 'incident',
      entityId: id,
      serviceId: serviceId,
      incidentId: id,
      summary: 'Deleted incident "${existing.title}".',
    );
    return true;
  }

  /// One-click Live Demo Mode: triggers a realistic SEV1/SEV2 outage on a
  /// healthy service (or the requested [serviceId]), syncs service status and
  /// SLA uptime, records an opening [StatusUpdate], and broadcasts live.
  ///
  /// Includes a 4-second idempotency guard against rapid double-clicks.
  Future<Incident> simulateOutage(Session session, {int? serviceId}) async {
    MutationRateLimiter.enforce(session, action: 'incident.simulateOutage');
    final now = DateTime.now().toUtc();
    final idempotencyCutoff = now.subtract(const Duration(seconds: 4));

    final recentSimulated = await Incident.db.findFirstRow(
      session,
      where: (t) {
        final base = t.state.notEquals(IncidentState.resolved) &
            (t.startedAt > idempotencyCutoff);
        return serviceId != null ? base & t.serviceId.equals(serviceId) : base;
      },
      orderBy: (t) => t.startedAt.desc(),
    );
    if (recentSimulated?.id != null) {
      return (await getById(session, recentSimulated!.id!)) ?? recentSimulated;
    }

    final Service target;
    if (serviceId != null) {
      final found = await Service.db.findById(session, serviceId);
      if (found == null) {
        throw ArgumentError.value(
          serviceId,
          'serviceId',
          'Referenced service does not exist.',
        );
      }
      target = found;
    } else {
      final services = await Service.db.find(
        session,
        orderBy: (t) => t.id,
      );
      if (services.isEmpty) {
        throw StateError(
          'No services available yet. Click Seed Demo Data first.',
        );
      }
      final operational = services
          .where((s) => s.status == ServiceStatus.operational)
          .toList();
      final nonMaintenance = services
          .where((s) => s.status != ServiceStatus.maintenance)
          .toList();
      target = operational.isNotEmpty
          ? operational.first
          : (nonMaintenance.isNotEmpty ? nonMaintenance.first : services.first);
    }

    final count = await Incident.db.count(session);
    final scenario = DemoSimulator.pick(count);

    final created = await Incident.db.insertRow(
      session,
      Incident(
        serviceId: target.id!,
        title: scenario.title,
        summary: scenario.summary,
        severity: scenario.severity,
        state: IncidentState.investigating,
        affectedRegion: scenario.region,
        assignee: scenario.assignee,
        startedAt: now,
        updatedAt: now,
      ),
    );

    await StatusUpdate.db.insertRow(
      session,
      StatusUpdate(
        incidentId: created.id!,
        message: scenario.openingNote,
        author: scenario.assignee,
        stateAfter: IncidentState.investigating,
        createdAt: now,
      ),
    );

    await ServiceHealthSync.recompute(
      session,
      target.id!,
      updateUptime: true,
    );
    final hydrated = await getById(session, created.id!) ?? created;

    await PulseBroadcaster.publish(
      session,
      eventType: 'incident.simulated',
      entityType: 'incident',
      entityId: created.id!,
      serviceId: target.id,
      incidentId: created.id,
      summary:
          '[${created.severity.name.toUpperCase()}] ${target.name}: ${created.title}',
      incident: hydrated,
    );
    return hydrated;
  }

  /// One-click Live Demo Mode: resolves an active incident, appends a
  /// resolution [StatusUpdate], recalculates service health/uptime back to
  /// operational (when no other active incidents remain), and broadcasts live.
  Future<Incident?> quickResolve(Session session, int incidentId) async {
    MutationRateLimiter.enforce(session, action: 'incident.quickResolve');
    final existing = await Incident.db.findById(session, incidentId);
    if (existing == null) {
      return null;
    }
    if (existing.state == IncidentState.resolved) {
      return getById(session, incidentId);
    }

    final now = DateTime.now().toUtc();
    existing
      ..state = IncidentState.resolved
      ..resolvedAt = now
      ..updatedAt = now;
    await Incident.db.updateRow(session, existing);

    await StatusUpdate.db.insertRow(
      session,
      StatusUpdate(
        incidentId: incidentId,
        message: DemoSimulator.resolutionMessage(existing.severity),
        author: 'On-Call Command',
        stateAfter: IncidentState.resolved,
        createdAt: now,
      ),
    );

    final updatedService = await ServiceHealthSync.recompute(
      session,
      existing.serviceId,
      updateUptime: true,
    );
    final hydrated = await getById(session, incidentId) ?? existing;
    final serviceLabel = updatedService?.name ?? 'Service #${existing.serviceId}';

    await PulseBroadcaster.publish(
      session,
      eventType: 'incident.resolved',
      entityType: 'incident',
      entityId: incidentId,
      serviceId: existing.serviceId,
      incidentId: incidentId,
      summary:
          'Resolved "${hydrated.title}" — $serviceLabel is ${updatedService?.status.name.toUpperCase() ?? 'UPDATED'}.',
      incident: hydrated,
      service: updatedService,
    );
    return hydrated;
  }

  /// Generates a structured Markdown post-mortem report directly from
  /// PostgreSQL incident, service, and chronological status-update records.
  Future<String> generatePostMortem(Session session, int incidentId) async {
    final incident = await Incident.db.findById(
      session,
      incidentId,
      include: Incident.include(
        service: Service.include(),
        updates: StatusUpdate.includeList(
          orderBy: (t) => t.createdAt,
        ),
      ),
    );
    if (incident == null) {
      throw ArgumentError.value(
        incidentId,
        'incidentId',
        'Incident #$incidentId was not found.',
      );
    }

    return PostMortemGenerator.generateMarkdown(
      incident: incident,
      service: incident.service,
      chronologicalUpdates: incident.updates ?? const <StatusUpdate>[],
    );
  }

  String? _cleanOptional(String? value) {
    final trimmed = value?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }
}
