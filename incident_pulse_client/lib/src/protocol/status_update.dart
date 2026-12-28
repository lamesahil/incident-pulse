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
import 'incident_state.dart' as _iwxrgl02;

abstract class StatusUpdate
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StatusUpdate._({
    this.id,
    required this.incidentId,
    this.incident,
    required this.message,
    required this.author,
    required this.stateAfter,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory StatusUpdate({
    int? id,
    required int incidentId,
    _iy4wsyyx.Incident? incident,
    required String message,
    required String author,
    required _iwxrgl02.IncidentState stateAfter,
    DateTime? createdAt,
  }) = _StatusUpdateImpl;

  factory StatusUpdate.fromJson(Map<String, dynamic> jsonSerialization) {
    return StatusUpdate(
      id: jsonSerialization['id'] as int?,
      incidentId: jsonSerialization['incidentId'] as int,
      incident: jsonSerialization['incident'] == null
          ? null
          : _i7ndyoko.Protocol().deserialize<_iy4wsyyx.Incident>(
              jsonSerialization['incident'],
            ),
      message: jsonSerialization['message'] as String,
      author: jsonSerialization['author'] as String,
      stateAfter: _iwxrgl02.IncidentState.fromJson(
        (jsonSerialization['stateAfter'] as String),
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int incidentId;

  _iy4wsyyx.Incident? incident;

  String message;

  String author;

  _iwxrgl02.IncidentState stateAfter;

  DateTime createdAt;

  /// Returns a shallow copy of this [StatusUpdate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StatusUpdate copyWith({
    int? id,
    int? incidentId,
    _iy4wsyyx.Incident? incident = const _UndefinedStatusUpdate$incident(),
    String? message,
    String? author,
    _iwxrgl02.IncidentState? stateAfter,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StatusUpdate',
      if (id != null) 'id': id,
      'incidentId': incidentId,
      if (incident != null) 'incident': incident?.toJson(),
      'message': message,
      'author': author,
      'stateAfter': stateAfter.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StatusUpdate',
      if (id != null) 'id': id,
      'incidentId': incidentId,
      if (incident != null) 'incident': incident?.toJsonForProtocol(),
      'message': message,
      'author': author,
      'stateAfter': stateAfter.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedStatusUpdate$incident extends _isc.UndefinedSentinel
    implements _iy4wsyyx.Incident {
  const _UndefinedStatusUpdate$incident();
}

class _StatusUpdateImpl extends StatusUpdate {
  _StatusUpdateImpl({
    int? id,
    required int incidentId,
    _iy4wsyyx.Incident? incident,
    required String message,
    required String author,
    required _iwxrgl02.IncidentState stateAfter,
    DateTime? createdAt,
  }) : super._(
         id: id,
         incidentId: incidentId,
         incident: incident,
         message: message,
         author: author,
         stateAfter: stateAfter,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [StatusUpdate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StatusUpdate copyWith({
    Object? id = _Undefined,
    int? incidentId,
    _iy4wsyyx.Incident? incident = const _UndefinedStatusUpdate$incident(),
    String? message,
    String? author,
    _iwxrgl02.IncidentState? stateAfter,
    DateTime? createdAt,
  }) {
    return StatusUpdate(
      id: id is int? ? id : this.id,
      incidentId: incidentId ?? this.incidentId,
      incident: incident is _isc.UndefinedSentinel
          ? this.incident?.copyWith()
          : incident,
      message: message ?? this.message,
      author: author ?? this.author,
      stateAfter: stateAfter ?? this.stateAfter,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
