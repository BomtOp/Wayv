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

abstract class RideMemberRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideMemberRecord._({
    this.id,
    required this.rideGroupId,
    required this.riderUserKey,
    required this.riderName,
    required this.pickupLat,
    required this.pickupLng,
    required this.dropLat,
    required this.dropLng,
    required this.pickupEta,
    double? inCarKm,
    int? sharedRupees,
    int? detourRupees,
    int? totalRupees,
    bool? committed,
    bool? noShow,
    this.ratingGiven,
  }) : inCarKm = inCarKm ?? 0.0,
       sharedRupees = sharedRupees ?? 0,
       detourRupees = detourRupees ?? 0,
       totalRupees = totalRupees ?? 0,
       committed = committed ?? false,
       noShow = noShow ?? false;

  factory RideMemberRecord({
    int? id,
    required int rideGroupId,
    required String riderUserKey,
    required String riderName,
    required double pickupLat,
    required double pickupLng,
    required double dropLat,
    required double dropLng,
    required DateTime pickupEta,
    double? inCarKm,
    int? sharedRupees,
    int? detourRupees,
    int? totalRupees,
    bool? committed,
    bool? noShow,
    int? ratingGiven,
  }) = _RideMemberRecordImpl;

  factory RideMemberRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideMemberRecord(
      id: jsonSerialization['id'] as int?,
      rideGroupId: jsonSerialization['rideGroupId'] as int,
      riderUserKey: jsonSerialization['riderUserKey'] as String,
      riderName: jsonSerialization['riderName'] as String,
      pickupLat: (jsonSerialization['pickupLat'] as num).toDouble(),
      pickupLng: (jsonSerialization['pickupLng'] as num).toDouble(),
      dropLat: (jsonSerialization['dropLat'] as num).toDouble(),
      dropLng: (jsonSerialization['dropLng'] as num).toDouble(),
      pickupEta: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['pickupEta'],
      ),
      inCarKm: (jsonSerialization['inCarKm'] as num?)?.toDouble(),
      sharedRupees: jsonSerialization['sharedRupees'] as int?,
      detourRupees: jsonSerialization['detourRupees'] as int?,
      totalRupees: jsonSerialization['totalRupees'] as int?,
      committed: jsonSerialization['committed'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['committed']),
      noShow: jsonSerialization['noShow'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['noShow']),
      ratingGiven: jsonSerialization['ratingGiven'] as int?,
    );
  }

  static final t = RideMemberRecordTable();

  static const db = RideMemberRecordRepository._();

  @override
  int? id;

  int rideGroupId;

  String riderUserKey;

  String riderName;

  double pickupLat;

  double pickupLng;

  double dropLat;

  double dropLng;

  DateTime pickupEta;

  double inCarKm;

  int sharedRupees;

  int detourRupees;

  int totalRupees;

  bool committed;

  bool noShow;

  int? ratingGiven;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideMemberRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideMemberRecord copyWith({
    int? id,
    int? rideGroupId,
    String? riderUserKey,
    String? riderName,
    double? pickupLat,
    double? pickupLng,
    double? dropLat,
    double? dropLng,
    DateTime? pickupEta,
    double? inCarKm,
    int? sharedRupees,
    int? detourRupees,
    int? totalRupees,
    bool? committed,
    bool? noShow,
    int? ratingGiven,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideMemberRecord',
      if (id != null) 'id': id,
      'rideGroupId': rideGroupId,
      'riderUserKey': riderUserKey,
      'riderName': riderName,
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'dropLat': dropLat,
      'dropLng': dropLng,
      'pickupEta': pickupEta.toJson(),
      'inCarKm': inCarKm,
      'sharedRupees': sharedRupees,
      'detourRupees': detourRupees,
      'totalRupees': totalRupees,
      'committed': committed,
      'noShow': noShow,
      if (ratingGiven != null) 'ratingGiven': ratingGiven,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideMemberRecord',
      if (id != null) 'id': id,
      'rideGroupId': rideGroupId,
      'riderUserKey': riderUserKey,
      'riderName': riderName,
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'dropLat': dropLat,
      'dropLng': dropLng,
      'pickupEta': pickupEta.toJson(),
      'inCarKm': inCarKm,
      'sharedRupees': sharedRupees,
      'detourRupees': detourRupees,
      'totalRupees': totalRupees,
      'committed': committed,
      'noShow': noShow,
      if (ratingGiven != null) 'ratingGiven': ratingGiven,
    };
  }

  static RideMemberRecordInclude include() {
    return RideMemberRecordInclude._();
  }

  static RideMemberRecordIncludeList includeList({
    _is.WhereExpressionBuilder<RideMemberRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideMemberRecordTable>? orderBy,
    _is.OrderByListBuilder<RideMemberRecordTable>? orderByList,
    RideMemberRecordInclude? include,
  }) {
    return RideMemberRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideMemberRecord.t),
      orderByList: orderByList?.call(RideMemberRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideMemberRecordImpl extends RideMemberRecord {
  _RideMemberRecordImpl({
    int? id,
    required int rideGroupId,
    required String riderUserKey,
    required String riderName,
    required double pickupLat,
    required double pickupLng,
    required double dropLat,
    required double dropLng,
    required DateTime pickupEta,
    double? inCarKm,
    int? sharedRupees,
    int? detourRupees,
    int? totalRupees,
    bool? committed,
    bool? noShow,
    int? ratingGiven,
  }) : super._(
         id: id,
         rideGroupId: rideGroupId,
         riderUserKey: riderUserKey,
         riderName: riderName,
         pickupLat: pickupLat,
         pickupLng: pickupLng,
         dropLat: dropLat,
         dropLng: dropLng,
         pickupEta: pickupEta,
         inCarKm: inCarKm,
         sharedRupees: sharedRupees,
         detourRupees: detourRupees,
         totalRupees: totalRupees,
         committed: committed,
         noShow: noShow,
         ratingGiven: ratingGiven,
       );

  /// Returns a shallow copy of this [RideMemberRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideMemberRecord copyWith({
    Object? id = _Undefined,
    int? rideGroupId,
    String? riderUserKey,
    String? riderName,
    double? pickupLat,
    double? pickupLng,
    double? dropLat,
    double? dropLng,
    DateTime? pickupEta,
    double? inCarKm,
    int? sharedRupees,
    int? detourRupees,
    int? totalRupees,
    bool? committed,
    bool? noShow,
    Object? ratingGiven = _Undefined,
  }) {
    return RideMemberRecord(
      id: id is int? ? id : this.id,
      rideGroupId: rideGroupId ?? this.rideGroupId,
      riderUserKey: riderUserKey ?? this.riderUserKey,
      riderName: riderName ?? this.riderName,
      pickupLat: pickupLat ?? this.pickupLat,
      pickupLng: pickupLng ?? this.pickupLng,
      dropLat: dropLat ?? this.dropLat,
      dropLng: dropLng ?? this.dropLng,
      pickupEta: pickupEta ?? this.pickupEta,
      inCarKm: inCarKm ?? this.inCarKm,
      sharedRupees: sharedRupees ?? this.sharedRupees,
      detourRupees: detourRupees ?? this.detourRupees,
      totalRupees: totalRupees ?? this.totalRupees,
      committed: committed ?? this.committed,
      noShow: noShow ?? this.noShow,
      ratingGiven: ratingGiven is int? ? ratingGiven : this.ratingGiven,
    );
  }
}

class RideMemberRecordUpdateTable
    extends _is.UpdateTable<RideMemberRecordTable> {
  RideMemberRecordUpdateTable(super.table);

  _is.ColumnValue<int, int> rideGroupId(int value) => _is.ColumnValue(
    table.rideGroupId,
    value,
  );

  _is.ColumnValue<String, String> riderUserKey(String value) => _is.ColumnValue(
    table.riderUserKey,
    value,
  );

  _is.ColumnValue<String, String> riderName(String value) => _is.ColumnValue(
    table.riderName,
    value,
  );

  _is.ColumnValue<double, double> pickupLat(double value) => _is.ColumnValue(
    table.pickupLat,
    value,
  );

  _is.ColumnValue<double, double> pickupLng(double value) => _is.ColumnValue(
    table.pickupLng,
    value,
  );

  _is.ColumnValue<double, double> dropLat(double value) => _is.ColumnValue(
    table.dropLat,
    value,
  );

  _is.ColumnValue<double, double> dropLng(double value) => _is.ColumnValue(
    table.dropLng,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> pickupEta(DateTime value) =>
      _is.ColumnValue(
        table.pickupEta,
        value,
      );

  _is.ColumnValue<double, double> inCarKm(double value) => _is.ColumnValue(
    table.inCarKm,
    value,
  );

  _is.ColumnValue<int, int> sharedRupees(int value) => _is.ColumnValue(
    table.sharedRupees,
    value,
  );

  _is.ColumnValue<int, int> detourRupees(int value) => _is.ColumnValue(
    table.detourRupees,
    value,
  );

  _is.ColumnValue<int, int> totalRupees(int value) => _is.ColumnValue(
    table.totalRupees,
    value,
  );

  _is.ColumnValue<bool, bool> committed(bool value) => _is.ColumnValue(
    table.committed,
    value,
  );

  _is.ColumnValue<bool, bool> noShow(bool value) => _is.ColumnValue(
    table.noShow,
    value,
  );

  _is.ColumnValue<int, int> ratingGiven(int? value) => _is.ColumnValue(
    table.ratingGiven,
    value,
  );
}

class RideMemberRecordTable extends _is.Table<int?> {
  RideMemberRecordTable({super.tableRelation})
    : super(tableName: 'ride_member_record') {
    updateTable = RideMemberRecordUpdateTable(this);
    rideGroupId = _is.ColumnInt(
      'rideGroupId',
      this,
    );
    riderUserKey = _is.ColumnString(
      'riderUserKey',
      this,
    );
    riderName = _is.ColumnString(
      'riderName',
      this,
    );
    pickupLat = _is.ColumnDouble(
      'pickupLat',
      this,
    );
    pickupLng = _is.ColumnDouble(
      'pickupLng',
      this,
    );
    dropLat = _is.ColumnDouble(
      'dropLat',
      this,
    );
    dropLng = _is.ColumnDouble(
      'dropLng',
      this,
    );
    pickupEta = _is.ColumnDateTime(
      'pickupEta',
      this,
    );
    inCarKm = _is.ColumnDouble(
      'inCarKm',
      this,
      hasDefault: true,
    );
    sharedRupees = _is.ColumnInt(
      'sharedRupees',
      this,
      hasDefault: true,
    );
    detourRupees = _is.ColumnInt(
      'detourRupees',
      this,
      hasDefault: true,
    );
    totalRupees = _is.ColumnInt(
      'totalRupees',
      this,
      hasDefault: true,
    );
    committed = _is.ColumnBool(
      'committed',
      this,
      hasDefault: true,
    );
    noShow = _is.ColumnBool(
      'noShow',
      this,
      hasDefault: true,
    );
    ratingGiven = _is.ColumnInt(
      'ratingGiven',
      this,
    );
  }

  late final RideMemberRecordUpdateTable updateTable;

  late final _is.ColumnInt rideGroupId;

  late final _is.ColumnString riderUserKey;

  late final _is.ColumnString riderName;

  late final _is.ColumnDouble pickupLat;

  late final _is.ColumnDouble pickupLng;

  late final _is.ColumnDouble dropLat;

  late final _is.ColumnDouble dropLng;

  late final _is.ColumnDateTime pickupEta;

  late final _is.ColumnDouble inCarKm;

  late final _is.ColumnInt sharedRupees;

  late final _is.ColumnInt detourRupees;

  late final _is.ColumnInt totalRupees;

  late final _is.ColumnBool committed;

  late final _is.ColumnBool noShow;

  late final _is.ColumnInt ratingGiven;

  @override
  List<_is.Column> get columns => [
    id,
    rideGroupId,
    riderUserKey,
    riderName,
    pickupLat,
    pickupLng,
    dropLat,
    dropLng,
    pickupEta,
    inCarKm,
    sharedRupees,
    detourRupees,
    totalRupees,
    committed,
    noShow,
    ratingGiven,
  ];
}

class RideMemberRecordInclude extends _is.IncludeObject {
  RideMemberRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideMemberRecord.t;
}

class RideMemberRecordIncludeList extends _is.IncludeList {
  RideMemberRecordIncludeList._({
    _is.WhereExpressionBuilder<RideMemberRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideMemberRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideMemberRecord.t;
}

class RideMemberRecordRepository {
  const RideMemberRecordRepository._();

  /// Returns a list of [RideMemberRecord]s matching the given query parameters.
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
  Future<List<RideMemberRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideMemberRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideMemberRecordTable>? orderBy,
    _is.OrderByListBuilder<RideMemberRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideMemberRecord>(
      where: where?.call(RideMemberRecord.t),
      orderBy: orderBy?.call(RideMemberRecord.t),
      orderByList: orderByList?.call(RideMemberRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideMemberRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideMemberRecord.t`.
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
  _ida.Stream<List<RideMemberRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideMemberRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideMemberRecordTable>? orderBy,
    _is.OrderByListBuilder<RideMemberRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideMemberRecord>(
      where: where?.call(RideMemberRecord.t),
      orderBy: orderBy?.call(RideMemberRecord.t),
      orderByList: orderByList?.call(RideMemberRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideMemberRecord] matching the given query parameters.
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
  Future<RideMemberRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideMemberRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<RideMemberRecordTable>? orderBy,
    _is.OrderByListBuilder<RideMemberRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideMemberRecord>(
      where: where?.call(RideMemberRecord.t),
      orderBy: orderBy?.call(RideMemberRecord.t),
      orderByList: orderByList?.call(RideMemberRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideMemberRecord] by its [id] or null if no such row exists.
  Future<RideMemberRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideMemberRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideMemberRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [RideMemberRecord]s will have their `id` fields set.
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
  Future<List<RideMemberRecord>> insert(
    _is.DatabaseSession session,
    List<RideMemberRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideMemberRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideMemberRecord] and returns the inserted row.
  ///
  /// The returned [RideMemberRecord] will have its `id` field set.
  Future<RideMemberRecord> insertRow(
    _is.DatabaseSession session,
    RideMemberRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideMemberRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideMemberRecord]s in the list and returns the resulting rows.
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
  /// The returned [RideMemberRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideMemberRecord>> upsert(
    _is.DatabaseSession session,
    List<RideMemberRecord> rows, {
    required _is.ColumnSelections<RideMemberRecordTable> conflictColumns,
    _is.ColumnSelections<RideMemberRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<RideMemberRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideMemberRecord>(
      rows,
      conflictColumns: conflictColumns(RideMemberRecord.t),
      updateColumns: updateColumns?.call(RideMemberRecord.t),
      updateWhere: updateWhere?.call(RideMemberRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideMemberRecord] and returns the resulting row.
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
  /// The returned [RideMemberRecord] will have its `id` field set.
  Future<RideMemberRecord?> upsertRow(
    _is.DatabaseSession session,
    RideMemberRecord row, {
    required _is.ColumnSelections<RideMemberRecordTable> conflictColumns,
    _is.ColumnSelections<RideMemberRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<RideMemberRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideMemberRecord>(
      row,
      conflictColumns: conflictColumns(RideMemberRecord.t),
      updateColumns: updateColumns?.call(RideMemberRecord.t),
      updateWhere: updateWhere?.call(RideMemberRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideMemberRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideMemberRecord>> update(
    _is.DatabaseSession session,
    List<RideMemberRecord> rows, {
    _is.ColumnSelections<RideMemberRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideMemberRecord>(
      rows,
      columns: columns?.call(RideMemberRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideMemberRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideMemberRecord> updateRow(
    _is.DatabaseSession session,
    RideMemberRecord row, {
    _is.ColumnSelections<RideMemberRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideMemberRecord>(
      row,
      columns: columns?.call(RideMemberRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideMemberRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideMemberRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideMemberRecordUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideMemberRecord>(
      id,
      columnValues: columnValues(RideMemberRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideMemberRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideMemberRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideMemberRecordUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<RideMemberRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideMemberRecordTable>? orderBy,
    _is.OrderByListBuilder<RideMemberRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideMemberRecord>(
      columnValues: columnValues(RideMemberRecord.t.updateTable),
      where: where(RideMemberRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideMemberRecord.t),
      orderByList: orderByList?.call(RideMemberRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideMemberRecord]s in the list and returns the deleted rows.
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
  Future<List<RideMemberRecord>> delete(
    _is.DatabaseSession session,
    List<RideMemberRecord> rows, {
    _is.OrderByBuilder<RideMemberRecordTable>? orderBy,
    _is.OrderByListBuilder<RideMemberRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideMemberRecord>(
      rows,
      orderBy: orderBy?.call(RideMemberRecord.t),
      orderByList: orderByList?.call(RideMemberRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideMemberRecord].
  Future<RideMemberRecord> deleteRow(
    _is.DatabaseSession session,
    RideMemberRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideMemberRecord>(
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
  Future<List<RideMemberRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideMemberRecordTable> where,
    _is.OrderByBuilder<RideMemberRecordTable>? orderBy,
    _is.OrderByListBuilder<RideMemberRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideMemberRecord>(
      where: where(RideMemberRecord.t),
      orderBy: orderBy?.call(RideMemberRecord.t),
      orderByList: orderByList?.call(RideMemberRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideMemberRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideMemberRecord>(
      where: where?.call(RideMemberRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideMemberRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideMemberRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideMemberRecord>(
      where: where(RideMemberRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
