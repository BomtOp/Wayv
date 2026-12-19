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

abstract class RewardRedemptionRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RewardRedemptionRecord._({
    this.id,
    required this.userKey,
    required this.rewardTitle,
    required this.pointsSpent,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory RewardRedemptionRecord({
    int? id,
    required String userKey,
    required String rewardTitle,
    required int pointsSpent,
    DateTime? createdAt,
  }) = _RewardRedemptionRecordImpl;

  factory RewardRedemptionRecord.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return RewardRedemptionRecord(
      id: jsonSerialization['id'] as int?,
      userKey: jsonSerialization['userKey'] as String,
      rewardTitle: jsonSerialization['rewardTitle'] as String,
      pointsSpent: jsonSerialization['pointsSpent'] as int,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = RewardRedemptionRecordTable();

  static const db = RewardRedemptionRecordRepository._();

  @override
  int? id;

  String userKey;

  String rewardTitle;

  int pointsSpent;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RewardRedemptionRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RewardRedemptionRecord copyWith({
    int? id,
    String? userKey,
    String? rewardTitle,
    int? pointsSpent,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RewardRedemptionRecord',
      if (id != null) 'id': id,
      'userKey': userKey,
      'rewardTitle': rewardTitle,
      'pointsSpent': pointsSpent,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RewardRedemptionRecord',
      if (id != null) 'id': id,
      'userKey': userKey,
      'rewardTitle': rewardTitle,
      'pointsSpent': pointsSpent,
      'createdAt': createdAt.toJson(),
    };
  }

  static RewardRedemptionRecordInclude include() {
    return RewardRedemptionRecordInclude._();
  }

  static RewardRedemptionRecordIncludeList includeList({
    _is.WhereExpressionBuilder<RewardRedemptionRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RewardRedemptionRecordTable>? orderBy,
    _is.OrderByListBuilder<RewardRedemptionRecordTable>? orderByList,
    RewardRedemptionRecordInclude? include,
  }) {
    return RewardRedemptionRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RewardRedemptionRecord.t),
      orderByList: orderByList?.call(RewardRedemptionRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RewardRedemptionRecordImpl extends RewardRedemptionRecord {
  _RewardRedemptionRecordImpl({
    int? id,
    required String userKey,
    required String rewardTitle,
    required int pointsSpent,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userKey: userKey,
         rewardTitle: rewardTitle,
         pointsSpent: pointsSpent,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RewardRedemptionRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RewardRedemptionRecord copyWith({
    Object? id = _Undefined,
    String? userKey,
    String? rewardTitle,
    int? pointsSpent,
    DateTime? createdAt,
  }) {
    return RewardRedemptionRecord(
      id: id is int? ? id : this.id,
      userKey: userKey ?? this.userKey,
      rewardTitle: rewardTitle ?? this.rewardTitle,
      pointsSpent: pointsSpent ?? this.pointsSpent,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RewardRedemptionRecordUpdateTable
    extends _is.UpdateTable<RewardRedemptionRecordTable> {
  RewardRedemptionRecordUpdateTable(super.table);

  _is.ColumnValue<String, String> userKey(String value) => _is.ColumnValue(
    table.userKey,
    value,
  );

  _is.ColumnValue<String, String> rewardTitle(String value) => _is.ColumnValue(
    table.rewardTitle,
    value,
  );

  _is.ColumnValue<int, int> pointsSpent(int value) => _is.ColumnValue(
    table.pointsSpent,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RewardRedemptionRecordTable extends _is.Table<int?> {
  RewardRedemptionRecordTable({super.tableRelation})
    : super(tableName: 'reward_redemption_record') {
    updateTable = RewardRedemptionRecordUpdateTable(this);
    userKey = _is.ColumnString(
      'userKey',
      this,
    );
    rewardTitle = _is.ColumnString(
      'rewardTitle',
      this,
    );
    pointsSpent = _is.ColumnInt(
      'pointsSpent',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final RewardRedemptionRecordUpdateTable updateTable;

  late final _is.ColumnString userKey;

  late final _is.ColumnString rewardTitle;

  late final _is.ColumnInt pointsSpent;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userKey,
    rewardTitle,
    pointsSpent,
    createdAt,
  ];
}

class RewardRedemptionRecordInclude extends _is.IncludeObject {
  RewardRedemptionRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RewardRedemptionRecord.t;
}

class RewardRedemptionRecordIncludeList extends _is.IncludeList {
  RewardRedemptionRecordIncludeList._({
    _is.WhereExpressionBuilder<RewardRedemptionRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RewardRedemptionRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RewardRedemptionRecord.t;
}

class RewardRedemptionRecordRepository {
  const RewardRedemptionRecordRepository._();

  /// Returns a list of [RewardRedemptionRecord]s matching the given query parameters.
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
  Future<List<RewardRedemptionRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RewardRedemptionRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RewardRedemptionRecordTable>? orderBy,
    _is.OrderByListBuilder<RewardRedemptionRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RewardRedemptionRecord>(
      where: where?.call(RewardRedemptionRecord.t),
      orderBy: orderBy?.call(RewardRedemptionRecord.t),
      orderByList: orderByList?.call(RewardRedemptionRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RewardRedemptionRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RewardRedemptionRecord.t`.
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
  _ida.Stream<List<RewardRedemptionRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RewardRedemptionRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RewardRedemptionRecordTable>? orderBy,
    _is.OrderByListBuilder<RewardRedemptionRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RewardRedemptionRecord>(
      where: where?.call(RewardRedemptionRecord.t),
      orderBy: orderBy?.call(RewardRedemptionRecord.t),
      orderByList: orderByList?.call(RewardRedemptionRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RewardRedemptionRecord] matching the given query parameters.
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
  Future<RewardRedemptionRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RewardRedemptionRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<RewardRedemptionRecordTable>? orderBy,
    _is.OrderByListBuilder<RewardRedemptionRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RewardRedemptionRecord>(
      where: where?.call(RewardRedemptionRecord.t),
      orderBy: orderBy?.call(RewardRedemptionRecord.t),
      orderByList: orderByList?.call(RewardRedemptionRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RewardRedemptionRecord] by its [id] or null if no such row exists.
  Future<RewardRedemptionRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RewardRedemptionRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RewardRedemptionRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [RewardRedemptionRecord]s will have their `id` fields set.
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
  Future<List<RewardRedemptionRecord>> insert(
    _is.DatabaseSession session,
    List<RewardRedemptionRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RewardRedemptionRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RewardRedemptionRecord] and returns the inserted row.
  ///
  /// The returned [RewardRedemptionRecord] will have its `id` field set.
  Future<RewardRedemptionRecord> insertRow(
    _is.DatabaseSession session,
    RewardRedemptionRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RewardRedemptionRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RewardRedemptionRecord]s in the list and returns the resulting rows.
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
  /// The returned [RewardRedemptionRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RewardRedemptionRecord>> upsert(
    _is.DatabaseSession session,
    List<RewardRedemptionRecord> rows, {
    required _is.ColumnSelections<RewardRedemptionRecordTable> conflictColumns,
    _is.ColumnSelections<RewardRedemptionRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<RewardRedemptionRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RewardRedemptionRecord>(
      rows,
      conflictColumns: conflictColumns(RewardRedemptionRecord.t),
      updateColumns: updateColumns?.call(RewardRedemptionRecord.t),
      updateWhere: updateWhere?.call(RewardRedemptionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RewardRedemptionRecord] and returns the resulting row.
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
  /// The returned [RewardRedemptionRecord] will have its `id` field set.
  Future<RewardRedemptionRecord?> upsertRow(
    _is.DatabaseSession session,
    RewardRedemptionRecord row, {
    required _is.ColumnSelections<RewardRedemptionRecordTable> conflictColumns,
    _is.ColumnSelections<RewardRedemptionRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<RewardRedemptionRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RewardRedemptionRecord>(
      row,
      conflictColumns: conflictColumns(RewardRedemptionRecord.t),
      updateColumns: updateColumns?.call(RewardRedemptionRecord.t),
      updateWhere: updateWhere?.call(RewardRedemptionRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [RewardRedemptionRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RewardRedemptionRecord>> update(
    _is.DatabaseSession session,
    List<RewardRedemptionRecord> rows, {
    _is.ColumnSelections<RewardRedemptionRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RewardRedemptionRecord>(
      rows,
      columns: columns?.call(RewardRedemptionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RewardRedemptionRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RewardRedemptionRecord> updateRow(
    _is.DatabaseSession session,
    RewardRedemptionRecord row, {
    _is.ColumnSelections<RewardRedemptionRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RewardRedemptionRecord>(
      row,
      columns: columns?.call(RewardRedemptionRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RewardRedemptionRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RewardRedemptionRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RewardRedemptionRecordUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RewardRedemptionRecord>(
      id,
      columnValues: columnValues(RewardRedemptionRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RewardRedemptionRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RewardRedemptionRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RewardRedemptionRecordUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<RewardRedemptionRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RewardRedemptionRecordTable>? orderBy,
    _is.OrderByListBuilder<RewardRedemptionRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RewardRedemptionRecord>(
      columnValues: columnValues(RewardRedemptionRecord.t.updateTable),
      where: where(RewardRedemptionRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RewardRedemptionRecord.t),
      orderByList: orderByList?.call(RewardRedemptionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RewardRedemptionRecord]s in the list and returns the deleted rows.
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
  Future<List<RewardRedemptionRecord>> delete(
    _is.DatabaseSession session,
    List<RewardRedemptionRecord> rows, {
    _is.OrderByBuilder<RewardRedemptionRecordTable>? orderBy,
    _is.OrderByListBuilder<RewardRedemptionRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RewardRedemptionRecord>(
      rows,
      orderBy: orderBy?.call(RewardRedemptionRecord.t),
      orderByList: orderByList?.call(RewardRedemptionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RewardRedemptionRecord].
  Future<RewardRedemptionRecord> deleteRow(
    _is.DatabaseSession session,
    RewardRedemptionRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RewardRedemptionRecord>(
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
  Future<List<RewardRedemptionRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RewardRedemptionRecordTable> where,
    _is.OrderByBuilder<RewardRedemptionRecordTable>? orderBy,
    _is.OrderByListBuilder<RewardRedemptionRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RewardRedemptionRecord>(
      where: where(RewardRedemptionRecord.t),
      orderBy: orderBy?.call(RewardRedemptionRecord.t),
      orderByList: orderByList?.call(RewardRedemptionRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RewardRedemptionRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RewardRedemptionRecord>(
      where: where?.call(RewardRedemptionRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RewardRedemptionRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RewardRedemptionRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RewardRedemptionRecord>(
      where: where(RewardRedemptionRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
