import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Centralizes channel naming and event publishing for real-time updates.
///
/// Omits `global:` / `scope:` when calling `postMessage` so Serverpod uses
/// its default auto scope (local when Redis is disabled, cluster-wide when
/// Redis is enabled on Serverpod Cloud).
final class PulseBroadcaster {
  const PulseBroadcaster._();

  static const String globalChannel = 'pulse.events';

  static String serviceChannel(int serviceId) => 'pulse.service.$serviceId';

  static Future<void> publish(
    Session session, {
    required String eventType,
    required String entityType,
    required int entityId,
    required String summary,
    int? serviceId,
    int? incidentId,
    Service? service,
    Incident? incident,
    StatusUpdate? statusUpdate,
  }) async {
    final event = PulseEvent(
      eventType: eventType,
      entityType: entityType,
      entityId: entityId,
      serviceId: serviceId,
      incidentId: incidentId,
      summary: summary,
      service: service,
      incident: incident,
      statusUpdate: statusUpdate,
      timestamp: DateTime.now().toUtc(),
    );

    await session.messages.postMessage(globalChannel, event);
    if (serviceId != null) {
      await session.messages.postMessage(serviceChannel(serviceId), event);
    }
  }
}
