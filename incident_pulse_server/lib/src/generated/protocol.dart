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
import 'package:incident_pulse_server/src/generated/incident.dart' as _ix5n0svs;
import 'package:incident_pulse_server/src/generated/service.dart' as _i9u6usup;
import 'package:incident_pulse_server/src/generated/status_update.dart'
    as _iky11nqp;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_iy4wsyyx.Incident>,
          _is.getType<_ifp7jacs.IncidentSeverity>,
          _is.getType<_iwxrgl02.IncidentState>,
          _is.getType<_iwxcmrav.PulseEvent>,
          _is.getType<_i70zm44a.Service>,
          _is.getType<_ir2bdarb.ServiceStatus>,
          _is.getType<_ir5941jm.StatusUpdate>,
          _is.getType<_iy4wsyyx.Incident?>,
          _is.getType<_ifp7jacs.IncidentSeverity?>,
          _is.getType<_iwxrgl02.IncidentState?>,
          _is.getType<_iwxcmrav.PulseEvent?>,
          _is.getType<_i70zm44a.Service?>,
          _is.getType<_ir2bdarb.ServiceStatus?>,
          _is.getType<_ir5941jm.StatusUpdate?>,
          _is.getType<List<_ir5941jm.StatusUpdate>>,
          _is.getType<List<_ir5941jm.StatusUpdate>?>,
          _is.getType<List<_iy4wsyyx.Incident>>,
          _is.getType<List<_iy4wsyyx.Incident>?>,
          _is.getType<List<_ix5n0svs.Incident>>,
          _is.getType<List<_i9u6usup.Service>>,
          _is.getType<List<_iky11nqp.StatusUpdate>>,
        ],
        modules: const [_isp.Protocol.new],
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'incident',
      dartName: 'Incident',
      schema: 'public',
      module: 'incident_pulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'serviceId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'summary',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'severity',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:IncidentSeverity',
          columnDefault: '\'sev3\'',
        ),
        _isp.ColumnDefinition(
          name: 'state',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:IncidentState',
          columnDefault: '\'investigating\'',
        ),
        _isp.ColumnDefinition(
          name: 'affectedRegion',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'assignee',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'resolvedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'incident_fk_0',
          columns: ['serviceId'],
          referenceTable: 'service',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'incident_service_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'serviceId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'incident_state_severity_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'state',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'severity',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'incident_started_at_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'startedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'service',
      dartName: 'Service',
      schema: 'public',
      module: 'incident_pulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'slug',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'endpointUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ServiceStatus',
          columnDefault: '\'operational\'',
        ),
        _isp.ColumnDefinition(
          name: 'uptimePercent',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '99.95',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'service_slug_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'slug',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'service_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'status_update',
      dartName: 'StatusUpdate',
      schema: 'public',
      module: 'incident_pulse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'incidentId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'message',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'author',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'stateAfter',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:IncidentState',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'status_update_fk_0',
          columns: ['incidentId'],
          referenceTable: 'incident',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'status_update_incident_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'incidentId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(dynamic data, [Type? t]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_iy4wsyyx.Incident?>()) {
      return (data != null ? _iy4wsyyx.Incident.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ifp7jacs.IncidentSeverity?>()) {
      return (data != null ? _ifp7jacs.IncidentSeverity.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iwxrgl02.IncidentState?>()) {
      return (data != null ? _iwxrgl02.IncidentState.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iwxcmrav.PulseEvent?>()) {
      return (data != null ? _iwxcmrav.PulseEvent.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i70zm44a.Service?>()) {
      return (data != null ? _i70zm44a.Service.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ir2bdarb.ServiceStatus?>()) {
      return (data != null ? _ir2bdarb.ServiceStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ir5941jm.StatusUpdate?>()) {
      return (data != null ? _ir5941jm.StatusUpdate.fromJson(data) : null) as T;
    }
    if (t == List<_ir5941jm.StatusUpdate>) {
      return (data as List)
              .map((e) => deserialize<_ir5941jm.StatusUpdate>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<List<_ir5941jm.StatusUpdate>?>()) {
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
    if (t == _is.getType<List<_iy4wsyyx.Incident>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_iy4wsyyx.Incident>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_ix5n0svs.Incident>) {
      return (data as List)
              .map((e) => deserialize<_ix5n0svs.Incident>(e))
              .toList()
          as T;
    }
    if (t == List<_i9u6usup.Service>) {
      return (data as List)
              .map((e) => deserialize<_i9u6usup.Service>(e))
              .toList()
          as T;
    }
    if (t == List<_iky11nqp.StatusUpdate>) {
      return (data as List)
              .map((e) => deserialize<_iky11nqp.StatusUpdate>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _iy4wsyyx.Incident:
        return _iy4wsyyx.Incident.t;
      case _i70zm44a.Service:
        return _i70zm44a.Service.t;
      case _ir5941jm.StatusUpdate:
        return _ir5941jm.StatusUpdate.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
    try {
      return _isp.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
