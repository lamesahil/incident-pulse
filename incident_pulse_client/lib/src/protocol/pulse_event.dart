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
import 'package:incident_pulse_client/src/protocol/protocol.dart' as _i7ndyoko;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'incident.dart' as _iy4wsyyx;
import 'service.dart' as _i70zm44a;
import 'status_update.dart' as _ir5941jm;

abstract class PulseEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PulseEvent._({
    required this.eventType,
    required this.entityType,
    required this.entityId,
    this.serviceId,
    this.incidentId,
    required this.summary,
    this.service,
    this.incident,
    this.statusUpdate,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  factory PulseEvent({
    required String eventType,
    required String entityType,
    required int entityId,
    int? serviceId,
    int? incidentId,
    required String summary,
    _i70zm44a.Service? service,
    _iy4wsyyx.Incident? incident,
    _ir5941jm.StatusUpdate? statusUpdate,
    DateTime? timestamp,
  }) = _PulseEventImpl;

  factory PulseEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return PulseEvent(
      eventType: jsonSerialization['eventType'] as String,
      entityType: jsonSerialization['entityType'] as String,
      entityId: jsonSerialization['entityId'] as int,
      serviceId: jsonSerialization['serviceId'] as int?,
      incidentId: jsonSerialization['incidentId'] as int?,
      summary: jsonSerialization['summary'] as String,
      service: jsonSerialization['service'] == null
          ? null
          : _i7ndyoko.Protocol().deserialize<_i70zm44a.Service>(
              jsonSerialization['service'],
            ),
      incident: jsonSerialization['incident'] == null
          ? null
          : _i7ndyoko.Protocol().deserialize<_iy4wsyyx.Incident>(
              jsonSerialization['incident'],
            ),
      statusUpdate: jsonSerialization['statusUpdate'] == null
          ? null
          : _i7ndyoko.Protocol().deserialize<_ir5941jm.StatusUpdate>(
              jsonSerialization['statusUpdate'],
            ),
      timestamp: jsonSerialization['timestamp'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['timestamp']),
    );
  }

  String eventType;

  String entityType;

  int entityId;

  int? serviceId;

  int? incidentId;

  String summary;

  _i70zm44a.Service? service;

  _iy4wsyyx.Incident? incident;

  _ir5941jm.StatusUpdate? statusUpdate;

  DateTime timestamp;

  /// Returns a shallow copy of this [PulseEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PulseEvent copyWith({
    String? eventType,
    String? entityType,
    int? entityId,
    int? serviceId,
    int? incidentId,
    String? summary,
    _i70zm44a.Service? service = const _UndefinedPulseEvent$service(),
    _iy4wsyyx.Incident? incident = const _UndefinedPulseEvent$incident(),
    _ir5941jm.StatusUpdate? statusUpdate =
        const _UndefinedPulseEvent$statusUpdate(),
    DateTime? timestamp,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PulseEvent',
      'eventType': eventType,
      'entityType': entityType,
      'entityId': entityId,
      if (serviceId != null) 'serviceId': serviceId,
      if (incidentId != null) 'incidentId': incidentId,
      'summary': summary,
      if (service != null) 'service': service?.toJson(),
      if (incident != null) 'incident': incident?.toJson(),
      if (statusUpdate != null) 'statusUpdate': statusUpdate?.toJson(),
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PulseEvent',
      'eventType': eventType,
      'entityType': entityType,
      'entityId': entityId,
      if (serviceId != null) 'serviceId': serviceId,
      if (incidentId != null) 'incidentId': incidentId,
      'summary': summary,
      if (service != null) 'service': service?.toJsonForProtocol(),
      if (incident != null) 'incident': incident?.toJsonForProtocol(),
      if (statusUpdate != null)
        'statusUpdate': statusUpdate?.toJsonForProtocol(),
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedPulseEvent$service extends _isc.UndefinedSentinel
    implements _i70zm44a.Service {
  const _UndefinedPulseEvent$service();
}

class _UndefinedPulseEvent$incident extends _isc.UndefinedSentinel
    implements _iy4wsyyx.Incident {
  const _UndefinedPulseEvent$incident();
}

class _UndefinedPulseEvent$statusUpdate extends _isc.UndefinedSentinel
    implements _ir5941jm.StatusUpdate {
  const _UndefinedPulseEvent$statusUpdate();
}

class _PulseEventImpl extends PulseEvent {
  _PulseEventImpl({
    required String eventType,
    required String entityType,
    required int entityId,
    int? serviceId,
    int? incidentId,
    required String summary,
    _i70zm44a.Service? service,
    _iy4wsyyx.Incident? incident,
    _ir5941jm.StatusUpdate? statusUpdate,
    DateTime? timestamp,
  }) : super._(
         eventType: eventType,
         entityType: entityType,
         entityId: entityId,
         serviceId: serviceId,
         incidentId: incidentId,
         summary: summary,
         service: service,
         incident: incident,
         statusUpdate: statusUpdate,
         timestamp: timestamp,
       );

  /// Returns a shallow copy of this [PulseEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PulseEvent copyWith({
    String? eventType,
    String? entityType,
    int? entityId,
    Object? serviceId = _Undefined,
    Object? incidentId = _Undefined,
    String? summary,
    _i70zm44a.Service? service = const _UndefinedPulseEvent$service(),
    _iy4wsyyx.Incident? incident = const _UndefinedPulseEvent$incident(),
    _ir5941jm.StatusUpdate? statusUpdate =
        const _UndefinedPulseEvent$statusUpdate(),
    DateTime? timestamp,
  }) {
    return PulseEvent(
      eventType: eventType ?? this.eventType,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      serviceId: serviceId is int? ? serviceId : this.serviceId,
      incidentId: incidentId is int? ? incidentId : this.incidentId,
      summary: summary ?? this.summary,
      service: service is _isc.UndefinedSentinel
          ? this.service?.copyWith()
          : service,
      incident: incident is _isc.UndefinedSentinel
          ? this.incident?.copyWith()
          : incident,
      statusUpdate: statusUpdate is _isc.UndefinedSentinel
          ? this.statusUpdate?.copyWith()
          : statusUpdate,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
