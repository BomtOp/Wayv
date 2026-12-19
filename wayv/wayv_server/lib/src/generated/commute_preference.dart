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

abstract class CommutePreference
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CommutePreference._({
    this.id,
    required this.userKey,
    required this.pickupPlaceId,
    required this.dropPlaceId,
    required this.earliestMin,
    required this.latestMin,
    String? recurringDaysCsv,
    String? vehicle,
    double? maxWalkMeters,
    bool? womenOnly,
    DateTime? updatedAt,
  }) : recurringDaysCsv = recurringDaysCsv ?? '1,2,3,4,5',
       vehicle = vehicle ?? 'car',
       maxWalkMeters = maxWalkMeters ?? 400.0,
       womenOnly = womenOnly ?? false,
       updatedAt = updatedAt ?? DateTime.now();

  factory CommutePreference({
    int? id,
    required String userKey,
    required String pickupPlaceId,
    required String dropPlaceId,
    required int earliestMin,
    required int latestMin,
    String? recurringDaysCsv,
    String? vehicle,
    double? maxWalkMeters,
    bool? womenOnly,
    DateTime? updatedAt,
  }) = _CommutePreferenceImpl;

  factory CommutePreference.fromJson(Map<String, dynamic> jsonSerialization) {
    return CommutePreference(
      id: jsonSerialization['id'] as int?,
      userKey: jsonSerialization['userKey'] as String,
      pickupPlaceId: jsonSerialization['pickupPlaceId'] as String,
      dropPlaceId: jsonSerialization['dropPlaceId'] as String,
      earliestMin: jsonSerialization['earliestMin'] as int,
      latestMin: jsonSerialization['latestMin'] as int,
      recurringDaysCsv: jsonSerialization['recurringDaysCsv'] as String?,
      vehicle: jsonSerialization['vehicle'] as String?,
      maxWalkMeters: (jsonSerialization['maxWalkMeters'] as num?)?.toDouble(),
      womenOnly: jsonSerialization['womenOnly'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['womenOnly']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = CommutePreferenceTable();

  static const db = CommutePreferenceRepository._();

  @override
  int? id;

  String userKey;

  String pickupPlaceId;

  String dropPlaceId;

  int earliestMin;

  int latestMin;

  String recurringDaysCsv;

  String vehicle;

  double maxWalkMeters;

  bool womenOnly;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CommutePreference]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CommutePreference copyWith({
    int? id,
    String? userKey,
    String? pickupPlaceId,
    String? dropPlaceId,
    int? earliestMin,
    int? latestMin,
    String? recurringDaysCsv,
    String? vehicle,
    double? maxWalkMeters,
    bool? womenOnly,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CommutePreference',
      if (id != null) 'id': id,
      'userKey': userKey,
      'pickupPlaceId': pickupPlaceId,
      'dropPlaceId': dropPlaceId,
      'earliestMin': earliestMin,
      'latestMin': latestMin,
      'recurringDaysCsv': recurringDaysCsv,
      'vehicle': vehicle,
      'maxWalkMeters': maxWalkMeters,
      'womenOnly': womenOnly,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CommutePreference',
      if (id != null) 'id': id,
      'userKey': userKey,
      'pickupPlaceId': pickupPlaceId,
      'dropPlaceId': dropPlaceId,
      'earliestMin': earliestMin,
      'latestMin': latestMin,
      'recurringDaysCsv': recurringDaysCsv,
      'vehicle': vehicle,
      'maxWalkMeters': maxWalkMeters,
      'womenOnly': womenOnly,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static CommutePreferenceInclude include() {
    return CommutePreferenceInclude._();
  }

  static CommutePreferenceIncludeList includeList({
    _is.WhereExpressionBuilder<CommutePreferenceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommutePreferenceTable>? orderBy,
    _is.OrderByListBuilder<CommutePreferenceTable>? orderByList,
    CommutePreferenceInclude? include,
  }) {
    return CommutePreferenceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CommutePreference.t),
      orderByList: orderByList?.call(CommutePreference.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CommutePreferenceImpl extends CommutePreference {
  _CommutePreferenceImpl({
    int? id,
    required String userKey,
    required String pickupPlaceId,
    required String dropPlaceId,
    required int earliestMin,
    required int latestMin,
    String? recurringDaysCsv,
    String? vehicle,
    double? maxWalkMeters,
    bool? womenOnly,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         userKey: userKey,
         pickupPlaceId: pickupPlaceId,
         dropPlaceId: dropPlaceId,
         earliestMin: earliestMin,
         latestMin: latestMin,
         recurringDaysCsv: recurringDaysCsv,
         vehicle: vehicle,
         maxWalkMeters: maxWalkMeters,
         womenOnly: womenOnly,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [CommutePreference]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CommutePreference copyWith({
    Object? id = _Undefined,
    String? userKey,
    String? pickupPlaceId,
    String? dropPlaceId,
    int? earliestMin,
    int? latestMin,
    String? recurringDaysCsv,
    String? vehicle,
    double? maxWalkMeters,
    bool? womenOnly,
    DateTime? updatedAt,
  }) {
    return CommutePreference(
      id: id is int? ? id : this.id,
      userKey: userKey ?? this.userKey,
      pickupPlaceId: pickupPlaceId ?? this.pickupPlaceId,
      dropPlaceId: dropPlaceId ?? this.dropPlaceId,
      earliestMin: earliestMin ?? this.earliestMin,
      latestMin: latestMin ?? this.latestMin,
      recurringDaysCsv: recurringDaysCsv ?? this.recurringDaysCsv,
      vehicle: vehicle ?? this.vehicle,
      maxWalkMeters: maxWalkMeters ?? this.maxWalkMeters,
      womenOnly: womenOnly ?? this.womenOnly,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class CommutePreferenceUpdateTable
    extends _is.UpdateTable<CommutePreferenceTable> {
  CommutePreferenceUpdateTable(super.table);

  _is.ColumnValue<String, String> userKey(String value) => _is.ColumnValue(
    table.userKey,
    value,
  );

  _is.ColumnValue<String, String> pickupPlaceId(String value) =>
      _is.ColumnValue(
        table.pickupPlaceId,
        value,
      );

  _is.ColumnValue<String, String> dropPlaceId(String value) => _is.ColumnValue(
    table.dropPlaceId,
    value,
  );

  _is.ColumnValue<int, int> earliestMin(int value) => _is.ColumnValue(
    table.earliestMin,
    value,
  );

  _is.ColumnValue<int, int> latestMin(int value) => _is.ColumnValue(
    table.latestMin,
    value,
  );

  _is.ColumnValue<String, String> recurringDaysCsv(String value) =>
      _is.ColumnValue(
        table.recurringDaysCsv,
        value,
      );

  _is.ColumnValue<String, String> vehicle(String value) => _is.ColumnValue(
    table.vehicle,
    value,
  );

  _is.ColumnValue<double, double> maxWalkMeters(double value) =>
      _is.ColumnValue(
        table.maxWalkMeters,
        value,
      );

  _is.ColumnValue<bool, bool> womenOnly(bool value) => _is.ColumnValue(
    table.womenOnly,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class CommutePreferenceTable extends _is.Table<int?> {
  CommutePreferenceTable({super.tableRelation})
    : super(tableName: 'commute_preference') {
    updateTable = CommutePreferenceUpdateTable(this);
    userKey = _is.ColumnString(
      'userKey',
      this,
    );
    pickupPlaceId = _is.ColumnString(
      'pickupPlaceId',
      this,
    );
    dropPlaceId = _is.ColumnString(
      'dropPlaceId',
      this,
    );
    earliestMin = _is.ColumnInt(
      'earliestMin',
      this,
    );
    latestMin = _is.ColumnInt(
      'latestMin',
      this,
    );
    recurringDaysCsv = _is.ColumnString(
      'recurringDaysCsv',
      this,
      hasDefault: true,
    );
    vehicle = _is.ColumnString(
      'vehicle',
      this,
      hasDefault: true,
    );
    maxWalkMeters = _is.ColumnDouble(
      'maxWalkMeters',
      this,
      hasDefault: true,
    );
    womenOnly = _is.ColumnBool(
      'womenOnly',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final CommutePreferenceUpdateTable updateTable;

  late final _is.ColumnString userKey;

  late final _is.ColumnString pickupPlaceId;

  late final _is.ColumnString dropPlaceId;

  late final _is.ColumnInt earliestMin;

  late final _is.ColumnInt latestMin;

  late final _is.ColumnString recurringDaysCsv;

  late final _is.ColumnString vehicle;

  late final _is.ColumnDouble maxWalkMeters;

  late final _is.ColumnBool womenOnly;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    userKey,
    pickupPlaceId,
    dropPlaceId,
    earliestMin,
    latestMin,
    recurringDaysCsv,
    vehicle,
    maxWalkMeters,
    womenOnly,
    updatedAt,
  ];
}

class CommutePreferenceInclude extends _is.IncludeObject {
  CommutePreferenceInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CommutePreference.t;
}

class CommutePreferenceIncludeList extends _is.IncludeList {
  CommutePreferenceIncludeList._({
    _is.WhereExpressionBuilder<CommutePreferenceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CommutePreference.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CommutePreference.t;
}

class CommutePreferenceRepository {
  const CommutePreferenceRepository._();

  /// Returns a list of [CommutePreference]s matching the given query parameters.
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
  Future<List<CommutePreference>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommutePreferenceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommutePreferenceTable>? orderBy,
    _is.OrderByListBuilder<CommutePreferenceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CommutePreference>(
      where: where?.call(CommutePreference.t),
      orderBy: orderBy?.call(CommutePreference.t),
      orderByList: orderByList?.call(CommutePreference.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CommutePreference]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CommutePreference.t`.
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
  _ida.Stream<List<CommutePreference>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommutePreferenceTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommutePreferenceTable>? orderBy,
    _is.OrderByListBuilder<CommutePreferenceTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CommutePreference>(
      where: where?.call(CommutePreference.t),
      orderBy: orderBy?.call(CommutePreference.t),
      orderByList: orderByList?.call(CommutePreference.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CommutePreference] matching the given query parameters.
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
  Future<CommutePreference?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommutePreferenceTable>? where,
    int? offset,
    _is.OrderByBuilder<CommutePreferenceTable>? orderBy,
    _is.OrderByListBuilder<CommutePreferenceTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CommutePreference>(
      where: where?.call(CommutePreference.t),
      orderBy: orderBy?.call(CommutePreference.t),
      orderByList: orderByList?.call(CommutePreference.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CommutePreference] by its [id] or null if no such row exists.
  Future<CommutePreference?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CommutePreference>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CommutePreference]s in the list and returns the inserted rows.
  ///
  /// The returned [CommutePreference]s will have their `id` fields set.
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
  Future<List<CommutePreference>> insert(
    _is.DatabaseSession session,
    List<CommutePreference> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CommutePreference>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CommutePreference] and returns the inserted row.
  ///
  /// The returned [CommutePreference] will have its `id` field set.
  Future<CommutePreference> insertRow(
    _is.DatabaseSession session,
    CommutePreference row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CommutePreference>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CommutePreference]s in the list and returns the resulting rows.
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
  /// The returned [CommutePreference]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CommutePreference>> upsert(
    _is.DatabaseSession session,
    List<CommutePreference> rows, {
    required _is.ColumnSelections<CommutePreferenceTable> conflictColumns,
    _is.ColumnSelections<CommutePreferenceTable>? updateColumns,
    _is.WhereExpressionBuilder<CommutePreferenceTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CommutePreference>(
      rows,
      conflictColumns: conflictColumns(CommutePreference.t),
      updateColumns: updateColumns?.call(CommutePreference.t),
      updateWhere: updateWhere?.call(CommutePreference.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CommutePreference] and returns the resulting row.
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
  /// The returned [CommutePreference] will have its `id` field set.
  Future<CommutePreference?> upsertRow(
    _is.DatabaseSession session,
    CommutePreference row, {
    required _is.ColumnSelections<CommutePreferenceTable> conflictColumns,
    _is.ColumnSelections<CommutePreferenceTable>? updateColumns,
    _is.WhereExpressionBuilder<CommutePreferenceTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CommutePreference>(
      row,
      conflictColumns: conflictColumns(CommutePreference.t),
      updateColumns: updateColumns?.call(CommutePreference.t),
      updateWhere: updateWhere?.call(CommutePreference.t),
      transaction: transaction,
    );
  }

  /// Updates all [CommutePreference]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CommutePreference>> update(
    _is.DatabaseSession session,
    List<CommutePreference> rows, {
    _is.ColumnSelections<CommutePreferenceTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CommutePreference>(
      rows,
      columns: columns?.call(CommutePreference.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CommutePreference]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CommutePreference> updateRow(
    _is.DatabaseSession session,
    CommutePreference row, {
    _is.ColumnSelections<CommutePreferenceTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CommutePreference>(
      row,
      columns: columns?.call(CommutePreference.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CommutePreference] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CommutePreference?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CommutePreferenceUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CommutePreference>(
      id,
      columnValues: columnValues(CommutePreference.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CommutePreference]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CommutePreference>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CommutePreferenceUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CommutePreferenceTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommutePreferenceTable>? orderBy,
    _is.OrderByListBuilder<CommutePreferenceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CommutePreference>(
      columnValues: columnValues(CommutePreference.t.updateTable),
      where: where(CommutePreference.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CommutePreference.t),
      orderByList: orderByList?.call(CommutePreference.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CommutePreference]s in the list and returns the deleted rows.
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
  Future<List<CommutePreference>> delete(
    _is.DatabaseSession session,
    List<CommutePreference> rows, {
    _is.OrderByBuilder<CommutePreferenceTable>? orderBy,
    _is.OrderByListBuilder<CommutePreferenceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CommutePreference>(
      rows,
      orderBy: orderBy?.call(CommutePreference.t),
      orderByList: orderByList?.call(CommutePreference.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CommutePreference].
  Future<CommutePreference> deleteRow(
    _is.DatabaseSession session,
    CommutePreference row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CommutePreference>(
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
  Future<List<CommutePreference>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CommutePreferenceTable> where,
    _is.OrderByBuilder<CommutePreferenceTable>? orderBy,
    _is.OrderByListBuilder<CommutePreferenceTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CommutePreference>(
      where: where(CommutePreference.t),
      orderBy: orderBy?.call(CommutePreference.t),
      orderByList: orderByList?.call(CommutePreference.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommutePreferenceTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CommutePreference>(
      where: where?.call(CommutePreference.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CommutePreference] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CommutePreferenceTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CommutePreference>(
      where: where(CommutePreference.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
