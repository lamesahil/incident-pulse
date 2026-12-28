import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/mutation_rate_limiter.dart';
import '../services/pulse_broadcaster.dart';
import '../services/service_health_sync.dart';

/// CRUD endpoints for append-mostly [StatusUpdate] timeline records.
class StatusUpdateEndpoint extends Endpoint {
  /// Returns the timeline entries for a specific incident, newest first.
  Future<List<StatusUpdate>> listByIncident(Session session, int incidentId) {
    return StatusUpdate.db.find(
      session,
      where: (t) => t.incidentId.equals(incidentId),
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  /// Fetches a single status update by primary key.
  Future<StatusUpdate?> getById(Session session, int id) {
    return StatusUpdate.db.findById(session, id);
  }

  /// Posts a timeline update, transitions the parent incident state, and broadcasts.
  Future<StatusUpdate> create(Session session, StatusUpdate update) async {
    MutationRateLimiter.enforce(session, action: 'statusUpdate.create');
    final message = update.message.trim();
    if (message.isEmpty) {
      throw ArgumentError.value(update.message, 'message', 'Message is required.');
    }

    final incident = await Incident.db.findById(session, update.incidentId);
    if (incident == null) {
      throw ArgumentError.value(
        update.incidentId,
        'incidentId',
        'Referenced incident does not exist.',
      );
    }

    final now = DateTime.now().toUtc();
    final created = await StatusUpdate.db.insertRow(
      session,
      StatusUpdate(
        incidentId: update.incidentId,
        message: message,
        author: update.author.trim().isEmpty ? 'Operator' : update.author.trim(),
        stateAfter: update.stateAfter,
        createdAt: now,
      ),
    );

    incident
      ..state = update.stateAfter
      ..resolvedAt = update.stateAfter == IncidentState.resolved
          ? (incident.resolvedAt ?? now)
          : null
      ..updatedAt = now;
    final updatedIncident = await Incident.db.updateRow(session, incident);
    await ServiceHealthSync.recompute(session, updatedIncident.serviceId);

    await PulseBroadcaster.publish(
      session,
      eventType: 'status_update.created',
      entityType: 'status_update',
      entityId: created.id!,
      serviceId: updatedIncident.serviceId,
      incidentId: updatedIncident.id,
      summary: '${created.author} posted (${created.stateAfter.name}): ${created.message}',
      statusUpdate: created,
      incident: updatedIncident,
    );
    return created;
  }

  /// Edits an existing timeline update message or author.
  Future<StatusUpdate?> update(Session session, StatusUpdate update) async {
    MutationRateLimiter.enforce(session, action: 'statusUpdate.update');
    final id = update.id;
    if (id == null) {
      throw ArgumentError.notNull('update.id');
    }

    final existing = await StatusUpdate.db.findById(session, id);
    if (existing == null) {
      return null;
    }

    final message = update.message.trim();
    if (message.isEmpty) {
      throw ArgumentError.value(update.message, 'message', 'Message is required.');
    }

    existing
      ..message = message
      ..author = update.author.trim().isEmpty ? existing.author : update.author.trim()
      ..stateAfter = update.stateAfter;

    final saved = await StatusUpdate.db.updateRow(session, existing);
    final incident = await Incident.db.findById(session, saved.incidentId);

    await PulseBroadcaster.publish(
      session,
      eventType: 'status_update.updated',
      entityType: 'status_update',
      entityId: saved.id!,
      serviceId: incident?.serviceId,
      incidentId: saved.incidentId,
      summary: 'Edited update on incident #${saved.incidentId}.',
      statusUpdate: saved,
    );
    return saved;
  }

  /// Removes a status update entry from an incident timeline.
  Future<bool> delete(Session session, int id) async {
    MutationRateLimiter.enforce(session, action: 'statusUpdate.delete');
    final existing = await StatusUpdate.db.findById(session, id);
    if (existing == null) {
      return false;
    }

    final incident = await Incident.db.findById(session, existing.incidentId);
    await StatusUpdate.db.deleteRow(session, existing);

    await PulseBroadcaster.publish(
      session,
      eventType: 'status_update.deleted',
      entityType: 'status_update',
      entityId: id,
      serviceId: incident?.serviceId,
      incidentId: existing.incidentId,
      summary: 'Removed update #$id from incident #${existing.incidentId}.',
    );
    return true;
  }
}
