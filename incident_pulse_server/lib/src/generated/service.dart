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
import 'incident.dart' as _iy4wsyyx;
import 'service_status.dart' as _ir2bdarb;

abstract class Service
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
      incidents: jsonSerialization['incidents'] == null
          ? null
          : _iniyokuh.Protocol().deserialize<List<_iy4wsyyx.Incident>>(
              jsonSerialization['incidents'],
            ),
    );
  }

  static final t = ServiceTable();

  static const db = ServiceRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Service]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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
        const _is.$UndefinedList<_iy4wsyyx.Incident>(),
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

  static ServiceInclude include({_iy4wsyyx.IncidentIncludeList? incidents}) {
    return ServiceInclude._(incidents: incidents);
  }

  static ServiceIncludeList includeList({
    _is.WhereExpressionBuilder<ServiceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ServiceTable>? orderBy,
    _is.OrderByListBuilder<ServiceTable>? orderByList,
    ServiceInclude? include,
  }) {
    return ServiceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Service.t),
      orderByList: orderByList?.call(Service.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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
        const _is.$UndefinedList<_iy4wsyyx.Incident>(),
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
      incidents: incidents is _is.UndefinedSentinel
          ? this.incidents?.map((e0) => e0.copyWith()).toList()
          : incidents,
    );
  }
}

class ServiceUpdateTable extends _is.UpdateTable<ServiceTable> {
  ServiceUpdateTable(super.table);

  _is.ColumnValue<String, String> name(String value) =>
      _is.ColumnValue(table.name, value);

  _is.ColumnValue<String, String> slug(String value) =>
      _is.ColumnValue(table.slug, value);

  _is.ColumnValue<String, String> category(String value) =>
      _is.ColumnValue(table.category, value);

  _is.ColumnValue<String, String> endpointUrl(String? value) =>
      _is.ColumnValue(table.endpointUrl, value);

  _is.ColumnValue<_ir2bdarb.ServiceStatus, _ir2bdarb.ServiceStatus> status(
    _ir2bdarb.ServiceStatus value,
  ) => _is.ColumnValue(table.status, value);

  _is.ColumnValue<double, double> uptimePercent(double value) =>
      _is.ColumnValue(table.uptimePercent, value);

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(table.createdAt, value);

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(table.updatedAt, value);
}

class ServiceTable extends _is.Table<int?> {
  ServiceTable({super.tableRelation}) : super(tableName: 'service') {
    updateTable = ServiceUpdateTable(this);
    name = _is.ColumnString('name', this);
    slug = _is.ColumnString('slug', this);
    category = _is.ColumnString('category', this);
    endpointUrl = _is.ColumnString('endpointUrl', this);
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    uptimePercent = _is.ColumnDouble('uptimePercent', this, hasDefault: true);
    createdAt = _is.ColumnDateTime('createdAt', this, hasDefault: true);
    updatedAt = _is.ColumnDateTime('updatedAt', this, hasDefault: true);
  }

  late final ServiceUpdateTable updateTable;

  late final _is.ColumnString name;

  late final _is.ColumnString slug;

  late final _is.ColumnString category;

  late final _is.ColumnString endpointUrl;

  late final _is.ColumnEnum<_ir2bdarb.ServiceStatus> status;

  late final _is.ColumnDouble uptimePercent;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _iy4wsyyx.IncidentTable? ___incidents;

  _is.ManyRelation<_iy4wsyyx.IncidentTable>? _incidents;

  _iy4wsyyx.IncidentTable get __incidents {
    if (___incidents != null) return ___incidents!;
    ___incidents = _is.createRelationTable(
      relationFieldName: '__incidents',
      field: Service.t.id,
      foreignField: _iy4wsyyx.Incident.t.serviceId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iy4wsyyx.IncidentTable(tableRelation: foreignTableRelation),
    );
    return ___incidents!;
  }

  _is.ManyRelation<_iy4wsyyx.IncidentTable> get incidents {
    if (_incidents != null) return _incidents!;
    var relationTable = _is.createRelationTable(
      relationFieldName: 'incidents',
      field: Service.t.id,
      foreignField: _iy4wsyyx.Incident.t.serviceId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iy4wsyyx.IncidentTable(tableRelation: foreignTableRelation),
    );
    _incidents = _is.ManyRelation<_iy4wsyyx.IncidentTable>(
      tableWithRelations: relationTable,
      table: _iy4wsyyx.IncidentTable(
        tableRelation: relationTable.tableRelation!.lastRelation,
      ),
    );
    return _incidents!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    name,
    slug,
    category,
    endpointUrl,
    status,
    uptimePercent,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'incidents') {
      return __incidents;
    }
    return null;
  }
}

class ServiceInclude extends _is.IncludeObject {
  ServiceInclude._({_iy4wsyyx.IncidentIncludeList? incidents}) {
    _incidents = incidents;
  }

  _iy4wsyyx.IncidentIncludeList? _incidents;

  @override
  Map<String, _is.Include?> get includes => {'incidents': _incidents};

  @override
  _is.Table<int?> get table => Service.t;
}

class ServiceIncludeList extends _is.IncludeList {
  ServiceIncludeList._({
    _is.WhereExpressionBuilder<ServiceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Service.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Service.t;
}

class ServiceRepository {
  const ServiceRepository._();

  final attach = const ServiceAttachRepository._();

  final attachRow = const ServiceAttachRowRepository._();

  /// Returns a list of [Service]s matching the given query parameters.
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
  Future<List<Service>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ServiceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ServiceTable>? orderBy,
    _is.OrderByListBuilder<ServiceTable>? orderByList,
    _is.Transaction? transaction,
    ServiceInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Service>(
      where: where?.call(Service.t),
      orderBy: orderBy?.call(Service.t),
      orderByList: orderByList?.call(Service.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Service]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Service.t`.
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
  _ida.Stream<List<Service>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ServiceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ServiceTable>? orderBy,
    _is.OrderByListBuilder<ServiceTable>? orderByList,
    ServiceInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Service>(
      where: where?.call(Service.t),
      orderBy: orderBy?.call(Service.t),
      orderByList: orderByList?.call(Service.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Service] matching the given query parameters.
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
  Future<Service?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ServiceTable>? where,
    int? offset,
    _is.OrderByBuilder<ServiceTable>? orderBy,
    _is.OrderByListBuilder<ServiceTable>? orderByList,
    _is.Transaction? transaction,
    ServiceInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Service>(
      where: where?.call(Service.t),
      orderBy: orderBy?.call(Service.t),
      orderByList: orderByList?.call(Service.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Service] by its [id] or null if no such row exists.
  Future<Service?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    ServiceInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Service>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Service]s in the list and returns the inserted rows.
  ///
  /// The returned [Service]s will have their `id` fields set.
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
  Future<List<Service>> insert(
    _is.DatabaseSession session,
    List<Service> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Service>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Service] and returns the inserted row.
  ///
  /// The returned [Service] will have its `id` field set.
  Future<Service> insertRow(
    _is.DatabaseSession session,
    Service row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Service>(row, transaction: transaction);
  }

  /// Upserts all [Service]s in the list and returns the resulting rows.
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
  /// The returned [Service]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Service>> upsert(
    _is.DatabaseSession session,
    List<Service> rows, {
    required _is.ColumnSelections<ServiceTable> conflictColumns,
    _is.ColumnSelections<ServiceTable>? updateColumns,
    _is.WhereExpressionBuilder<ServiceTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Service>(
      rows,
      conflictColumns: conflictColumns(Service.t),
      updateColumns: updateColumns?.call(Service.t),
      updateWhere: updateWhere?.call(Service.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Service] and returns the resulting row.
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
  /// The returned [Service] will have its `id` field set.
  Future<Service?> upsertRow(
    _is.DatabaseSession session,
    Service row, {
    required _is.ColumnSelections<ServiceTable> conflictColumns,
    _is.ColumnSelections<ServiceTable>? updateColumns,
    _is.WhereExpressionBuilder<ServiceTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Service>(
      row,
      conflictColumns: conflictColumns(Service.t),
      updateColumns: updateColumns?.call(Service.t),
      updateWhere: updateWhere?.call(Service.t),
      transaction: transaction,
    );
  }

  /// Updates all [Service]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Service>> update(
    _is.DatabaseSession session,
    List<Service> rows, {
    _is.ColumnSelections<ServiceTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Service>(
      rows,
      columns: columns?.call(Service.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Service]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Service> updateRow(
    _is.DatabaseSession session,
    Service row, {
    _is.ColumnSelections<ServiceTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Service>(
      row,
      columns: columns?.call(Service.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Service] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Service?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ServiceUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Service>(
      id,
      columnValues: columnValues(Service.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Service]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Service>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ServiceUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ServiceTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ServiceTable>? orderBy,
    _is.OrderByListBuilder<ServiceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Service>(
      columnValues: columnValues(Service.t.updateTable),
      where: where(Service.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Service.t),
      orderByList: orderByList?.call(Service.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Service]s in the list and returns the deleted rows.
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
  Future<List<Service>> delete(
    _is.DatabaseSession session,
    List<Service> rows, {
    _is.OrderByBuilder<ServiceTable>? orderBy,
    _is.OrderByListBuilder<ServiceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Service>(
      rows,
      orderBy: orderBy?.call(Service.t),
      orderByList: orderByList?.call(Service.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Service].
  Future<Service> deleteRow(
    _is.DatabaseSession session,
    Service row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Service>(row, transaction: transaction);
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Service>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ServiceTable> where,
    _is.OrderByBuilder<ServiceTable>? orderBy,
    _is.OrderByListBuilder<ServiceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Service>(
      where: where(Service.t),
      orderBy: orderBy?.call(Service.t),
      orderByList: orderByList?.call(Service.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ServiceTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Service>(
      where: where?.call(Service.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Service] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ServiceTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Service>(
      where: where(Service.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ServiceAttachRepository {
  const ServiceAttachRepository._();

  /// Creates a relation between this [Service] and the given [Incident]s
  /// by setting each [Incident]'s foreign key `serviceId` to refer to this [Service].
  Future<void> incidents(
    _is.DatabaseSession session,
    Service service,
    List<_iy4wsyyx.Incident> incident, {
    _is.Transaction? transaction,
  }) async {
    if (incident.any((e) => e.id == null)) {
      throw ArgumentError.notNull('incident.id');
    }
    if (service.id == null) {
      throw ArgumentError.notNull('service.id');
    }

    var $incident = incident
        .map((e) => e.copyWith(serviceId: service.id))
        .toList();
    await session.db.update<_iy4wsyyx.Incident>(
      $incident,
      columns: [_iy4wsyyx.Incident.t.serviceId],
      transaction: transaction,
    );
  }
}

class ServiceAttachRowRepository {
  const ServiceAttachRowRepository._();

  /// Creates a relation between this [Service] and the given [Incident]
  /// by setting the [Incident]'s foreign key `serviceId` to refer to this [Service].
  Future<void> incidents(
    _is.DatabaseSession session,
    Service service,
    _iy4wsyyx.Incident incident, {
    _is.Transaction? transaction,
  }) async {
    if (incident.id == null) {
      throw ArgumentError.notNull('incident.id');
    }
    if (service.id == null) {
      throw ArgumentError.notNull('service.id');
    }

    var $incident = incident.copyWith(serviceId: service.id);
    await session.db.updateRow<_iy4wsyyx.Incident>(
      $incident,
      columns: [_iy4wsyyx.Incident.t.serviceId],
      transaction: transaction,
    );
  }
}
