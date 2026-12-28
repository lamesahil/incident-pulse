/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:incident_pulse_client/src/protocol/incident.dart' as _ii2a5p2r;
import 'package:incident_pulse_client/src/protocol/incident_severity.dart'
    as _i8huof0u;
import 'package:incident_pulse_client/src/protocol/incident_state.dart'
    as _i0q2pbob;
import 'package:incident_pulse_client/src/protocol/pulse_event.dart'
    as _icw8lafo;
import 'package:incident_pulse_client/src/protocol/service.dart' as _icu7ot0t;
import 'package:incident_pulse_client/src/protocol/status_update.dart'
    as _id9y3drs;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// CRUD endpoints for [Incident] records with optional relational includes and filtering.
/// {@category Endpoint}
class EndpointIncident extends _isc.EndpointRef {
  EndpointIncident(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'incident';

  /// Lists incidents filtered by optional [serviceId], [state], or [severity].
  _ida.Future<List<_ii2a5p2r.Incident>> list({
    int? serviceId,
    _i0q2pbob.IncidentState? state,
    _i8huof0u.IncidentSeverity? severity,
    required int limit,
  }) =>
      caller.callServerEndpoint<List<_ii2a5p2r.Incident>>('incident', 'list', {
        'serviceId': serviceId,
        'state': state,
        'severity': severity,
        'limit': limit,
      });

  /// Fetches a single incident with its parent service and full update timeline.
  _ida.Future<_ii2a5p2r.Incident?> getById(int id) =>
      caller.callServerEndpoint<_ii2a5p2r.Incident?>('incident', 'getById', {
        'id': id,
      });

  /// Creates an incident, records an opening status update, and syncs service health.
  ///
  /// Includes a 5-second idempotency guard against accidental double-clicks.
  _ida.Future<_ii2a5p2r.Incident> create(_ii2a5p2r.Incident incident) =>
      caller.callServerEndpoint<_ii2a5p2r.Incident>('incident', 'create', {
        'incident': incident,
      });

  /// Updates an existing incident and recalculates affected service health.
  _ida.Future<_ii2a5p2r.Incident?> update(_ii2a5p2r.Incident incident) =>
      caller.callServerEndpoint<_ii2a5p2r.Incident?>('incident', 'update', {
        'incident': incident,
      });

  /// Deletes an incident (cascading to its status updates) and resyncs service health.
  _ida.Future<bool> delete(int id) =>
      caller.callServerEndpoint<bool>('incident', 'delete', {'id': id});

  /// One-click Live Demo Mode: triggers a realistic SEV1/SEV2 outage on a
  /// healthy service (or the requested [serviceId]), syncs service status and
  /// SLA uptime, records an opening [StatusUpdate], and broadcasts live.
  ///
  /// Includes a 4-second idempotency guard against rapid double-clicks.
  _ida.Future<_ii2a5p2r.Incident> simulateOutage({int? serviceId}) =>
      caller.callServerEndpoint<_ii2a5p2r.Incident>(
        'incident',
        'simulateOutage',
        {'serviceId': serviceId},
      );

  /// One-click Live Demo Mode: resolves an active incident, appends a
  /// resolution [StatusUpdate], recalculates service health/uptime back to
  /// operational (when no other active incidents remain), and broadcasts live.
  _ida.Future<_ii2a5p2r.Incident?> quickResolve(int incidentId) =>
      caller.callServerEndpoint<_ii2a5p2r.Incident?>(
        'incident',
        'quickResolve',
        {'incidentId': incidentId},
      );

  /// Generates a structured Markdown post-mortem report directly from
  /// PostgreSQL incident, service, and chronological status-update records.
  _ida.Future<String> generatePostMortem(int incidentId) =>
      caller.callServerEndpoint<String>('incident', 'generatePostMortem', {
        'incidentId': incidentId,
      });
}

/// Real-time Serverpod streaming endpoint powered by typed Dart [Stream]s.
///
/// Serverpod manages the underlying WebSocket transport and serialization.
/// Pass [serviceId] to scope events to a single service channel, or omit it
/// to receive the global Incident Pulse feed.
/// {@category Endpoint}
class EndpointPulseStream extends _isc.EndpointRef {
  EndpointPulseStream(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'pulseStream';

  _ida.Stream<_icw8lafo.PulseEvent> subscribe({int? serviceId}) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_icw8lafo.PulseEvent>,
        _icw8lafo.PulseEvent
      >('pulseStream', 'subscribe', {'serviceId': serviceId}, {});
}

/// CRUD endpoints for monitored [Service] records, plus a one-click demo seeder.
/// {@category Endpoint}
class EndpointService extends _isc.EndpointRef {
  EndpointService(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'service';

  /// Returns all services ordered alphabetically by name.
  _ida.Future<List<_icu7ot0t.Service>> list({required bool includeIncidents}) =>
      caller.callServerEndpoint<List<_icu7ot0t.Service>>('service', 'list', {
        'includeIncidents': includeIncidents,
      });

  /// Fetches a single service with its incidents (newest first).
  _ida.Future<_icu7ot0t.Service?> getById(int id) => caller
      .callServerEndpoint<_icu7ot0t.Service?>('service', 'getById', {'id': id});

  /// Creates a new monitored service and broadcasts a real-time event.
  _ida.Future<_icu7ot0t.Service> create(_icu7ot0t.Service service) =>
      caller.callServerEndpoint<_icu7ot0t.Service>('service', 'create', {
        'service': service,
      });

  /// Updates an existing service. Returns `null` if the service does not exist.
  _ida.Future<_icu7ot0t.Service?> update(_icu7ot0t.Service service) =>
      caller.callServerEndpoint<_icu7ot0t.Service?>('service', 'update', {
        'service': service,
      });

  /// Deletes a service and cascades to its incidents and status updates.
  ///
  /// Core seeded demo services are protected so judges can always test live flows.
  _ida.Future<bool> delete(int id) =>
      caller.callServerEndpoint<bool>('service', 'delete', {'id': id});

  /// Populates realistic demo services, incidents, and updates when the DB is empty.
  _ida.Future<int> seedDemoData() =>
      caller.callServerEndpoint<int>('service', 'seedDemoData', {});
}

/// CRUD endpoints for append-mostly [StatusUpdate] timeline records.
/// {@category Endpoint}
class EndpointStatusUpdate extends _isc.EndpointRef {
  EndpointStatusUpdate(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'statusUpdate';

  /// Returns the timeline entries for a specific incident, newest first.
  _ida.Future<List<_id9y3drs.StatusUpdate>> listByIncident(int incidentId) =>
      caller.callServerEndpoint<List<_id9y3drs.StatusUpdate>>(
        'statusUpdate',
        'listByIncident',
        {'incidentId': incidentId},
      );

  /// Fetches a single status update by primary key.
  _ida.Future<_id9y3drs.StatusUpdate?> getById(int id) =>
      caller.callServerEndpoint<_id9y3drs.StatusUpdate?>(
        'statusUpdate',
        'getById',
        {'id': id},
      );

  /// Posts a timeline update, transitions the parent incident state, and broadcasts.
  _ida.Future<_id9y3drs.StatusUpdate> create(_id9y3drs.StatusUpdate update) =>
      caller.callServerEndpoint<_id9y3drs.StatusUpdate>(
        'statusUpdate',
        'create',
        {'update': update},
      );

  /// Edits an existing timeline update message or author.
  _ida.Future<_id9y3drs.StatusUpdate?> update(_id9y3drs.StatusUpdate update) =>
      caller.callServerEndpoint<_id9y3drs.StatusUpdate?>(
        'statusUpdate',
        'update',
        {'update': update},
      );

  /// Removes a status update entry from an incident timeline.
  _ida.Future<bool> delete(int id) =>
      caller.callServerEndpoint<bool>('statusUpdate', 'delete', {'id': id});
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(_isc.MethodCallContext, Object, StackTrace)? onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointIncident incident = EndpointIncident(this);

  late final EndpointPulseStream pulseStream = EndpointPulseStream(this);

  late final EndpointService service = EndpointService(this);

  late final EndpointStatusUpdate statusUpdate = EndpointStatusUpdate(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'incident': incident,
    'pulseStream': pulseStream,
    'service': service,
    'statusUpdate': statusUpdate,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
