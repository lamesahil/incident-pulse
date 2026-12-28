import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/pulse_broadcaster.dart';

/// Real-time Serverpod streaming endpoint powered by typed Dart [Stream]s.
///
/// Serverpod manages the underlying WebSocket transport and serialization.
/// Pass [serviceId] to scope events to a single service channel, or omit it
/// to receive the global Incident Pulse feed.
class PulseStreamEndpoint extends Endpoint {
  Stream<PulseEvent> subscribe(Session session, {int? serviceId}) async* {
    final channel = serviceId == null
        ? PulseBroadcaster.globalChannel
        : PulseBroadcaster.serviceChannel(serviceId);

    // Emit an immediate handshake event so clients confirm live connectivity.
    yield PulseEvent(
      eventType: 'stream.connected',
      entityType: 'system',
      entityId: 0,
      serviceId: serviceId,
      summary: serviceId == null
          ? 'Connected to global Incident Pulse stream.'
          : 'Connected to service #$serviceId live stream.',
      timestamp: DateTime.now().toUtc(),
    );

    yield* session.messages.createStream<PulseEvent>(channel);
  }
}
