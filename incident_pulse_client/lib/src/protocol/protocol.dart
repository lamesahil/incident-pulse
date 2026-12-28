/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:incident_pulse_client/src/protocol/incident.dart' as _ii2a5p2r;
import 'package:incident_pulse_client/src/protocol/service.dart' as _icu7ot0t;
import 'package:incident_pulse_client/src/protocol/status_update.dart'
    as _id9y3drs;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'incident.dart' as _iy4wsyyx;
import 'incident_severity.dart' as _ifp7jacs;
import 'incident_state.dart' as _iwxrgl02;
import 'pulse_event.dart' as _iwxcmrav;
import 'service.dart' as _i70zm44a;
import 'service_status.dart' as _ir2bdarb;
import 'status_update.dart' as _ir5941jm;
export 'incident.dart';
export 'incident_severity.dart';
export 'incident_state.dart';
export 'pulse_event.dart';
export 'service.dart';
export 'service_status.dart';
export 'status_update.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_iy4wsyyx.Incident>,
          _isc.getType<_ifp7jacs.IncidentSeverity>,
          _isc.getType<_iwxrgl02.IncidentState>,
          _isc.getType<_iwxcmrav.PulseEvent>,
          _isc.getType<_i70zm44a.Service>,
          _isc.getType<_ir2bdarb.ServiceStatus>,
          _isc.getType<_ir5941jm.StatusUpdate>,
          _isc.getType<_iy4wsyyx.Incident?>,
          _isc.getType<_ifp7jacs.IncidentSeverity?>,
          _isc.getType<_iwxrgl02.IncidentState?>,
          _isc.getType<_iwxcmrav.PulseEvent?>,
          _isc.getType<_i70zm44a.Service?>,
          _isc.getType<_ir2bdarb.ServiceStatus?>,
          _isc.getType<_ir5941jm.StatusUpdate?>,
          _isc.getType<List<_ir5941jm.StatusUpdate>>,
          _isc.getType<List<_ir5941jm.StatusUpdate>?>,
          _isc.getType<List<_iy4wsyyx.Incident>>,
          _isc.getType<List<_iy4wsyyx.Incident>?>,
          _isc.getType<List<_ii2a5p2r.Incident>>,
          _isc.getType<List<_icu7ot0t.Service>>,
          _isc.getType<List<_id9y3drs.StatusUpdate>>,
        ],
        modules: const [],
        classNames: const [
          'Incident',
          'IncidentSeverity',
          'IncidentState',
          'PulseEvent',
          'Service',
          'ServiceStatus',
          'StatusUpdate',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(dynamic data, [Type? t]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _iy4wsyyx.Incident) {
      return _iy4wsyyx.Incident.fromJson(data) as T;
    }
    if (t == _ifp7jacs.IncidentSeverity) {
      return _ifp7jacs.IncidentSeverity.fromJson(data) as T;
    }
    if (t == _iwxrgl02.IncidentState) {
      return _iwxrgl02.IncidentState.fromJson(data) as T;
    }
    if (t == _iwxcmrav.PulseEvent) {
      return _iwxcmrav.PulseEvent.fromJson(data) as T;
    }
    if (t == _i70zm44a.Service) {
      return _i70zm44a.Service.fromJson(data) as T;
    }
    if (t == _ir2bdarb.ServiceStatus) {
      return _ir2bdarb.ServiceStatus.fromJson(data) as T;
    }
    if (t == _ir5941jm.StatusUpdate) {
      return _ir5941jm.StatusUpdate.fromJson(data) as T;
    }
    if (t == _isc.getType<_iy4wsyyx.Incident?>()) {
      return (data != null ? _iy4wsyyx.Incident.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ifp7jacs.IncidentSeverity?>()) {
      return (data != null ? _ifp7jacs.IncidentSeverity.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iwxrgl02.IncidentState?>()) {
      return (data != null ? _iwxrgl02.IncidentState.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iwxcmrav.PulseEvent?>()) {
      return (data != null ? _iwxcmrav.PulseEvent.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i70zm44a.Service?>()) {
      return (data != null ? _i70zm44a.Service.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir2bdarb.ServiceStatus?>()) {
      return (data != null ? _ir2bdarb.ServiceStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ir5941jm.StatusUpdate?>()) {
      return (data != null ? _ir5941jm.StatusUpdate.fromJson(data) : null) as T;
    }
    if (t == List<_ir5941jm.StatusUpdate>) {
      return (data as List)
              .map((e) => deserialize<_ir5941jm.StatusUpdate>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_ir5941jm.StatusUpdate>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_ir5941jm.StatusUpdate>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_iy4wsyyx.Incident>) {
      return (data as List)
              .map((e) => deserialize<_iy4wsyyx.Incident>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_iy4wsyyx.Incident>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_iy4wsyyx.Incident>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_ii2a5p2r.Incident>) {
      return (data as List)
              .map((e) => deserialize<_ii2a5p2r.Incident>(e))
              .toList()
          as T;
    }
    if (t == List<_icu7ot0t.Service>) {
      return (data as List)
              .map((e) => deserialize<_icu7ot0t.Service>(e))
              .toList()
          as T;
    }
    if (t == List<_id9y3drs.StatusUpdate>) {
      return (data as List)
              .map((e) => deserialize<_id9y3drs.StatusUpdate>(e))
              .toList()
          as T;
    }
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iy4wsyyx.Incident => 'Incident',
      _ifp7jacs.IncidentSeverity => 'IncidentSeverity',
      _iwxrgl02.IncidentState => 'IncidentState',
      _iwxcmrav.PulseEvent => 'PulseEvent',
      _i70zm44a.Service => 'Service',
      _ir2bdarb.ServiceStatus => 'ServiceStatus',
      _ir5941jm.StatusUpdate => 'StatusUpdate',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'incident_pulse.',
        '',
      );
    }

    switch (data) {
      case _iy4wsyyx.Incident():
        return 'Incident';
      case _ifp7jacs.IncidentSeverity():
        return 'IncidentSeverity';
      case _iwxrgl02.IncidentState():
        return 'IncidentState';
      case _iwxcmrav.PulseEvent():
        return 'PulseEvent';
      case _i70zm44a.Service():
        return 'Service';
      case _ir2bdarb.ServiceStatus():
        return 'ServiceStatus';
      case _ir5941jm.StatusUpdate():
        return 'StatusUpdate';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Incident') {
      return deserialize<_iy4wsyyx.Incident>(data['data']);
    }
    if (dataClassName == 'IncidentSeverity') {
      return deserialize<_ifp7jacs.IncidentSeverity>(data['data']);
    }
    if (dataClassName == 'IncidentState') {
      return deserialize<_iwxrgl02.IncidentState>(data['data']);
    }
    if (dataClassName == 'PulseEvent') {
      return deserialize<_iwxcmrav.PulseEvent>(data['data']);
    }
    if (dataClassName == 'Service') {
      return deserialize<_i70zm44a.Service>(data['data']);
    }
    if (dataClassName == 'ServiceStatus') {
      return deserialize<_ir2bdarb.ServiceStatus>(data['data']);
    }
    if (dataClassName == 'StatusUpdate') {
      return deserialize<_ir5941jm.StatusUpdate>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  @override
  String getModuleName() => 'incident_pulse';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
