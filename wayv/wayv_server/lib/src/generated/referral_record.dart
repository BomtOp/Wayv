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

abstract class ReferralRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ReferralRecord._({
    this.id,
    required this.referrerUserKey,
    required this.refereeUserKey,
    required this.code,
    bool? completedFirstRide,
    int? pointsAwarded,
    DateTime? createdAt,
  }) : completedFirstRide = completedFirstRide ?? false,
       pointsAwarded = pointsAwarded ?? 0,
       createdAt = createdAt ?? DateTime.now();

  factory ReferralRecord({
    int? id,
    required String referrerUserKey,
    required String refereeUserKey,
    required String code,
    bool? completedFirstRide,
    int? pointsAwarded,
    DateTime? createdAt,
  }) = _ReferralRecordImpl;

  factory ReferralRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReferralRecord(
      id: jsonSerialization['id'] as int?,
      referrerUserKey: jsonSerialization['referrerUserKey'] as String,
      refereeUserKey: jsonSerialization['refereeUserKey'] as String,
      code: jsonSerialization['code'] as String,
      completedFirstRide: jsonSerialization['completedFirstRide'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['completedFirstRide'],
            ),
      pointsAwarded: jsonSerialization['pointsAwarded'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = ReferralRecordTable();

  static const db = ReferralRecordRepository._();

  @override
  int? id;

  String referrerUserKey;

  String refereeUserKey;

  String code;

  bool completedFirstRide;

  int pointsAwarded;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ReferralRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ReferralRecord copyWith({
    int? id,
    String? referrerUserKey,
    String? refereeUserKey,
    String? code,
    bool? completedFirstRide,
    int? pointsAwarded,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReferralRecord',
      if (id != null) 'id': id,
      'referrerUserKey': referrerUserKey,
      'refereeUserKey': refereeUserKey,
      'code': code,
      'completedFirstRide': completedFirstRide,
      'pointsAwarded': pointsAwarded,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReferralRecord',
      if (id != null) 'id': id,
      'referrerUserKey': referrerUserKey,
      'refereeUserKey': refereeUserKey,
      'code': code,
      'completedFirstRide': completedFirstRide,
      'pointsAwarded': pointsAwarded,
      'createdAt': createdAt.toJson(),
    };
  }

  static ReferralRecordInclude include() {
    return ReferralRecordInclude._();
  }

  static ReferralRecordIncludeList includeList({
    _is.WhereExpressionBuilder<ReferralRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReferralRecordTable>? orderBy,
    _is.OrderByListBuilder<ReferralRecordTable>? orderByList,
    ReferralRecordInclude? include,
  }) {
    return ReferralRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ReferralRecord.t),
      orderByList: orderByList?.call(ReferralRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReferralRecordImpl extends ReferralRecord {
  _ReferralRecordImpl({
    int? id,
    required String referrerUserKey,
    required String refereeUserKey,
    required String code,
    bool? completedFirstRide,
    int? pointsAwarded,
    DateTime? createdAt,
  }) : super._(
         id: id,
         referrerUserKey: referrerUserKey,
         refereeUserKey: refereeUserKey,
         code: code,
         completedFirstRide: completedFirstRide,
         pointsAwarded: pointsAwarded,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ReferralRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ReferralRecord copyWith({
    Object? id = _Undefined,
    String? referrerUserKey,
    String? refereeUserKey,
    String? code,
    bool? completedFirstRide,
    int? pointsAwarded,
    DateTime? createdAt,
  }) {
    return ReferralRecord(
      id: id is int? ? id : this.id,
      referrerUserKey: referrerUserKey ?? this.referrerUserKey,
      refereeUserKey: refereeUserKey ?? this.refereeUserKey,
      code: code ?? this.code,
      completedFirstRide: completedFirstRide ?? this.completedFirstRide,
      pointsAwarded: pointsAwarded ?? this.pointsAwarded,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ReferralRecordUpdateTable extends _is.UpdateTable<ReferralRecordTable> {
  ReferralRecordUpdateTable(super.table);

  _is.ColumnValue<String, String> referrerUserKey(String value) =>
      _is.ColumnValue(
        table.referrerUserKey,
        value,
      );

  _is.ColumnValue<String, String> refereeUserKey(String value) =>
      _is.ColumnValue(
        table.refereeUserKey,
        value,
      );

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<bool, bool> completedFirstRide(bool value) => _is.ColumnValue(
    table.completedFirstRide,
    value,
  );

  _is.ColumnValue<int, int> pointsAwarded(int value) => _is.ColumnValue(
    table.pointsAwarded,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ReferralRecordTable extends _is.Table<int?> {
  ReferralRecordTable({super.tableRelation})
    : super(tableName: 'referral_record') {
    updateTable = ReferralRecordUpdateTable(this);
    referrerUserKey = _is.ColumnString(
      'referrerUserKey',
      this,
    );
    refereeUserKey = _is.ColumnString(
      'refereeUserKey',
      this,
    );
    code = _is.ColumnString(
      'code',
      this,
    );
    completedFirstRide = _is.ColumnBool(
      'completedFirstRide',
      this,
      hasDefault: true,
    );
    pointsAwarded = _is.ColumnInt(
      'pointsAwarded',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final ReferralRecordUpdateTable updateTable;

  late final _is.ColumnString referrerUserKey;

  late final _is.ColumnString refereeUserKey;

  late final _is.ColumnString code;

  late final _is.ColumnBool completedFirstRide;

  late final _is.ColumnInt pointsAwarded;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    referrerUserKey,
    refereeUserKey,
    code,
    completedFirstRide,
    pointsAwarded,
    createdAt,
  ];
}

class ReferralRecordInclude extends _is.IncludeObject {
  ReferralRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ReferralRecord.t;
}

class ReferralRecordIncludeList extends _is.IncludeList {
  ReferralRecordIncludeList._({
    _is.WhereExpressionBuilder<ReferralRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ReferralRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ReferralRecord.t;
}

class ReferralRecordRepository {
  const ReferralRecordRepository._();

  /// Returns a list of [ReferralRecord]s matching the given query parameters.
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
  Future<List<ReferralRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReferralRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReferralRecordTable>? orderBy,
    _is.OrderByListBuilder<ReferralRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ReferralRecord>(
      where: where?.call(ReferralRecord.t),
      orderBy: orderBy?.call(ReferralRecord.t),
      orderByList: orderByList?.call(ReferralRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ReferralRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ReferralRecord.t`.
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
  _ida.Stream<List<ReferralRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReferralRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReferralRecordTable>? orderBy,
    _is.OrderByListBuilder<ReferralRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ReferralRecord>(
      where: where?.call(ReferralRecord.t),
      orderBy: orderBy?.call(ReferralRecord.t),
      orderByList: orderByList?.call(ReferralRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ReferralRecord] matching the given query parameters.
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
  Future<ReferralRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReferralRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<ReferralRecordTable>? orderBy,
    _is.OrderByListBuilder<ReferralRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ReferralRecord>(
      where: where?.call(ReferralRecord.t),
      orderBy: orderBy?.call(ReferralRecord.t),
      orderByList: orderByList?.call(ReferralRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ReferralRecord] by its [id] or null if no such row exists.
  Future<ReferralRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ReferralRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ReferralRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [ReferralRecord]s will have their `id` fields set.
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
  Future<List<ReferralRecord>> insert(
    _is.DatabaseSession session,
    List<ReferralRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ReferralRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ReferralRecord] and returns the inserted row.
  ///
  /// The returned [ReferralRecord] will have its `id` field set.
  Future<ReferralRecord> insertRow(
    _is.DatabaseSession session,
    ReferralRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ReferralRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ReferralRecord]s in the list and returns the resulting rows.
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
  /// The returned [ReferralRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ReferralRecord>> upsert(
    _is.DatabaseSession session,
    List<ReferralRecord> rows, {
    required _is.ColumnSelections<ReferralRecordTable> conflictColumns,
    _is.ColumnSelections<ReferralRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<ReferralRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ReferralRecord>(
      rows,
      conflictColumns: conflictColumns(ReferralRecord.t),
      updateColumns: updateColumns?.call(ReferralRecord.t),
      updateWhere: updateWhere?.call(ReferralRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ReferralRecord] and returns the resulting row.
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
  /// The returned [ReferralRecord] will have its `id` field set.
  Future<ReferralRecord?> upsertRow(
    _is.DatabaseSession session,
    ReferralRecord row, {
    required _is.ColumnSelections<ReferralRecordTable> conflictColumns,
    _is.ColumnSelections<ReferralRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<ReferralRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ReferralRecord>(
      row,
      conflictColumns: conflictColumns(ReferralRecord.t),
      updateColumns: updateColumns?.call(ReferralRecord.t),
      updateWhere: updateWhere?.call(ReferralRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [ReferralRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ReferralRecord>> update(
    _is.DatabaseSession session,
    List<ReferralRecord> rows, {
    _is.ColumnSelections<ReferralRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ReferralRecord>(
      rows,
      columns: columns?.call(ReferralRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ReferralRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ReferralRecord> updateRow(
    _is.DatabaseSession session,
    ReferralRecord row, {
    _is.ColumnSelections<ReferralRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ReferralRecord>(
      row,
      columns: columns?.call(ReferralRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ReferralRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ReferralRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ReferralRecordUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ReferralRecord>(
      id,
      columnValues: columnValues(ReferralRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ReferralRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ReferralRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ReferralRecordUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ReferralRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReferralRecordTable>? orderBy,
    _is.OrderByListBuilder<ReferralRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ReferralRecord>(
      columnValues: columnValues(ReferralRecord.t.updateTable),
      where: where(ReferralRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ReferralRecord.t),
      orderByList: orderByList?.call(ReferralRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ReferralRecord]s in the list and returns the deleted rows.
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
  Future<List<ReferralRecord>> delete(
    _is.DatabaseSession session,
    List<ReferralRecord> rows, {
    _is.OrderByBuilder<ReferralRecordTable>? orderBy,
    _is.OrderByListBuilder<ReferralRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ReferralRecord>(
      rows,
      orderBy: orderBy?.call(ReferralRecord.t),
      orderByList: orderByList?.call(ReferralRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ReferralRecord].
  Future<ReferralRecord> deleteRow(
    _is.DatabaseSession session,
    ReferralRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ReferralRecord>(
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
  Future<List<ReferralRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ReferralRecordTable> where,
    _is.OrderByBuilder<ReferralRecordTable>? orderBy,
    _is.OrderByListBuilder<ReferralRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ReferralRecord>(
      where: where(ReferralRecord.t),
      orderBy: orderBy?.call(ReferralRecord.t),
      orderByList: orderByList?.call(ReferralRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReferralRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ReferralRecord>(
      where: where?.call(ReferralRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ReferralRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ReferralRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ReferralRecord>(
      where: where(ReferralRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
