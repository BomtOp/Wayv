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

abstract class RideChatMessage
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideChatMessage._({
    this.id,
    required this.rideGroupId,
    required this.senderUserKey,
    required this.senderName,
    required this.text,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory RideChatMessage({
    int? id,
    required int rideGroupId,
    required String senderUserKey,
    required String senderName,
    required String text,
    DateTime? createdAt,
  }) = _RideChatMessageImpl;

  factory RideChatMessage.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideChatMessage(
      id: jsonSerialization['id'] as int?,
      rideGroupId: jsonSerialization['rideGroupId'] as int,
      senderUserKey: jsonSerialization['senderUserKey'] as String,
      senderName: jsonSerialization['senderName'] as String,
      text: jsonSerialization['text'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = RideChatMessageTable();

  static const db = RideChatMessageRepository._();

  @override
  int? id;

  int rideGroupId;

  String senderUserKey;

  String senderName;

  String text;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideChatMessage]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideChatMessage copyWith({
    int? id,
    int? rideGroupId,
    String? senderUserKey,
    String? senderName,
    String? text,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideChatMessage',
      if (id != null) 'id': id,
      'rideGroupId': rideGroupId,
      'senderUserKey': senderUserKey,
      'senderName': senderName,
      'text': text,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideChatMessage',
      if (id != null) 'id': id,
      'rideGroupId': rideGroupId,
      'senderUserKey': senderUserKey,
      'senderName': senderName,
      'text': text,
      'createdAt': createdAt.toJson(),
    };
  }

  static RideChatMessageInclude include() {
    return RideChatMessageInclude._();
  }

  static RideChatMessageIncludeList includeList({
    _is.WhereExpressionBuilder<RideChatMessageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideChatMessageTable>? orderBy,
    _is.OrderByListBuilder<RideChatMessageTable>? orderByList,
    RideChatMessageInclude? include,
  }) {
    return RideChatMessageIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideChatMessage.t),
      orderByList: orderByList?.call(RideChatMessage.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideChatMessageImpl extends RideChatMessage {
  _RideChatMessageImpl({
    int? id,
    required int rideGroupId,
    required String senderUserKey,
    required String senderName,
    required String text,
    DateTime? createdAt,
  }) : super._(
         id: id,
         rideGroupId: rideGroupId,
         senderUserKey: senderUserKey,
         senderName: senderName,
         text: text,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideChatMessage]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideChatMessage copyWith({
    Object? id = _Undefined,
    int? rideGroupId,
    String? senderUserKey,
    String? senderName,
    String? text,
    DateTime? createdAt,
  }) {
    return RideChatMessage(
      id: id is int? ? id : this.id,
      rideGroupId: rideGroupId ?? this.rideGroupId,
      senderUserKey: senderUserKey ?? this.senderUserKey,
      senderName: senderName ?? this.senderName,
      text: text ?? this.text,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RideChatMessageUpdateTable extends _is.UpdateTable<RideChatMessageTable> {
  RideChatMessageUpdateTable(super.table);

  _is.ColumnValue<int, int> rideGroupId(int value) => _is.ColumnValue(
    table.rideGroupId,
    value,
  );

  _is.ColumnValue<String, String> senderUserKey(String value) =>
      _is.ColumnValue(
        table.senderUserKey,
        value,
      );

  _is.ColumnValue<String, String> senderName(String value) => _is.ColumnValue(
    table.senderName,
    value,
  );

  _is.ColumnValue<String, String> text(String value) => _is.ColumnValue(
    table.text,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RideChatMessageTable extends _is.Table<int?> {
  RideChatMessageTable({super.tableRelation})
    : super(tableName: 'ride_chat_message') {
    updateTable = RideChatMessageUpdateTable(this);
    rideGroupId = _is.ColumnInt(
      'rideGroupId',
      this,
    );
    senderUserKey = _is.ColumnString(
      'senderUserKey',
      this,
    );
    senderName = _is.ColumnString(
      'senderName',
      this,
    );
    text = _is.ColumnString(
      'text',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final RideChatMessageUpdateTable updateTable;

  late final _is.ColumnInt rideGroupId;

  late final _is.ColumnString senderUserKey;

  late final _is.ColumnString senderName;

  late final _is.ColumnString text;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    rideGroupId,
    senderUserKey,
    senderName,
    text,
    createdAt,
  ];
}

class RideChatMessageInclude extends _is.IncludeObject {
  RideChatMessageInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideChatMessage.t;
}

class RideChatMessageIncludeList extends _is.IncludeList {
  RideChatMessageIncludeList._({
    _is.WhereExpressionBuilder<RideChatMessageTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideChatMessage.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideChatMessage.t;
}

class RideChatMessageRepository {
  const RideChatMessageRepository._();

  /// Returns a list of [RideChatMessage]s matching the given query parameters.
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
  Future<List<RideChatMessage>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideChatMessageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideChatMessageTable>? orderBy,
    _is.OrderByListBuilder<RideChatMessageTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideChatMessage>(
      where: where?.call(RideChatMessage.t),
      orderBy: orderBy?.call(RideChatMessage.t),
      orderByList: orderByList?.call(RideChatMessage.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideChatMessage]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideChatMessage.t`.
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
  _ida.Stream<List<RideChatMessage>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideChatMessageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideChatMessageTable>? orderBy,
    _is.OrderByListBuilder<RideChatMessageTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideChatMessage>(
      where: where?.call(RideChatMessage.t),
      orderBy: orderBy?.call(RideChatMessage.t),
      orderByList: orderByList?.call(RideChatMessage.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideChatMessage] matching the given query parameters.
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
  Future<RideChatMessage?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideChatMessageTable>? where,
    int? offset,
    _is.OrderByBuilder<RideChatMessageTable>? orderBy,
    _is.OrderByListBuilder<RideChatMessageTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideChatMessage>(
      where: where?.call(RideChatMessage.t),
      orderBy: orderBy?.call(RideChatMessage.t),
      orderByList: orderByList?.call(RideChatMessage.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideChatMessage] by its [id] or null if no such row exists.
  Future<RideChatMessage?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideChatMessage>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideChatMessage]s in the list and returns the inserted rows.
  ///
  /// The returned [RideChatMessage]s will have their `id` fields set.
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
  Future<List<RideChatMessage>> insert(
    _is.DatabaseSession session,
    List<RideChatMessage> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideChatMessage>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideChatMessage] and returns the inserted row.
  ///
  /// The returned [RideChatMessage] will have its `id` field set.
  Future<RideChatMessage> insertRow(
    _is.DatabaseSession session,
    RideChatMessage row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideChatMessage>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideChatMessage]s in the list and returns the resulting rows.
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
  /// The returned [RideChatMessage]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideChatMessage>> upsert(
    _is.DatabaseSession session,
    List<RideChatMessage> rows, {
    required _is.ColumnSelections<RideChatMessageTable> conflictColumns,
    _is.ColumnSelections<RideChatMessageTable>? updateColumns,
    _is.WhereExpressionBuilder<RideChatMessageTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideChatMessage>(
      rows,
      conflictColumns: conflictColumns(RideChatMessage.t),
      updateColumns: updateColumns?.call(RideChatMessage.t),
      updateWhere: updateWhere?.call(RideChatMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideChatMessage] and returns the resulting row.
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
  /// The returned [RideChatMessage] will have its `id` field set.
  Future<RideChatMessage?> upsertRow(
    _is.DatabaseSession session,
    RideChatMessage row, {
    required _is.ColumnSelections<RideChatMessageTable> conflictColumns,
    _is.ColumnSelections<RideChatMessageTable>? updateColumns,
    _is.WhereExpressionBuilder<RideChatMessageTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideChatMessage>(
      row,
      conflictColumns: conflictColumns(RideChatMessage.t),
      updateColumns: updateColumns?.call(RideChatMessage.t),
      updateWhere: updateWhere?.call(RideChatMessage.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideChatMessage]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideChatMessage>> update(
    _is.DatabaseSession session,
    List<RideChatMessage> rows, {
    _is.ColumnSelections<RideChatMessageTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideChatMessage>(
      rows,
      columns: columns?.call(RideChatMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideChatMessage]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideChatMessage> updateRow(
    _is.DatabaseSession session,
    RideChatMessage row, {
    _is.ColumnSelections<RideChatMessageTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideChatMessage>(
      row,
      columns: columns?.call(RideChatMessage.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideChatMessage] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideChatMessage?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideChatMessageUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideChatMessage>(
      id,
      columnValues: columnValues(RideChatMessage.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideChatMessage]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideChatMessage>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideChatMessageUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<RideChatMessageTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideChatMessageTable>? orderBy,
    _is.OrderByListBuilder<RideChatMessageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideChatMessage>(
      columnValues: columnValues(RideChatMessage.t.updateTable),
      where: where(RideChatMessage.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideChatMessage.t),
      orderByList: orderByList?.call(RideChatMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideChatMessage]s in the list and returns the deleted rows.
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
  Future<List<RideChatMessage>> delete(
    _is.DatabaseSession session,
    List<RideChatMessage> rows, {
    _is.OrderByBuilder<RideChatMessageTable>? orderBy,
    _is.OrderByListBuilder<RideChatMessageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideChatMessage>(
      rows,
      orderBy: orderBy?.call(RideChatMessage.t),
      orderByList: orderByList?.call(RideChatMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideChatMessage].
  Future<RideChatMessage> deleteRow(
    _is.DatabaseSession session,
    RideChatMessage row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideChatMessage>(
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
  Future<List<RideChatMessage>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideChatMessageTable> where,
    _is.OrderByBuilder<RideChatMessageTable>? orderBy,
    _is.OrderByListBuilder<RideChatMessageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideChatMessage>(
      where: where(RideChatMessage.t),
      orderBy: orderBy?.call(RideChatMessage.t),
      orderByList: orderByList?.call(RideChatMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideChatMessageTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideChatMessage>(
      where: where?.call(RideChatMessage.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideChatMessage] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideChatMessageTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideChatMessage>(
      where: where(RideChatMessage.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
