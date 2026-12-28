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
import 'service_status.dart' as _ir2bdarb;

abstract class Service
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Service._({
    this.id,
    required this.name,
    required this.slug,
    required this.category,
    this.endpointUrl,
    _ir2bdarb.ServiceStatus? status,
    double? uptimePercent,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.incidents,
  }) : status = status ?? _ir2bdarb.ServiceStatus.operational,
       uptimePercent = uptimePercent ?? 99.95,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Service({
    int? id,
    required String name,
    required String slug,
    required String category,
    String? endpointUrl,
    _ir2bdarb.ServiceStatus? status,
    double? uptimePercent,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<_iy4wsyyx.Incident>? incidents,
  }) = _ServiceImpl;

  factory Service.fromJson(Map<String, dynamic> jsonSerialization) {
    return Service(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      slug: jsonSerialization['slug'] as String,
      category: jsonSerialization['category'] as String,
      endpointUrl: jsonSerialization['endpointUrl'] as String?,
      status: jsonSerialization['status'] == null
          ? null
          : _ir2bdarb.ServiceStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      uptimePercent: (jsonSerialization['uptimePercent'] as num?)?.toDouble(),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
      incidents: jsonSerialization['incidents'] == null
          ? null
          : _i7ndyoko.Protocol().deserialize<List<_iy4wsyyx.Incident>>(
              jsonSerialization['incidents'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String slug;

  String category;

  String? endpointUrl;

  _ir2bdarb.ServiceStatus status;

  double uptimePercent;

  DateTime createdAt;

  DateTime updatedAt;

  List<_iy4wsyyx.Incident>? incidents;

  /// Returns a shallow copy of this [Service]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Service copyWith({
    int? id,
    String? name,
    String? slug,
    String? category,
    String? endpointUrl,
    _ir2bdarb.ServiceStatus? status,
    double? uptimePercent,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<_iy4wsyyx.Incident>? incidents =
        const _isc.$UndefinedList<_iy4wsyyx.Incident>(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Service',
      if (id != null) 'id': id,
      'name': name,
      'slug': slug,
      'category': category,
      if (endpointUrl != null) 'endpointUrl': endpointUrl,
      'status': status.toJson(),
      'uptimePercent': uptimePercent,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (incidents != null)
        'incidents': incidents?.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Service',
      if (id != null) 'id': id,
      'name': name,
      'slug': slug,
      'category': category,
      if (endpointUrl != null) 'endpointUrl': endpointUrl,
      'status': status.toJson(),
      'uptimePercent': uptimePercent,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (incidents != null)
        'incidents': incidents?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ServiceImpl extends Service {
  _ServiceImpl({
    int? id,
    required String name,
    required String slug,
    required String category,
    String? endpointUrl,
    _ir2bdarb.ServiceStatus? status,
    double? uptimePercent,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<_iy4wsyyx.Incident>? incidents,
  }) : super._(
         id: id,
         name: name,
         slug: slug,
         category: category,
         endpointUrl: endpointUrl,
         status: status,
         uptimePercent: uptimePercent,
         createdAt: createdAt,
         updatedAt: updatedAt,
         incidents: incidents,
       );

  /// Returns a shallow copy of this [Service]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Service copyWith({
    Object? id = _Undefined,
    String? name,
    String? slug,
    String? category,
    Object? endpointUrl = _Undefined,
    _ir2bdarb.ServiceStatus? status,
    double? uptimePercent,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<_iy4wsyyx.Incident>? incidents =
        const _isc.$UndefinedList<_iy4wsyyx.Incident>(),
  }) {
    return Service(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      slug: slug ?? this.slug,
      category: category ?? this.category,
      endpointUrl: endpointUrl is String? ? endpointUrl : this.endpointUrl,
      status: status ?? this.status,
      uptimePercent: uptimePercent ?? this.uptimePercent,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      incidents: incidents is _isc.UndefinedSentinel
          ? this.incidents?.map((e0) => e0.copyWith()).toList()
          : incidents,
    );
  }
}
