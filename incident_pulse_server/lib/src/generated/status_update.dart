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
import 'incident_state.dart' as _iwxrgl02;

abstract class StatusUpdate
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _iniyokuh.Protocol().deserialize<_iy4wsyyx.Incident>(
              jsonSerialization['incident'],
            ),
      message: jsonSerialization['message'] as String,
      author: jsonSerialization['author'] as String,
      stateAfter: _iwxrgl02.IncidentState.fromJson(
        (jsonSerialization['stateAfter'] as String),
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = StatusUpdateTable();

  static const db = StatusUpdateRepository._();

  @override
  int? id;

  int incidentId;

  _iy4wsyyx.Incident? incident;

  String message;

  String author;

  _iwxrgl02.IncidentState stateAfter;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [StatusUpdate]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static StatusUpdateInclude include({_iy4wsyyx.IncidentInclude? incident}) {
    return StatusUpdateInclude._(incident: incident);
  }

  static StatusUpdateIncludeList includeList({
    _is.WhereExpressionBuilder<StatusUpdateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StatusUpdateTable>? orderBy,
    _is.OrderByListBuilder<StatusUpdateTable>? orderByList,
    StatusUpdateInclude? include,
  }) {
    return StatusUpdateIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StatusUpdate.t),
      orderByList: orderByList?.call(StatusUpdate.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedStatusUpdate$incident extends _is.UndefinedSentinel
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
  @_is.useResult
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
      incident: incident is _is.UndefinedSentinel
          ? this.incident?.copyWith()
          : incident,
      message: message ?? this.message,
      author: author ?? this.author,
      stateAfter: stateAfter ?? this.stateAfter,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class StatusUpdateUpdateTable extends _is.UpdateTable<StatusUpdateTable> {
  StatusUpdateUpdateTable(super.table);

  _is.ColumnValue<int, int> incidentId(int value) =>
      _is.ColumnValue(table.incidentId, value);

  _is.ColumnValue<String, String> message(String value) =>
      _is.ColumnValue(table.message, value);

  _is.ColumnValue<String, String> author(String value) =>
      _is.ColumnValue(table.author, value);

  _is.ColumnValue<_iwxrgl02.IncidentState, _iwxrgl02.IncidentState> stateAfter(
    _iwxrgl02.IncidentState value,
  ) => _is.ColumnValue(table.stateAfter, value);

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(table.createdAt, value);
}

class StatusUpdateTable extends _is.Table<int?> {
  StatusUpdateTable({super.tableRelation}) : super(tableName: 'status_update') {
    updateTable = StatusUpdateUpdateTable(this);
    incidentId = _is.ColumnInt('incidentId', this);
    message = _is.ColumnString('message', this);
    author = _is.ColumnString('author', this);
    stateAfter = _is.ColumnEnum(
      'stateAfter',
      this,
      _is.EnumSerialization.byName,
    );
    createdAt = _is.ColumnDateTime('createdAt', this, hasDefault: true);
  }

  late final StatusUpdateUpdateTable updateTable;

  late final _is.ColumnInt incidentId;

  _iy4wsyyx.IncidentTable? _incident;

  late final _is.ColumnString message;

  late final _is.ColumnString author;

  late final _is.ColumnEnum<_iwxrgl02.IncidentState> stateAfter;

  late final _is.ColumnDateTime createdAt;

  _iy4wsyyx.IncidentTable get incident {
    if (_incident != null) return _incident!;
    _incident = _is.createRelationTable(
      relationFieldName: 'incident',
      field: StatusUpdate.t.incidentId,
      foreignField: _iy4wsyyx.Incident.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iy4wsyyx.IncidentTable(tableRelation: foreignTableRelation),
    );
    return _incident!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    incidentId,
    message,
    author,
    stateAfter,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'incident') {
      return incident;
    }
    return null;
  }
}

class StatusUpdateInclude extends _is.IncludeObject {
  StatusUpdateInclude._({_iy4wsyyx.IncidentInclude? incident}) {
    _incident = incident;
  }

  _iy4wsyyx.IncidentInclude? _incident;

  @override
  Map<String, _is.Include?> get includes => {'incident': _incident};

  @override
  _is.Table<int?> get table => StatusUpdate.t;
}

class StatusUpdateIncludeList extends _is.IncludeList {
  StatusUpdateIncludeList._({
    _is.WhereExpressionBuilder<StatusUpdateTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StatusUpdate.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => StatusUpdate.t;
}

class StatusUpdateRepository {
  const StatusUpdateRepository._();

  final attachRow = const StatusUpdateAttachRowRepository._();

  /// Returns a list of [StatusUpdate]s matching the given query parameters.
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
  Future<List<StatusUpdate>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StatusUpdateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StatusUpdateTable>? orderBy,
    _is.OrderByListBuilder<StatusUpdateTable>? orderByList,
    _is.Transaction? transaction,
    StatusUpdateInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<StatusUpdate>(
      where: where?.call(StatusUpdate.t),
      orderBy: orderBy?.call(StatusUpdate.t),
      orderByList: orderByList?.call(StatusUpdate.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [StatusUpdate]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `StatusUpdate.t`.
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
  _ida.Stream<List<StatusUpdate>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StatusUpdateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StatusUpdateTable>? orderBy,
    _is.OrderByListBuilder<StatusUpdateTable>? orderByList,
    StatusUpdateInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<StatusUpdate>(
      where: where?.call(StatusUpdate.t),
      orderBy: orderBy?.call(StatusUpdate.t),
      orderByList: orderByList?.call(StatusUpdate.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [StatusUpdate] matching the given query parameters.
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
  Future<StatusUpdate?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StatusUpdateTable>? where,
    int? offset,
    _is.OrderByBuilder<StatusUpdateTable>? orderBy,
    _is.OrderByListBuilder<StatusUpdateTable>? orderByList,
    _is.Transaction? transaction,
    StatusUpdateInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<StatusUpdate>(
      where: where?.call(StatusUpdate.t),
      orderBy: orderBy?.call(StatusUpdate.t),
      orderByList: orderByList?.call(StatusUpdate.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [StatusUpdate] by its [id] or null if no such row exists.
  Future<StatusUpdate?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    StatusUpdateInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<StatusUpdate>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [StatusUpdate]s in the list and returns the inserted rows.
  ///
  /// The returned [StatusUpdate]s will have their `id` fields set.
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
  Future<List<StatusUpdate>> insert(
    _is.DatabaseSession session,
    List<StatusUpdate> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<StatusUpdate>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [StatusUpdate] and returns the inserted row.
  ///
  /// The returned [StatusUpdate] will have its `id` field set.
  Future<StatusUpdate> insertRow(
    _is.DatabaseSession session,
    StatusUpdate row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<StatusUpdate>(row, transaction: transaction);
  }

  /// Upserts all [StatusUpdate]s in the list and returns the resulting rows.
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
  /// The returned [StatusUpdate]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StatusUpdate>> upsert(
    _is.DatabaseSession session,
    List<StatusUpdate> rows, {
    required _is.ColumnSelections<StatusUpdateTable> conflictColumns,
    _is.ColumnSelections<StatusUpdateTable>? updateColumns,
    _is.WhereExpressionBuilder<StatusUpdateTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<StatusUpdate>(
      rows,
      conflictColumns: conflictColumns(StatusUpdate.t),
      updateColumns: updateColumns?.call(StatusUpdate.t),
      updateWhere: updateWhere?.call(StatusUpdate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [StatusUpdate] and returns the resulting row.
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
  /// The returned [StatusUpdate] will have its `id` field set.
  Future<StatusUpdate?> upsertRow(
    _is.DatabaseSession session,
    StatusUpdate row, {
    required _is.ColumnSelections<StatusUpdateTable> conflictColumns,
    _is.ColumnSelections<StatusUpdateTable>? updateColumns,
    _is.WhereExpressionBuilder<StatusUpdateTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<StatusUpdate>(
      row,
      conflictColumns: conflictColumns(StatusUpdate.t),
      updateColumns: updateColumns?.call(StatusUpdate.t),
      updateWhere: updateWhere?.call(StatusUpdate.t),
      transaction: transaction,
    );
  }

  /// Updates all [StatusUpdate]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StatusUpdate>> update(
    _is.DatabaseSession session,
    List<StatusUpdate> rows, {
    _is.ColumnSelections<StatusUpdateTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<StatusUpdate>(
      rows,
      columns: columns?.call(StatusUpdate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [StatusUpdate]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StatusUpdate> updateRow(
    _is.DatabaseSession session,
    StatusUpdate row, {
    _is.ColumnSelections<StatusUpdateTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<StatusUpdate>(
      row,
      columns: columns?.call(StatusUpdate.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StatusUpdate] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<StatusUpdate?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<StatusUpdateUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<StatusUpdate>(
      id,
      columnValues: columnValues(StatusUpdate.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [StatusUpdate]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StatusUpdate>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<StatusUpdateUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<StatusUpdateTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StatusUpdateTable>? orderBy,
    _is.OrderByListBuilder<StatusUpdateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<StatusUpdate>(
      columnValues: columnValues(StatusUpdate.t.updateTable),
      where: where(StatusUpdate.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StatusUpdate.t),
      orderByList: orderByList?.call(StatusUpdate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [StatusUpdate]s in the list and returns the deleted rows.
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
  Future<List<StatusUpdate>> delete(
    _is.DatabaseSession session,
    List<StatusUpdate> rows, {
    _is.OrderByBuilder<StatusUpdateTable>? orderBy,
    _is.OrderByListBuilder<StatusUpdateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<StatusUpdate>(
      rows,
      orderBy: orderBy?.call(StatusUpdate.t),
      orderByList: orderByList?.call(StatusUpdate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [StatusUpdate].
  Future<StatusUpdate> deleteRow(
    _is.DatabaseSession session,
    StatusUpdate row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StatusUpdate>(row, transaction: transaction);
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StatusUpdate>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StatusUpdateTable> where,
    _is.OrderByBuilder<StatusUpdateTable>? orderBy,
    _is.OrderByListBuilder<StatusUpdateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<StatusUpdate>(
      where: where(StatusUpdate.t),
      orderBy: orderBy?.call(StatusUpdate.t),
      orderByList: orderByList?.call(StatusUpdate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StatusUpdateTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<StatusUpdate>(
      where: where?.call(StatusUpdate.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [StatusUpdate] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StatusUpdateTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<StatusUpdate>(
      where: where(StatusUpdate.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class StatusUpdateAttachRowRepository {
  const StatusUpdateAttachRowRepository._();

  /// Creates a relation between the given [StatusUpdate] and [Incident]
  /// by setting the [StatusUpdate]'s foreign key `incidentId` to refer to the [Incident].
  Future<void> incident(
    _is.DatabaseSession session,
    StatusUpdate statusUpdate,
    _iy4wsyyx.Incident incident, {
    _is.Transaction? transaction,
  }) async {
    if (statusUpdate.id == null) {
      throw ArgumentError.notNull('statusUpdate.id');
    }
    if (incident.id == null) {
      throw ArgumentError.notNull('incident.id');
    }

    var $statusUpdate = statusUpdate.copyWith(incidentId: incident.id);
    await session.db.updateRow<StatusUpdate>(
      $statusUpdate,
      columns: [StatusUpdate.t.incidentId],
      transaction: transaction,
    );
  }
}
