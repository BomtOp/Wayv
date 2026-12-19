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
import 'package:serverpod/serverpod.dart' as _is;

abstract class ReliabilityEventRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ReliabilityEventRecord._({
    this.id,
    required this.userKey,
    this.rideGroupId,
    required this.eventType,
    required this.occurredAt,
  });

  factory ReliabilityEventRecord({
    int? id,
    required String userKey,
    int? rideGroupId,
    required String eventType,
    required DateTime occurredAt,
  }) = _ReliabilityEventRecordImpl;

  factory ReliabilityEventRecord.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ReliabilityEventRecord(
      id: jsonSerialization['id'] as int?,
      userKey: jsonSerialization['userKey'] as String,
      rideGroupId: jsonSerialization['rideGroupId'] as int?,
      eventType: jsonSerialization['eventType'] as String,
      occurredAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['occurredAt'],
      ),
    );
  }

  static final t = ReliabilityEventRecordTable();

  static const db = ReliabilityEventRecordRepository._();

  @override
  int? id;

  String userKey;

  int? rideGroupId;

  String eventType;

  DateTime occurredAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ReliabilityEventRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ReliabilityEventRecord copyWith({
    int? id,
    String? userKey,
    int? rideGroupId,
    String? eventType,
    DateTime? occurredAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReliabilityEventRecord',
      if (id != null) 'id': id,
      'userKey': userKey,
      if (rideGroupId != null) 'rideGroupId': rideGroupId,
      'eventType': eventType,
      'occurredAt': occurredAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReliabilityEventRecord',
      if (id != null) 'id': id,
      'userKey': userKey,
      if (rideGroupId != null) 'rideGroupId': rideGroupId,
      'eventType': eventType,
      'occurredAt': occurredAt.toJson(),
    };
  }

  static ReliabilityEventRecordInclude include() {
    return ReliabilityEventRecordInclude._();
  }

  static ReliabilityEventRecordIncludeList includeList({
    _is.WhereExpressionBuilder<ReliabilityEventRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReliabilityEventRecordTable>? orderBy,
    _is.OrderByListBuilder<ReliabilityEventRecordTable>? orderByList,
    ReliabilityEventRecordInclude? include,
  }) {
    return ReliabilityEventRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ReliabilityEventRecord.t),
      orderByList: orderByList?.call(ReliabilityEventRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReliabilityEventRecordImpl extends ReliabilityEventRecord {
  _ReliabilityEventRecordImpl({
    int? id,
    required String userKey,
    int? rideGroupId,
    required String eventType,
    required DateTime occurredAt,
  }) : super._(
         id: id,
         userKey: userKey,
         rideGroupId: rideGroupId,
         eventType: eventType,
         occurredAt: occurredAt,
       );

  /// Returns a shallow copy of this [ReliabilityEventRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ReliabilityEventRecord copyWith({
    Object? id = _Undefined,
    String? userKey,
    Object? rideGroupId = _Undefined,
    String? eventType,
    DateTime? occurredAt,
  }) {
    return ReliabilityEventRecord(
      id: id is int? ? id : this.id,
      userKey: userKey ?? this.userKey,
      rideGroupId: rideGroupId is int? ? rideGroupId : this.rideGroupId,
      eventType: eventType ?? this.eventType,
      occurredAt: occurredAt ?? this.occurredAt,
    );
  }
}

class ReliabilityEventRecordUpdateTable
    extends _is.UpdateTable<ReliabilityEventRecordTable> {
  ReliabilityEventRecordUpdateTable(super.table);

  _is.ColumnValue<String, String> userKey(String value) => _is.ColumnValue(
    table.userKey,
    value,
  );

  _is.ColumnValue<int, int> rideGroupId(int? value) => _is.ColumnValue(
    table.rideGroupId,
    value,
  );

  _is.ColumnValue<String, String> eventType(String value) => _is.ColumnValue(
    table.eventType,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> occurredAt(DateTime value) =>
      _is.ColumnValue(
        table.occurredAt,
        value,
      );
}

class ReliabilityEventRecordTable extends _is.Table<int?> {
  ReliabilityEventRecordTable({super.tableRelation})
    : super(tableName: 'reliability_event_record') {
    updateTable = ReliabilityEventRecordUpdateTable(this);
    userKey = _is.ColumnString(
      'userKey',
      this,
    );
    rideGroupId = _is.ColumnInt(
      'rideGroupId',
      this,
    );
    eventType = _is.ColumnString(
      'eventType',
      this,
    );
    occurredAt = _is.ColumnDateTime(
      'occurredAt',
      this,
    );
  }

  late final ReliabilityEventRecordUpdateTable updateTable;

  late final _is.ColumnString userKey;

  late final _is.ColumnInt rideGroupId;

  late final _is.ColumnString eventType;

  late final _is.ColumnDateTime occurredAt;

  @override
  List<_is.Column> get columns => [
    id,
    userKey,
    rideGroupId,
    eventType,
    occurredAt,
  ];
}

class ReliabilityEventRecordInclude extends _is.IncludeObject {
  ReliabilityEventRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ReliabilityEventRecord.t;
}

class ReliabilityEventRecordIncludeList extends _is.IncludeList {
  ReliabilityEventRecordIncludeList._({
    _is.WhereExpressionBuilder<ReliabilityEventRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ReliabilityEventRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ReliabilityEventRecord.t;
}

class ReliabilityEventRecordRepository {
  const ReliabilityEventRecordRepository._();

  /// Returns a list of [ReliabilityEventRecord]s matching the given query parameters.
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
  Future<List<ReliabilityEventRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReliabilityEventRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReliabilityEventRecordTable>? orderBy,
    _is.OrderByListBuilder<ReliabilityEventRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ReliabilityEventRecord>(
      where: where?.call(ReliabilityEventRecord.t),
      orderBy: orderBy?.call(ReliabilityEventRecord.t),
      orderByList: orderByList?.call(ReliabilityEventRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ReliabilityEventRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ReliabilityEventRecord.t`.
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
  _ida.Stream<List<ReliabilityEventRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReliabilityEventRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReliabilityEventRecordTable>? orderBy,
    _is.OrderByListBuilder<ReliabilityEventRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ReliabilityEventRecord>(
      where: where?.call(ReliabilityEventRecord.t),
      orderBy: orderBy?.call(ReliabilityEventRecord.t),
      orderByList: orderByList?.call(ReliabilityEventRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ReliabilityEventRecord] matching the given query parameters.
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
  Future<ReliabilityEventRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReliabilityEventRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<ReliabilityEventRecordTable>? orderBy,
    _is.OrderByListBuilder<ReliabilityEventRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ReliabilityEventRecord>(
      where: where?.call(ReliabilityEventRecord.t),
      orderBy: orderBy?.call(ReliabilityEventRecord.t),
      orderByList: orderByList?.call(ReliabilityEventRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ReliabilityEventRecord] by its [id] or null if no such row exists.
  Future<ReliabilityEventRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ReliabilityEventRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ReliabilityEventRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [ReliabilityEventRecord]s will have their `id` fields set.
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
  Future<List<ReliabilityEventRecord>> insert(
    _is.DatabaseSession session,
    List<ReliabilityEventRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ReliabilityEventRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ReliabilityEventRecord] and returns the inserted row.
  ///
  /// The returned [ReliabilityEventRecord] will have its `id` field set.
  Future<ReliabilityEventRecord> insertRow(
    _is.DatabaseSession session,
    ReliabilityEventRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ReliabilityEventRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ReliabilityEventRecord]s in the list and returns the resulting rows.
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
  /// The returned [ReliabilityEventRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ReliabilityEventRecord>> upsert(
    _is.DatabaseSession session,
    List<ReliabilityEventRecord> rows, {
    required _is.ColumnSelections<ReliabilityEventRecordTable> conflictColumns,
    _is.ColumnSelections<ReliabilityEventRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<ReliabilityEventRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ReliabilityEventRecord>(
      rows,
      conflictColumns: conflictColumns(ReliabilityEventRecord.t),
      updateColumns: updateColumns?.call(ReliabilityEventRecord.t),
      updateWhere: updateWhere?.call(ReliabilityEventRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ReliabilityEventRecord] and returns the resulting row.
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
  /// The returned [ReliabilityEventRecord] will have its `id` field set.
  Future<ReliabilityEventRecord?> upsertRow(
    _is.DatabaseSession session,
    ReliabilityEventRecord row, {
    required _is.ColumnSelections<ReliabilityEventRecordTable> conflictColumns,
    _is.ColumnSelections<ReliabilityEventRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<ReliabilityEventRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ReliabilityEventRecord>(
      row,
      conflictColumns: conflictColumns(ReliabilityEventRecord.t),
      updateColumns: updateColumns?.call(ReliabilityEventRecord.t),
      updateWhere: updateWhere?.call(ReliabilityEventRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [ReliabilityEventRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ReliabilityEventRecord>> update(
    _is.DatabaseSession session,
    List<ReliabilityEventRecord> rows, {
    _is.ColumnSelections<ReliabilityEventRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ReliabilityEventRecord>(
      rows,
      columns: columns?.call(ReliabilityEventRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ReliabilityEventRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ReliabilityEventRecord> updateRow(
    _is.DatabaseSession session,
    ReliabilityEventRecord row, {
    _is.ColumnSelections<ReliabilityEventRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ReliabilityEventRecord>(
      row,
      columns: columns?.call(ReliabilityEventRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ReliabilityEventRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ReliabilityEventRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ReliabilityEventRecordUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ReliabilityEventRecord>(
      id,
      columnValues: columnValues(ReliabilityEventRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ReliabilityEventRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ReliabilityEventRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ReliabilityEventRecordUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ReliabilityEventRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReliabilityEventRecordTable>? orderBy,
    _is.OrderByListBuilder<ReliabilityEventRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ReliabilityEventRecord>(
      columnValues: columnValues(ReliabilityEventRecord.t.updateTable),
      where: where(ReliabilityEventRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ReliabilityEventRecord.t),
      orderByList: orderByList?.call(ReliabilityEventRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ReliabilityEventRecord]s in the list and returns the deleted rows.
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
  Future<List<ReliabilityEventRecord>> delete(
    _is.DatabaseSession session,
    List<ReliabilityEventRecord> rows, {
    _is.OrderByBuilder<ReliabilityEventRecordTable>? orderBy,
    _is.OrderByListBuilder<ReliabilityEventRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ReliabilityEventRecord>(
      rows,
      orderBy: orderBy?.call(ReliabilityEventRecord.t),
      orderByList: orderByList?.call(ReliabilityEventRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ReliabilityEventRecord].
  Future<ReliabilityEventRecord> deleteRow(
    _is.DatabaseSession session,
    ReliabilityEventRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ReliabilityEventRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ReliabilityEventRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ReliabilityEventRecordTable> where,
    _is.OrderByBuilder<ReliabilityEventRecordTable>? orderBy,
    _is.OrderByListBuilder<ReliabilityEventRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ReliabilityEventRecord>(
      where: where(ReliabilityEventRecord.t),
      orderBy: orderBy?.call(ReliabilityEventRecord.t),
      orderByList: orderByList?.call(ReliabilityEventRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReliabilityEventRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ReliabilityEventRecord>(
      where: where?.call(ReliabilityEventRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ReliabilityEventRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ReliabilityEventRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ReliabilityEventRecord>(
      where: where(ReliabilityEventRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
