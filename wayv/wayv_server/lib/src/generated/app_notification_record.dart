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

abstract class AppNotificationRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  AppNotificationRecord._({
    this.id,
    required this.userKey,
    required this.iconKey,
    required this.title,
    required this.body,
    bool? read,
    DateTime? createdAt,
  }) : read = read ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory AppNotificationRecord({
    int? id,
    required String userKey,
    required String iconKey,
    required String title,
    required String body,
    bool? read,
    DateTime? createdAt,
  }) = _AppNotificationRecordImpl;

  factory AppNotificationRecord.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return AppNotificationRecord(
      id: jsonSerialization['id'] as int?,
      userKey: jsonSerialization['userKey'] as String,
      iconKey: jsonSerialization['iconKey'] as String,
      title: jsonSerialization['title'] as String,
      body: jsonSerialization['body'] as String,
      read: jsonSerialization['read'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['read']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = AppNotificationRecordTable();

  static const db = AppNotificationRecordRepository._();

  @override
  int? id;

  String userKey;

  String iconKey;

  String title;

  String body;

  bool read;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [AppNotificationRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AppNotificationRecord copyWith({
    int? id,
    String? userKey,
    String? iconKey,
    String? title,
    String? body,
    bool? read,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppNotificationRecord',
      if (id != null) 'id': id,
      'userKey': userKey,
      'iconKey': iconKey,
      'title': title,
      'body': body,
      'read': read,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AppNotificationRecord',
      if (id != null) 'id': id,
      'userKey': userKey,
      'iconKey': iconKey,
      'title': title,
      'body': body,
      'read': read,
      'createdAt': createdAt.toJson(),
    };
  }

  static AppNotificationRecordInclude include() {
    return AppNotificationRecordInclude._();
  }

  static AppNotificationRecordIncludeList includeList({
    _is.WhereExpressionBuilder<AppNotificationRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AppNotificationRecordTable>? orderBy,
    _is.OrderByListBuilder<AppNotificationRecordTable>? orderByList,
    AppNotificationRecordInclude? include,
  }) {
    return AppNotificationRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AppNotificationRecord.t),
      orderByList: orderByList?.call(AppNotificationRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AppNotificationRecordImpl extends AppNotificationRecord {
  _AppNotificationRecordImpl({
    int? id,
    required String userKey,
    required String iconKey,
    required String title,
    required String body,
    bool? read,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userKey: userKey,
         iconKey: iconKey,
         title: title,
         body: body,
         read: read,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AppNotificationRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AppNotificationRecord copyWith({
    Object? id = _Undefined,
    String? userKey,
    String? iconKey,
    String? title,
    String? body,
    bool? read,
    DateTime? createdAt,
  }) {
    return AppNotificationRecord(
      id: id is int? ? id : this.id,
      userKey: userKey ?? this.userKey,
      iconKey: iconKey ?? this.iconKey,
      title: title ?? this.title,
      body: body ?? this.body,
      read: read ?? this.read,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class AppNotificationRecordUpdateTable
    extends _is.UpdateTable<AppNotificationRecordTable> {
  AppNotificationRecordUpdateTable(super.table);

  _is.ColumnValue<String, String> userKey(String value) => _is.ColumnValue(
    table.userKey,
    value,
  );

  _is.ColumnValue<String, String> iconKey(String value) => _is.ColumnValue(
    table.iconKey,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> body(String value) => _is.ColumnValue(
    table.body,
    value,
  );

  _is.ColumnValue<bool, bool> read(bool value) => _is.ColumnValue(
    table.read,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class AppNotificationRecordTable extends _is.Table<int?> {
  AppNotificationRecordTable({super.tableRelation})
    : super(tableName: 'app_notification_record') {
    updateTable = AppNotificationRecordUpdateTable(this);
    userKey = _is.ColumnString(
      'userKey',
      this,
    );
    iconKey = _is.ColumnString(
      'iconKey',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    body = _is.ColumnString(
      'body',
      this,
    );
    read = _is.ColumnBool(
      'read',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final AppNotificationRecordUpdateTable updateTable;

  late final _is.ColumnString userKey;

  late final _is.ColumnString iconKey;

  late final _is.ColumnString title;

  late final _is.ColumnString body;

  late final _is.ColumnBool read;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userKey,
    iconKey,
    title,
    body,
    read,
    createdAt,
  ];
}

class AppNotificationRecordInclude extends _is.IncludeObject {
  AppNotificationRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => AppNotificationRecord.t;
}

class AppNotificationRecordIncludeList extends _is.IncludeList {
  AppNotificationRecordIncludeList._({
    _is.WhereExpressionBuilder<AppNotificationRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AppNotificationRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => AppNotificationRecord.t;
}

class AppNotificationRecordRepository {
  const AppNotificationRecordRepository._();

  /// Returns a list of [AppNotificationRecord]s matching the given query parameters.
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
  Future<List<AppNotificationRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AppNotificationRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AppNotificationRecordTable>? orderBy,
    _is.OrderByListBuilder<AppNotificationRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AppNotificationRecord>(
      where: where?.call(AppNotificationRecord.t),
      orderBy: orderBy?.call(AppNotificationRecord.t),
      orderByList: orderByList?.call(AppNotificationRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AppNotificationRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `AppNotificationRecord.t`.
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
  _ida.Stream<List<AppNotificationRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AppNotificationRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AppNotificationRecordTable>? orderBy,
    _is.OrderByListBuilder<AppNotificationRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AppNotificationRecord>(
      where: where?.call(AppNotificationRecord.t),
      orderBy: orderBy?.call(AppNotificationRecord.t),
      orderByList: orderByList?.call(AppNotificationRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AppNotificationRecord] matching the given query parameters.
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
  Future<AppNotificationRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AppNotificationRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<AppNotificationRecordTable>? orderBy,
    _is.OrderByListBuilder<AppNotificationRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AppNotificationRecord>(
      where: where?.call(AppNotificationRecord.t),
      orderBy: orderBy?.call(AppNotificationRecord.t),
      orderByList: orderByList?.call(AppNotificationRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AppNotificationRecord] by its [id] or null if no such row exists.
  Future<AppNotificationRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AppNotificationRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AppNotificationRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [AppNotificationRecord]s will have their `id` fields set.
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
  Future<List<AppNotificationRecord>> insert(
    _is.DatabaseSession session,
    List<AppNotificationRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AppNotificationRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AppNotificationRecord] and returns the inserted row.
  ///
  /// The returned [AppNotificationRecord] will have its `id` field set.
  Future<AppNotificationRecord> insertRow(
    _is.DatabaseSession session,
    AppNotificationRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AppNotificationRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AppNotificationRecord]s in the list and returns the resulting rows.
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
  /// The returned [AppNotificationRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AppNotificationRecord>> upsert(
    _is.DatabaseSession session,
    List<AppNotificationRecord> rows, {
    required _is.ColumnSelections<AppNotificationRecordTable> conflictColumns,
    _is.ColumnSelections<AppNotificationRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<AppNotificationRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AppNotificationRecord>(
      rows,
      conflictColumns: conflictColumns(AppNotificationRecord.t),
      updateColumns: updateColumns?.call(AppNotificationRecord.t),
      updateWhere: updateWhere?.call(AppNotificationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AppNotificationRecord] and returns the resulting row.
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
  /// The returned [AppNotificationRecord] will have its `id` field set.
  Future<AppNotificationRecord?> upsertRow(
    _is.DatabaseSession session,
    AppNotificationRecord row, {
    required _is.ColumnSelections<AppNotificationRecordTable> conflictColumns,
    _is.ColumnSelections<AppNotificationRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<AppNotificationRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AppNotificationRecord>(
      row,
      conflictColumns: conflictColumns(AppNotificationRecord.t),
      updateColumns: updateColumns?.call(AppNotificationRecord.t),
      updateWhere: updateWhere?.call(AppNotificationRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [AppNotificationRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AppNotificationRecord>> update(
    _is.DatabaseSession session,
    List<AppNotificationRecord> rows, {
    _is.ColumnSelections<AppNotificationRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AppNotificationRecord>(
      rows,
      columns: columns?.call(AppNotificationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AppNotificationRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AppNotificationRecord> updateRow(
    _is.DatabaseSession session,
    AppNotificationRecord row, {
    _is.ColumnSelections<AppNotificationRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AppNotificationRecord>(
      row,
      columns: columns?.call(AppNotificationRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AppNotificationRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AppNotificationRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<AppNotificationRecordUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AppNotificationRecord>(
      id,
      columnValues: columnValues(AppNotificationRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AppNotificationRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AppNotificationRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AppNotificationRecordUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<AppNotificationRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AppNotificationRecordTable>? orderBy,
    _is.OrderByListBuilder<AppNotificationRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AppNotificationRecord>(
      columnValues: columnValues(AppNotificationRecord.t.updateTable),
      where: where(AppNotificationRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AppNotificationRecord.t),
      orderByList: orderByList?.call(AppNotificationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AppNotificationRecord]s in the list and returns the deleted rows.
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
  Future<List<AppNotificationRecord>> delete(
    _is.DatabaseSession session,
    List<AppNotificationRecord> rows, {
    _is.OrderByBuilder<AppNotificationRecordTable>? orderBy,
    _is.OrderByListBuilder<AppNotificationRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AppNotificationRecord>(
      rows,
      orderBy: orderBy?.call(AppNotificationRecord.t),
      orderByList: orderByList?.call(AppNotificationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AppNotificationRecord].
  Future<AppNotificationRecord> deleteRow(
    _is.DatabaseSession session,
    AppNotificationRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AppNotificationRecord>(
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
  Future<List<AppNotificationRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AppNotificationRecordTable> where,
    _is.OrderByBuilder<AppNotificationRecordTable>? orderBy,
    _is.OrderByListBuilder<AppNotificationRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AppNotificationRecord>(
      where: where(AppNotificationRecord.t),
      orderBy: orderBy?.call(AppNotificationRecord.t),
      orderByList: orderByList?.call(AppNotificationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AppNotificationRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AppNotificationRecord>(
      where: where?.call(AppNotificationRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AppNotificationRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AppNotificationRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AppNotificationRecord>(
      where: where(AppNotificationRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
