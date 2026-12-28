import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/demo_protection.dart';
import '../services/mutation_rate_limiter.dart';
import '../services/pulse_broadcaster.dart';
import '../services/slug_utils.dart';

/// CRUD endpoints for monitored [Service] records, plus a one-click demo seeder.
class ServiceEndpoint extends Endpoint {
  /// Returns all services ordered alphabetically by name.
  Future<List<Service>> list(
    Session session, {
    bool includeIncidents = false,
  }) {
    return Service.db.find(
      session,
      orderBy: (t) => t.name,
      include: includeIncidents
          ? Service.include(
              incidents: Incident.includeList(
                orderBy: (t) => t.startedAt.desc(),
              ),
            )
          : null,
    );
  }

  /// Fetches a single service with its incidents (newest first).
  Future<Service?> getById(Session session, int id) {
    return Service.db.findById(
      session,
      id,
      include: Service.include(
        incidents: Incident.includeList(
          orderBy: (t) => t.startedAt.desc(),
        ),
      ),
    );
  }

  /// Creates a new monitored service and broadcasts a real-time event.
  Future<Service> create(Session session, Service service) async {
    MutationRateLimiter.enforce(session, action: 'service.create');
    final name = service.name.trim();
    if (name.isEmpty) {
      throw ArgumentError.value(service.name, 'name', 'Name is required.');
    }

    final category = service.category.trim().isEmpty
        ? 'Core Platform'
        : service.category.trim();
    final slug = SlugUtils.normalize(
      service.slug.trim().isEmpty ? name : service.slug,
    );
    final existingSlug = await Service.db.findFirstRow(
      session,
      where: (t) => t.slug.equals(slug),
    );
    if (existingSlug != null) {
      throw ArgumentError.value(slug, 'slug', 'Slug "$slug" is already in use.');
    }

    final now = DateTime.now().toUtc();
    final toInsert = Service(
      name: name,
      slug: slug,
      category: category,
      endpointUrl: _cleanOptional(service.endpointUrl),
      status: service.status,
      uptimePercent: service.uptimePercent.clamp(0, 100).toDouble(),
      createdAt: now,
      updatedAt: now,
    );

    final created = await Service.db.insertRow(session, toInsert);
    if (created.id != null) {
      await PulseBroadcaster.publish(
        session,
        eventType: 'service.created',
        entityType: 'service',
        entityId: created.id!,
        serviceId: created.id,
        summary: 'Added service ${created.name} (${created.category}).',
        service: created,
      );
    }
    return created;
  }

  /// Updates an existing service. Returns `null` if the service does not exist.
  Future<Service?> update(Session session, Service service) async {
    MutationRateLimiter.enforce(session, action: 'service.update');
    final id = service.id;
    if (id == null) {
      throw ArgumentError.notNull('service.id');
    }

    final existing = await Service.db.findById(session, id);
    if (existing == null) {
      return null;
    }

    final name = service.name.trim();
    if (name.isEmpty) {
      throw ArgumentError.value(service.name, 'name', 'Name is required.');
    }

    final slug = SlugUtils.normalize(
      service.slug.trim().isEmpty ? name : service.slug,
    );
    if (slug != existing.slug) {
      final conflict = await Service.db.findFirstRow(
        session,
        where: (t) => t.slug.equals(slug),
      );
      if (conflict != null && conflict.id != id) {
        throw ArgumentError.value(slug, 'slug', 'Slug "$slug" is already in use.');
      }
    }

    existing
      ..name = name
      ..slug = slug
      ..category = service.category.trim().isEmpty
          ? existing.category
          : service.category.trim()
      ..endpointUrl = _cleanOptional(service.endpointUrl)
      ..status = service.status
      ..uptimePercent = service.uptimePercent.clamp(0, 100).toDouble()
      ..updatedAt = DateTime.now().toUtc();

    final updated = await Service.db.updateRow(session, existing);
    await PulseBroadcaster.publish(
      session,
      eventType: 'service.updated',
      entityType: 'service',
      entityId: updated.id!,
      serviceId: updated.id,
      summary: 'Updated ${updated.name} (${updated.status.name}).',
      service: updated,
    );
    return updated;
  }

  /// Deletes a service and cascades to its incidents and status updates.
  ///
  /// Core seeded demo services are protected so judges can always test live flows.
  Future<bool> delete(Session session, int id) async {
    MutationRateLimiter.enforce(session, action: 'service.delete');
    final existing = await Service.db.findById(session, id);
    if (existing == null) {
      return false;
    }
    DemoProtection.assertDeletable(existing);

    await Service.db.deleteRow(session, existing);
    await PulseBroadcaster.publish(
      session,
      eventType: 'service.deleted',
      entityType: 'service',
      entityId: id,
      serviceId: id,
      summary: 'Removed service ${existing.name}.',
    );
    return true;
  }

  /// Populates realistic demo services, incidents, and updates when the DB is empty.
  Future<int> seedDemoData(Session session) async {
    MutationRateLimiter.enforce(session, action: 'service.seedDemoData');
    final existingCount = await Service.db.count(session);
    if (existingCount > 0) {
      return 0;
    }

    final now = DateTime.now().toUtc();
    final services = await Service.db.insert(session, [
      Service(
        name: 'API Gateway',
        slug: 'api-gateway',
        category: 'Edge',
        endpointUrl: 'https://api.incidentpulse.dev/health',
        status: ServiceStatus.degraded,
        uptimePercent: 99.62,
        createdAt: now.subtract(const Duration(days: 40)),
        updatedAt: now.subtract(const Duration(minutes: 12)),
      ),
      Service(
        name: 'Auth & Sessions',
        slug: 'auth-sessions',
        category: 'Security',
        endpointUrl: 'https://auth.incidentpulse.dev/ready',
        status: ServiceStatus.operational,
        uptimePercent: 99.98,
        createdAt: now.subtract(const Duration(days: 40)),
        updatedAt: now.subtract(const Duration(hours: 2)),
      ),
      Service(
        name: 'Billing Workers',
        slug: 'billing-workers',
        category: 'Payments',
        endpointUrl: 'https://billing.incidentpulse.dev/status',
        status: ServiceStatus.outage,
        uptimePercent: 98.41,
        createdAt: now.subtract(const Duration(days: 35)),
        updatedAt: now.subtract(const Duration(minutes: 5)),
      ),
      Service(
        name: 'Realtime Streamer',
        slug: 'realtime-streamer',
        category: 'WebSockets',
        endpointUrl: 'wss://ws.incidentpulse.dev/health',
        status: ServiceStatus.operational,
        uptimePercent: 99.94,
        createdAt: now.subtract(const Duration(days: 30)),
        updatedAt: now.subtract(const Duration(minutes: 40)),
      ),
    ]);

    final gateway = services[0];
    final billing = services[2];
    final auth = services[1];

    final incidents = await Incident.db.insert(session, [
      Incident(
        serviceId: billing.id!,
        title: 'Webhook retry queue stalled in us-east',
        summary: 'Stripe webhook consumers hit connection pool exhaustion after traffic burst.',
        severity: IncidentSeverity.sev1,
        state: IncidentState.identified,
        affectedRegion: 'us-east-1',
        assignee: 'Priya N.',
        startedAt: now.subtract(const Duration(minutes: 38)),
        updatedAt: now.subtract(const Duration(minutes: 5)),
      ),
      Incident(
        serviceId: gateway.id!,
        title: 'Elevated p95 latency on /v2/incidents',
        summary: 'Cache miss ratio climbed to 42% following schema rollout.',
        severity: IncidentSeverity.sev2,
        state: IncidentState.investigating,
        affectedRegion: 'ap-south-1',
        assignee: 'Sam K.',
        startedAt: now.subtract(const Duration(minutes: 19)),
        updatedAt: now.subtract(const Duration(minutes: 12)),
      ),
      Incident(
        serviceId: auth.id!,
        title: 'Transient OAuth token refresh spikes',
        summary: 'Short-lived spike cleared after rotating upstream signing keys.',
        severity: IncidentSeverity.sev3,
        state: IncidentState.resolved,
        affectedRegion: 'eu-central-1',
        assignee: 'Maya R.',
        startedAt: now.subtract(const Duration(hours: 6)),
        resolvedAt: now.subtract(const Duration(hours: 5, minutes: 20)),
        updatedAt: now.subtract(const Duration(hours: 5, minutes: 20)),
      ),
    ]);

    await StatusUpdate.db.insert(session, [
      StatusUpdate(
        incidentId: incidents[0].id!,
        message: 'Confirmed pool saturation on billing-pg-primary. Scaling read replicas now.',
        author: 'Priya N.',
        stateAfter: IncidentState.identified,
        createdAt: now.subtract(const Duration(minutes: 5)),
      ),
      StatusUpdate(
        incidentId: incidents[0].id!,
        message: 'Investigating alert surge from webhook backlog monitor.',
        author: 'On-Call Bot',
        stateAfter: IncidentState.investigating,
        createdAt: now.subtract(const Duration(minutes: 36)),
      ),
      StatusUpdate(
        incidentId: incidents[1].id!,
        message: 'Comparing Redis hit rates before and after edge deploy #482.',
        author: 'Sam K.',
        stateAfter: IncidentState.investigating,
        createdAt: now.subtract(const Duration(minutes: 12)),
      ),
      StatusUpdate(
        incidentId: incidents[2].id!,
        message: 'Error budget returned to nominal baseline. Closing incident.',
        author: 'Maya R.',
        stateAfter: IncidentState.resolved,
        createdAt: now.subtract(const Duration(hours: 5, minutes: 20)),
      ),
    ]);

    await PulseBroadcaster.publish(
      session,
      eventType: 'system.seeded',
      entityType: 'service',
      entityId: gateway.id!,
      summary: 'Seeded ${services.length} services and ${incidents.length} incidents.',
    );

    return services.length;
  }

  String? _cleanOptional(String? value) {
    final trimmed = value?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }
}
