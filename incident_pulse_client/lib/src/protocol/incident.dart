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
import 'incident_severity.dart' as _ifp7jacs;
import 'incident_state.dart' as _iwxrgl02;
import 'service.dart' as _i70zm44a;
import 'status_update.dart' as _ir5941jm;

abstract class Incident
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Incident._({
    this.id,
    required this.serviceId,
    this.service,
    required this.title,
    required this.summary,
    _ifp7jacs.IncidentSeverity? severity,
    _iwxrgl02.IncidentState? state,
    this.affectedRegion,
    this.assignee,
    DateTime? startedAt,
    this.resolvedAt,
    DateTime? updatedAt,
    this.updates,
  }) : severity = severity ?? _ifp7jacs.IncidentSeverity.sev3,
       state = state ?? _iwxrgl02.IncidentState.investigating,
       startedAt = startedAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Incident({
    int? id,
    required int serviceId,
    _i70zm44a.Service? service,
    required String title,
    required String summary,
    _ifp7jacs.IncidentSeverity? severity,
    _iwxrgl02.IncidentState? state,
    String? affectedRegion,
    String? assignee,
    DateTime? startedAt,
    DateTime? resolvedAt,
    DateTime? updatedAt,
    List<_ir5941jm.StatusUpdate>? updates,
  }) = _IncidentImpl;

  factory Incident.fromJson(Map<String, dynamic> jsonSerialization) {
    return Incident(
      id: jsonSerialization['id'] as int?,
      serviceId: jsonSerialization['serviceId'] as int,
      service: jsonSerialization['service'] == null
          ? null
          : _i7ndyoko.Protocol().deserialize<_i70zm44a.Service>(
              jsonSerialization['service'],
            ),
      title: jsonSerialization['title'] as String,
      summary: jsonSerialization['summary'] as String,
      severity: jsonSerialization['severity'] == null
          ? null
          : _ifp7jacs.IncidentSeverity.fromJson(
              (jsonSerialization['severity'] as String),
            ),
      state: jsonSerialization['state'] == null
          ? null
          : _iwxrgl02.IncidentState.fromJson(
              (jsonSerialization['state'] as String),
            ),
      affectedRegion: jsonSerialization['affectedRegion'] as String?,
      assignee: jsonSerialization['assignee'] as String?,
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['resolvedAt'],
            ),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
      updates: jsonSerialization['updates'] == null
          ? null
          : _i7ndyoko.Protocol().deserialize<List<_ir5941jm.StatusUpdate>>(
              jsonSerialization['updates'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int serviceId;

  _i70zm44a.Service? service;

  String title;

  String summary;

  _ifp7jacs.IncidentSeverity severity;

  _iwxrgl02.IncidentState state;

  String? affectedRegion;

  String? assignee;

  DateTime startedAt;

  DateTime? resolvedAt;

  DateTime updatedAt;

  List<_ir5941jm.StatusUpdate>? updates;

  /// Returns a shallow copy of this [Incident]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Incident copyWith({
    int? id,
    int? serviceId,
    _i70zm44a.Service? service = const _UndefinedIncident$service(),
    String? title,
    String? summary,
    _ifp7jacs.IncidentSeverity? severity,
    _iwxrgl02.IncidentState? state,
    String? affectedRegion,
    String? assignee,
    DateTime? startedAt,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
    DateTime? updatedAt,
    List<_ir5941jm.StatusUpdate>? updates =
        const _isc.$UndefinedList<_ir5941jm.StatusUpdate>(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Incident',
      if (id != null) 'id': id,
      'serviceId': serviceId,
      if (service != null) 'service': service?.toJson(),
      'title': title,
      'summary': summary,
      'severity': severity.toJson(),
      'state': state.toJson(),
      if (affectedRegion != null) 'affectedRegion': affectedRegion,
      if (assignee != null) 'assignee': assignee,
      'startedAt': startedAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (updates != null)
        'updates': updates?.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Incident',
      if (id != null) 'id': id,
      'serviceId': serviceId,
      if (service != null) 'service': service?.toJsonForProtocol(),
      'title': title,
      'summary': summary,
      'severity': severity.toJson(),
      'state': state.toJson(),
      if (affectedRegion != null) 'affectedRegion': affectedRegion,
      if (assignee != null) 'assignee': assignee,
      'startedAt': startedAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (updates != null)
        'updates': updates?.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedIncident$service extends _isc.UndefinedSentinel
    implements _i70zm44a.Service {
  const _UndefinedIncident$service();
}

class _IncidentImpl extends Incident {
  _IncidentImpl({
    int? id,
    required int serviceId,
    _i70zm44a.Service? service,
    required String title,
    required String summary,
    _ifp7jacs.IncidentSeverity? severity,
    _iwxrgl02.IncidentState? state,
    String? affectedRegion,
    String? assignee,
    DateTime? startedAt,
    DateTime? resolvedAt,
    DateTime? updatedAt,
    List<_ir5941jm.StatusUpdate>? updates,
  }) : super._(
         id: id,
         serviceId: serviceId,
         service: service,
         title: title,
         summary: summary,
         severity: severity,
         state: state,
         affectedRegion: affectedRegion,
         assignee: assignee,
         startedAt: startedAt,
         resolvedAt: resolvedAt,
         updatedAt: updatedAt,
         updates: updates,
       );

  /// Returns a shallow copy of this [Incident]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Incident copyWith({
    Object? id = _Undefined,
    int? serviceId,
    _i70zm44a.Service? service = const _UndefinedIncident$service(),
    String? title,
    String? summary,
    _ifp7jacs.IncidentSeverity? severity,
    _iwxrgl02.IncidentState? state,
    Object? affectedRegion = _Undefined,
    Object? assignee = _Undefined,
    DateTime? startedAt,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
    DateTime? updatedAt,
    List<_ir5941jm.StatusUpdate>? updates =
        const _isc.$UndefinedList<_ir5941jm.StatusUpdate>(),
  }) {
    return Incident(
      id: id is int? ? id : this.id,
      serviceId: serviceId ?? this.serviceId,
      service: service is _isc.UndefinedSentinel
          ? this.service?.copyWith()
          : service,
      title: title ?? this.title,
      summary: summary ?? this.summary,
      severity: severity ?? this.severity,
      state: state ?? this.state,
      affectedRegion: affectedRegion is String?
          ? affectedRegion
          : this.affectedRegion,
      assignee: assignee is String? ? assignee : this.assignee,
      startedAt: startedAt ?? this.startedAt,
      resolvedAt: resolvedAt is _isc.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      updates: updates is _isc.UndefinedSentinel
          ? this.updates?.map((e0) => e0.copyWith()).toList()
          : updates,
    );
  }
}
