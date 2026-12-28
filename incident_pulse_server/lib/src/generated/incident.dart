/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:incident_pulse_server/src/generated/protocol.dart' as _iniyokuh;
import 'package:serverpod/serverpod.dart' as _is;
import 'incident_severity.dart' as _ifp7jacs;
import 'incident_state.dart' as _iwxrgl02;
import 'service.dart' as _i70zm44a;
import 'status_update.dart' as _ir5941jm;

abstract class Incident
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _iniyokuh.Protocol().deserialize<_i70zm44a.Service>(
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
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['resolvedAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
      updates: jsonSerialization['updates'] == null
          ? null
          : _iniyokuh.Protocol().deserialize<List<_ir5941jm.StatusUpdate>>(
              jsonSerialization['updates'],
            ),
    );
  }

  static final t = IncidentTable();

  static const db = IncidentRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Incident]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
    DateTime? updatedAt,
    List<_ir5941jm.StatusUpdate>? updates =
        const _is.$UndefinedList<_ir5941jm.StatusUpdate>(),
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

  static IncidentInclude include({
    _i70zm44a.ServiceInclude? service,
    _ir5941jm.StatusUpdateIncludeList? updates,
  }) {
    return IncidentInclude._(service: service, updates: updates);
  }

  static IncidentIncludeList includeList({
    _is.WhereExpressionBuilder<IncidentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IncidentTable>? orderBy,
    _is.OrderByListBuilder<IncidentTable>? orderByList,
    IncidentInclude? include,
  }) {
    return IncidentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Incident.t),
      orderByList: orderByList?.call(Incident.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedIncident$service extends _is.UndefinedSentinel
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
  @_is.useResult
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
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
    DateTime? updatedAt,
    List<_ir5941jm.StatusUpdate>? updates =
        const _is.$UndefinedList<_ir5941jm.StatusUpdate>(),
  }) {
    return Incident(
      id: id is int? ? id : this.id,
      serviceId: serviceId ?? this.serviceId,
      service: service is _is.UndefinedSentinel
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
      resolvedAt: resolvedAt is _is.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      updates: updates is _is.UndefinedSentinel
          ? this.updates?.map((e0) => e0.copyWith()).toList()
          : updates,
    );
  }
}

class IncidentUpdateTable extends _is.UpdateTable<IncidentTable> {
  IncidentUpdateTable(super.table);

  _is.ColumnValue<int, int> serviceId(int value) =>
      _is.ColumnValue(table.serviceId, value);

  _is.ColumnValue<String, String> title(String value) =>
      _is.ColumnValue(table.title, value);

  _is.ColumnValue<String, String> summary(String value) =>
      _is.ColumnValue(table.summary, value);

  _is.ColumnValue<_ifp7jacs.IncidentSeverity, _ifp7jacs.IncidentSeverity>
  severity(_ifp7jacs.IncidentSeverity value) =>
      _is.ColumnValue(table.severity, value);

  _is.ColumnValue<_iwxrgl02.IncidentState, _iwxrgl02.IncidentState> state(
    _iwxrgl02.IncidentState value,
  ) => _is.ColumnValue(table.state, value);

  _is.ColumnValue<String, String> affectedRegion(String? value) =>
      _is.ColumnValue(table.affectedRegion, value);

  _is.ColumnValue<String, String> assignee(String? value) =>
      _is.ColumnValue(table.assignee, value);

  _is.ColumnValue<DateTime, DateTime> startedAt(DateTime value) =>
      _is.ColumnValue(table.startedAt, value);

  _is.ColumnValue<DateTime, DateTime> resolvedAt(DateTime? value) =>
      _is.ColumnValue(table.resolvedAt, value);

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(table.updatedAt, value);
}

class IncidentTable extends _is.Table<int?> {
  IncidentTable({super.tableRelation}) : super(tableName: 'incident') {
    updateTable = IncidentUpdateTable(this);
    serviceId = _is.ColumnInt('serviceId', this);
    title = _is.ColumnString('title', this);
    summary = _is.ColumnString('summary', this);
    severity = _is.ColumnEnum(
      'severity',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    state = _is.ColumnEnum(
      'state',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    affectedRegion = _is.ColumnString('affectedRegion', this);
    assignee = _is.ColumnString('assignee', this);
    startedAt = _is.ColumnDateTime('startedAt', this, hasDefault: true);
    resolvedAt = _is.ColumnDateTime('resolvedAt', this);
    updatedAt = _is.ColumnDateTime('updatedAt', this, hasDefault: true);
  }

  late final IncidentUpdateTable updateTable;

  late final _is.ColumnInt serviceId;

  _i70zm44a.ServiceTable? _service;

  late final _is.ColumnString title;

  late final _is.ColumnString summary;

  late final _is.ColumnEnum<_ifp7jacs.IncidentSeverity> severity;

  late final _is.ColumnEnum<_iwxrgl02.IncidentState> state;

  late final _is.ColumnString affectedRegion;

  late final _is.ColumnString assignee;

  late final _is.ColumnDateTime startedAt;

  late final _is.ColumnDateTime resolvedAt;

  late final _is.ColumnDateTime updatedAt;

  _ir5941jm.StatusUpdateTable? ___updates;

  _is.ManyRelation<_ir5941jm.StatusUpdateTable>? _updates;

  _i70zm44a.ServiceTable get service {
    if (_service != null) return _service!;
    _service = _is.createRelationTable(
      relationFieldName: 'service',
      field: Incident.t.serviceId,
      foreignField: _i70zm44a.Service.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i70zm44a.ServiceTable(tableRelation: foreignTableRelation),
    );
    return _service!;
  }

  _ir5941jm.StatusUpdateTable get __updates {
    if (___updates != null) return ___updates!;
    ___updates = _is.createRelationTable(
      relationFieldName: '__updates',
      field: Incident.t.id,
      foreignField: _ir5941jm.StatusUpdate.t.incidentId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ir5941jm.StatusUpdateTable(tableRelation: foreignTableRelation),
    );
    return ___updates!;
  }

  _is.ManyRelation<_ir5941jm.StatusUpdateTable> get updates {
    if (_updates != null) return _updates!;
    var relationTable = _is.createRelationTable(
      relationFieldName: 'updates',
      field: Incident.t.id,
      foreignField: _ir5941jm.StatusUpdate.t.incidentId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ir5941jm.StatusUpdateTable(tableRelation: foreignTableRelation),
    );
    _updates = _is.ManyRelation<_ir5941jm.StatusUpdateTable>(
      tableWithRelations: relationTable,
      table: _ir5941jm.StatusUpdateTable(
        tableRelation: relationTable.tableRelation!.lastRelation,
      ),
    );
    return _updates!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    serviceId,
    title,
    summary,
    severity,
    state,
    affectedRegion,
    assignee,
    startedAt,
    resolvedAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'service') {
      return service;
    }
    if (relationField == 'updates') {
      return __updates;
    }
    return null;
  }
}

class IncidentInclude extends _is.IncludeObject {
  IncidentInclude._({
    _i70zm44a.ServiceInclude? service,
    _ir5941jm.StatusUpdateIncludeList? updates,
  }) {
    _service = service;
    _updates = updates;
  }

  _i70zm44a.ServiceInclude? _service;

  _ir5941jm.StatusUpdateIncludeList? _updates;

  @override
  Map<String, _is.Include?> get includes => {
    'service': _service,
    'updates': _updates,
  };

  @override
  _is.Table<int?> get table => Incident.t;
}

class IncidentIncludeList extends _is.IncludeList {
  IncidentIncludeList._({
    _is.WhereExpressionBuilder<IncidentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Incident.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Incident.t;
}

class IncidentRepository {
  const IncidentRepository._();

  final attach = const IncidentAttachRepository._();

  final attachRow = const IncidentAttachRowRepository._();

  /// Returns a list of [Incident]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Incident>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IncidentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IncidentTable>? orderBy,
    _is.OrderByListBuilder<IncidentTable>? orderByList,
    _is.Transaction? transaction,
    IncidentInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Incident>(
      where: where?.call(Incident.t),
      orderBy: orderBy?.call(Incident.t),
      orderByList: orderByList?.call(Incident.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Incident]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `Incident.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<Incident>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IncidentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IncidentTable>? orderBy,
    _is.OrderByListBuilder<IncidentTable>? orderByList,
    IncidentInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Incident>(
      where: where?.call(Incident.t),
      orderBy: orderBy?.call(Incident.t),
      orderByList: orderByList?.call(Incident.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Incident] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Incident?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IncidentTable>? where,
    int? offset,
    _is.OrderByBuilder<IncidentTable>? orderBy,
    _is.OrderByListBuilder<IncidentTable>? orderByList,
    _is.Transaction? transaction,
    IncidentInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Incident>(
      where: where?.call(Incident.t),
      orderBy: orderBy?.call(Incident.t),
      orderByList: orderByList?.call(Incident.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Incident] by its [id] or null if no such row exists.
  Future<Incident?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    IncidentInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Incident>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Incident]s in the list and returns the inserted rows.
  ///
  /// The returned [Incident]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Incident>> insert(
    _is.DatabaseSession session,
    List<Incident> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Incident>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Incident] and returns the inserted row.
  ///
  /// The returned [Incident] will have its `id` field set.
  Future<Incident> insertRow(
    _is.DatabaseSession session,
    Incident row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Incident>(row, transaction: transaction);
  }

  /// Upserts all [Incident]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [Incident]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Incident>> upsert(
    _is.DatabaseSession session,
    List<Incident> rows, {
    required _is.ColumnSelections<IncidentTable> conflictColumns,
    _is.ColumnSelections<IncidentTable>? updateColumns,
    _is.WhereExpressionBuilder<IncidentTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Incident>(
      rows,
      conflictColumns: conflictColumns(Incident.t),
      updateColumns: updateColumns?.call(Incident.t),
      updateWhere: updateWhere?.call(Incident.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Incident] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [Incident] will have its `id` field set.
  Future<Incident?> upsertRow(
    _is.DatabaseSession session,
    Incident row, {
    required _is.ColumnSelections<IncidentTable> conflictColumns,
    _is.ColumnSelections<IncidentTable>? updateColumns,
    _is.WhereExpressionBuilder<IncidentTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Incident>(
      row,
      conflictColumns: conflictColumns(Incident.t),
      updateColumns: updateColumns?.call(Incident.t),
      updateWhere: updateWhere?.call(Incident.t),
      transaction: transaction,
    );
  }

  /// Updates all [Incident]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Incident>> update(
    _is.DatabaseSession session,
    List<Incident> rows, {
    _is.ColumnSelections<IncidentTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Incident>(
      rows,
      columns: columns?.call(Incident.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Incident]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Incident> updateRow(
    _is.DatabaseSession session,
    Incident row, {
    _is.ColumnSelections<IncidentTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Incident>(
      row,
      columns: columns?.call(Incident.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Incident] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Incident?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<IncidentUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Incident>(
      id,
      columnValues: columnValues(Incident.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Incident]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Incident>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<IncidentUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<IncidentTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<IncidentTable>? orderBy,
    _is.OrderByListBuilder<IncidentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Incident>(
      columnValues: columnValues(Incident.t.updateTable),
      where: where(Incident.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Incident.t),
      orderByList: orderByList?.call(Incident.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Incident]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Incident>> delete(
    _is.DatabaseSession session,
    List<Incident> rows, {
    _is.OrderByBuilder<IncidentTable>? orderBy,
    _is.OrderByListBuilder<IncidentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Incident>(
      rows,
      orderBy: orderBy?.call(Incident.t),
      orderByList: orderByList?.call(Incident.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Incident].
  Future<Incident> deleteRow(
    _is.DatabaseSession session,
    Incident row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Incident>(row, transaction: transaction);
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Incident>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<IncidentTable> where,
    _is.OrderByBuilder<IncidentTable>? orderBy,
    _is.OrderByListBuilder<IncidentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Incident>(
      where: where(Incident.t),
      orderBy: orderBy?.call(Incident.t),
      orderByList: orderByList?.call(Incident.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<IncidentTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Incident>(
      where: where?.call(Incident.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Incident] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<IncidentTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Incident>(
      where: where(Incident.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class IncidentAttachRepository {
  const IncidentAttachRepository._();

  /// Creates a relation between this [Incident] and the given [StatusUpdate]s
  /// by setting each [StatusUpdate]'s foreign key `incidentId` to refer to this [Incident].
  Future<void> updates(
    _is.DatabaseSession session,
    Incident incident,
    List<_ir5941jm.StatusUpdate> statusUpdate, {
    _is.Transaction? transaction,
  }) async {
    if (statusUpdate.any((e) => e.id == null)) {
      throw ArgumentError.notNull('statusUpdate.id');
    }
    if (incident.id == null) {
      throw ArgumentError.notNull('incident.id');
    }

    var $statusUpdate = statusUpdate
        .map((e) => e.copyWith(incidentId: incident.id))
        .toList();
    await session.db.update<_ir5941jm.StatusUpdate>(
      $statusUpdate,
      columns: [_ir5941jm.StatusUpdate.t.incidentId],
      transaction: transaction,
    );
  }
}

class IncidentAttachRowRepository {
  const IncidentAttachRowRepository._();

  /// Creates a relation between the given [Incident] and [Service]
  /// by setting the [Incident]'s foreign key `serviceId` to refer to the [Service].
  Future<void> service(
    _is.DatabaseSession session,
    Incident incident,
    _i70zm44a.Service service, {
    _is.Transaction? transaction,
  }) async {
    if (incident.id == null) {
      throw ArgumentError.notNull('incident.id');
    }
    if (service.id == null) {
      throw ArgumentError.notNull('service.id');
    }

    var $incident = incident.copyWith(serviceId: service.id);
    await session.db.updateRow<Incident>(
      $incident,
      columns: [Incident.t.serviceId],
      transaction: transaction,
    );
  }

  /// Creates a relation between this [Incident] and the given [StatusUpdate]
  /// by setting the [StatusUpdate]'s foreign key `incidentId` to refer to this [Incident].
  Future<void> updates(
    _is.DatabaseSession session,
    Incident incident,
    _ir5941jm.StatusUpdate statusUpdate, {
    _is.Transaction? transaction,
  }) async {
    if (statusUpdate.id == null) {
      throw ArgumentError.notNull('statusUpdate.id');
    }
    if (incident.id == null) {
      throw ArgumentError.notNull('incident.id');
    }

    var $statusUpdate = statusUpdate.copyWith(incidentId: incident.id);
    await session.db.updateRow<_ir5941jm.StatusUpdate>(
      $statusUpdate,
      columns: [_ir5941jm.StatusUpdate.t.incidentId],
      transaction: transaction,
    );
  }
}
