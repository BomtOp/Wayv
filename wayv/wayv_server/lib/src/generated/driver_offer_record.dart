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

abstract class DriverOfferRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  DriverOfferRecord._({
    this.id,
    required this.offerKey,
    required this.driverUserKey,
    required this.driverName,
    required this.originLat,
    required this.originLng,
    required this.destLat,
    required this.destLng,
    required this.departureAt,
    required this.seats,
    String? vehicle,
    int? maxDetourMin,
    String? gender,
    bool? womenOnly,
    String? recurringDaysCsv,
    double? kmPerLitre,
    this.communitySlug,
    bool? active,
  }) : vehicle = vehicle ?? 'car',
       maxDetourMin = maxDetourMin ?? 10,
       gender = gender ?? 'undisclosed',
       womenOnly = womenOnly ?? false,
       recurringDaysCsv = recurringDaysCsv ?? '1,2,3,4,5',
       kmPerLitre = kmPerLitre ?? 16.0,
       active = active ?? true;

  factory DriverOfferRecord({
    int? id,
    required String offerKey,
    required String driverUserKey,
    required String driverName,
    required double originLat,
    required double originLng,
    required double destLat,
    required double destLng,
    required DateTime departureAt,
    required int seats,
    String? vehicle,
    int? maxDetourMin,
    String? gender,
    bool? womenOnly,
    String? recurringDaysCsv,
    double? kmPerLitre,
    String? communitySlug,
    bool? active,
  }) = _DriverOfferRecordImpl;

  factory DriverOfferRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return DriverOfferRecord(
      id: jsonSerialization['id'] as int?,
      offerKey: jsonSerialization['offerKey'] as String,
      driverUserKey: jsonSerialization['driverUserKey'] as String,
      driverName: jsonSerialization['driverName'] as String,
      originLat: (jsonSerialization['originLat'] as num).toDouble(),
      originLng: (jsonSerialization['originLng'] as num).toDouble(),
      destLat: (jsonSerialization['destLat'] as num).toDouble(),
      destLng: (jsonSerialization['destLng'] as num).toDouble(),
      departureAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['departureAt'],
      ),
      seats: jsonSerialization['seats'] as int,
      vehicle: jsonSerialization['vehicle'] as String?,
      maxDetourMin: jsonSerialization['maxDetourMin'] as int?,
      gender: jsonSerialization['gender'] as String?,
      womenOnly: jsonSerialization['womenOnly'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['womenOnly']),
      recurringDaysCsv: jsonSerialization['recurringDaysCsv'] as String?,
      kmPerLitre: (jsonSerialization['kmPerLitre'] as num?)?.toDouble(),
      communitySlug: jsonSerialization['communitySlug'] as String?,
      active: jsonSerialization['active'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['active']),
    );
  }

  static final t = DriverOfferRecordTable();

  static const db = DriverOfferRecordRepository._();

  @override
  int? id;

  String offerKey;

  String driverUserKey;

  String driverName;

  double originLat;

  double originLng;

  double destLat;

  double destLng;

  DateTime departureAt;

  int seats;

  String vehicle;

  int maxDetourMin;

  String gender;

  bool womenOnly;

  String recurringDaysCsv;

  double kmPerLitre;

  String? communitySlug;

  bool active;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [DriverOfferRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  DriverOfferRecord copyWith({
    int? id,
    String? offerKey,
    String? driverUserKey,
    String? driverName,
    double? originLat,
    double? originLng,
    double? destLat,
    double? destLng,
    DateTime? departureAt,
    int? seats,
    String? vehicle,
    int? maxDetourMin,
    String? gender,
    bool? womenOnly,
    String? recurringDaysCsv,
    double? kmPerLitre,
    String? communitySlug,
    bool? active,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DriverOfferRecord',
      if (id != null) 'id': id,
      'offerKey': offerKey,
      'driverUserKey': driverUserKey,
      'driverName': driverName,
      'originLat': originLat,
      'originLng': originLng,
      'destLat': destLat,
      'destLng': destLng,
      'departureAt': departureAt.toJson(),
      'seats': seats,
      'vehicle': vehicle,
      'maxDetourMin': maxDetourMin,
      'gender': gender,
      'womenOnly': womenOnly,
      'recurringDaysCsv': recurringDaysCsv,
      'kmPerLitre': kmPerLitre,
      if (communitySlug != null) 'communitySlug': communitySlug,
      'active': active,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DriverOfferRecord',
      if (id != null) 'id': id,
      'offerKey': offerKey,
      'driverUserKey': driverUserKey,
      'driverName': driverName,
      'originLat': originLat,
      'originLng': originLng,
      'destLat': destLat,
      'destLng': destLng,
      'departureAt': departureAt.toJson(),
      'seats': seats,
      'vehicle': vehicle,
      'maxDetourMin': maxDetourMin,
      'gender': gender,
      'womenOnly': womenOnly,
      'recurringDaysCsv': recurringDaysCsv,
      'kmPerLitre': kmPerLitre,
      if (communitySlug != null) 'communitySlug': communitySlug,
      'active': active,
    };
  }

  static DriverOfferRecordInclude include() {
    return DriverOfferRecordInclude._();
  }

  static DriverOfferRecordIncludeList includeList({
    _is.WhereExpressionBuilder<DriverOfferRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DriverOfferRecordTable>? orderBy,
    _is.OrderByListBuilder<DriverOfferRecordTable>? orderByList,
    DriverOfferRecordInclude? include,
  }) {
    return DriverOfferRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DriverOfferRecord.t),
      orderByList: orderByList?.call(DriverOfferRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DriverOfferRecordImpl extends DriverOfferRecord {
  _DriverOfferRecordImpl({
    int? id,
    required String offerKey,
    required String driverUserKey,
    required String driverName,
    required double originLat,
    required double originLng,
    required double destLat,
    required double destLng,
    required DateTime departureAt,
    required int seats,
    String? vehicle,
    int? maxDetourMin,
    String? gender,
    bool? womenOnly,
    String? recurringDaysCsv,
    double? kmPerLitre,
    String? communitySlug,
    bool? active,
  }) : super._(
         id: id,
         offerKey: offerKey,
         driverUserKey: driverUserKey,
         driverName: driverName,
         originLat: originLat,
         originLng: originLng,
         destLat: destLat,
         destLng: destLng,
         departureAt: departureAt,
         seats: seats,
         vehicle: vehicle,
         maxDetourMin: maxDetourMin,
         gender: gender,
         womenOnly: womenOnly,
         recurringDaysCsv: recurringDaysCsv,
         kmPerLitre: kmPerLitre,
         communitySlug: communitySlug,
         active: active,
       );

  /// Returns a shallow copy of this [DriverOfferRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  DriverOfferRecord copyWith({
    Object? id = _Undefined,
    String? offerKey,
    String? driverUserKey,
    String? driverName,
    double? originLat,
    double? originLng,
    double? destLat,
    double? destLng,
    DateTime? departureAt,
    int? seats,
    String? vehicle,
    int? maxDetourMin,
    String? gender,
    bool? womenOnly,
    String? recurringDaysCsv,
    double? kmPerLitre,
    Object? communitySlug = _Undefined,
    bool? active,
  }) {
    return DriverOfferRecord(
      id: id is int? ? id : this.id,
      offerKey: offerKey ?? this.offerKey,
      driverUserKey: driverUserKey ?? this.driverUserKey,
      driverName: driverName ?? this.driverName,
      originLat: originLat ?? this.originLat,
      originLng: originLng ?? this.originLng,
      destLat: destLat ?? this.destLat,
      destLng: destLng ?? this.destLng,
      departureAt: departureAt ?? this.departureAt,
      seats: seats ?? this.seats,
      vehicle: vehicle ?? this.vehicle,
      maxDetourMin: maxDetourMin ?? this.maxDetourMin,
      gender: gender ?? this.gender,
      womenOnly: womenOnly ?? this.womenOnly,
      recurringDaysCsv: recurringDaysCsv ?? this.recurringDaysCsv,
      kmPerLitre: kmPerLitre ?? this.kmPerLitre,
      communitySlug: communitySlug is String?
          ? communitySlug
          : this.communitySlug,
      active: active ?? this.active,
    );
  }
}

class DriverOfferRecordUpdateTable
    extends _is.UpdateTable<DriverOfferRecordTable> {
  DriverOfferRecordUpdateTable(super.table);

  _is.ColumnValue<String, String> offerKey(String value) => _is.ColumnValue(
    table.offerKey,
    value,
  );

  _is.ColumnValue<String, String> driverUserKey(String value) =>
      _is.ColumnValue(
        table.driverUserKey,
        value,
      );

  _is.ColumnValue<String, String> driverName(String value) => _is.ColumnValue(
    table.driverName,
    value,
  );

  _is.ColumnValue<double, double> originLat(double value) => _is.ColumnValue(
    table.originLat,
    value,
  );

  _is.ColumnValue<double, double> originLng(double value) => _is.ColumnValue(
    table.originLng,
    value,
  );

  _is.ColumnValue<double, double> destLat(double value) => _is.ColumnValue(
    table.destLat,
    value,
  );

  _is.ColumnValue<double, double> destLng(double value) => _is.ColumnValue(
    table.destLng,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> departureAt(DateTime value) =>
      _is.ColumnValue(
        table.departureAt,
        value,
      );

  _is.ColumnValue<int, int> seats(int value) => _is.ColumnValue(
    table.seats,
    value,
  );

  _is.ColumnValue<String, String> vehicle(String value) => _is.ColumnValue(
    table.vehicle,
    value,
  );

  _is.ColumnValue<int, int> maxDetourMin(int value) => _is.ColumnValue(
    table.maxDetourMin,
    value,
  );

  _is.ColumnValue<String, String> gender(String value) => _is.ColumnValue(
    table.gender,
    value,
  );

  _is.ColumnValue<bool, bool> womenOnly(bool value) => _is.ColumnValue(
    table.womenOnly,
    value,
  );

  _is.ColumnValue<String, String> recurringDaysCsv(String value) =>
      _is.ColumnValue(
        table.recurringDaysCsv,
        value,
      );

  _is.ColumnValue<double, double> kmPerLitre(double value) => _is.ColumnValue(
    table.kmPerLitre,
    value,
  );

  _is.ColumnValue<String, String> communitySlug(String? value) =>
      _is.ColumnValue(
        table.communitySlug,
        value,
      );

  _is.ColumnValue<bool, bool> active(bool value) => _is.ColumnValue(
    table.active,
    value,
  );
}

class DriverOfferRecordTable extends _is.Table<int?> {
  DriverOfferRecordTable({super.tableRelation})
    : super(tableName: 'driver_offer_record') {
    updateTable = DriverOfferRecordUpdateTable(this);
    offerKey = _is.ColumnString(
      'offerKey',
      this,
    );
    driverUserKey = _is.ColumnString(
      'driverUserKey',
      this,
    );
    driverName = _is.ColumnString(
      'driverName',
      this,
    );
    originLat = _is.ColumnDouble(
      'originLat',
      this,
    );
    originLng = _is.ColumnDouble(
      'originLng',
      this,
    );
    destLat = _is.ColumnDouble(
      'destLat',
      this,
    );
    destLng = _is.ColumnDouble(
      'destLng',
      this,
    );
    departureAt = _is.ColumnDateTime(
      'departureAt',
      this,
    );
    seats = _is.ColumnInt(
      'seats',
      this,
    );
    vehicle = _is.ColumnString(
      'vehicle',
      this,
      hasDefault: true,
    );
    maxDetourMin = _is.ColumnInt(
      'maxDetourMin',
      this,
      hasDefault: true,
    );
    gender = _is.ColumnString(
      'gender',
      this,
      hasDefault: true,
    );
    womenOnly = _is.ColumnBool(
      'womenOnly',
      this,
      hasDefault: true,
    );
    recurringDaysCsv = _is.ColumnString(
      'recurringDaysCsv',
      this,
      hasDefault: true,
    );
    kmPerLitre = _is.ColumnDouble(
      'kmPerLitre',
      this,
      hasDefault: true,
    );
    communitySlug = _is.ColumnString(
      'communitySlug',
      this,
    );
    active = _is.ColumnBool(
      'active',
      this,
      hasDefault: true,
    );
  }

  late final DriverOfferRecordUpdateTable updateTable;

  late final _is.ColumnString offerKey;

  late final _is.ColumnString driverUserKey;

  late final _is.ColumnString driverName;

  late final _is.ColumnDouble originLat;

  late final _is.ColumnDouble originLng;

  late final _is.ColumnDouble destLat;

  late final _is.ColumnDouble destLng;

  late final _is.ColumnDateTime departureAt;

  late final _is.ColumnInt seats;

  late final _is.ColumnString vehicle;

  late final _is.ColumnInt maxDetourMin;

  late final _is.ColumnString gender;

  late final _is.ColumnBool womenOnly;

  late final _is.ColumnString recurringDaysCsv;

  late final _is.ColumnDouble kmPerLitre;

  late final _is.ColumnString communitySlug;

  late final _is.ColumnBool active;

  @override
  List<_is.Column> get columns => [
    id,
    offerKey,
    driverUserKey,
    driverName,
    originLat,
    originLng,
    destLat,
    destLng,
    departureAt,
    seats,
    vehicle,
    maxDetourMin,
    gender,
    womenOnly,
    recurringDaysCsv,
    kmPerLitre,
    communitySlug,
    active,
  ];
}

class DriverOfferRecordInclude extends _is.IncludeObject {
  DriverOfferRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => DriverOfferRecord.t;
}

class DriverOfferRecordIncludeList extends _is.IncludeList {
  DriverOfferRecordIncludeList._({
    _is.WhereExpressionBuilder<DriverOfferRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DriverOfferRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => DriverOfferRecord.t;
}

class DriverOfferRecordRepository {
  const DriverOfferRecordRepository._();

  /// Returns a list of [DriverOfferRecord]s matching the given query parameters.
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
  Future<List<DriverOfferRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DriverOfferRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DriverOfferRecordTable>? orderBy,
    _is.OrderByListBuilder<DriverOfferRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DriverOfferRecord>(
      where: where?.call(DriverOfferRecord.t),
      orderBy: orderBy?.call(DriverOfferRecord.t),
      orderByList: orderByList?.call(DriverOfferRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [DriverOfferRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `DriverOfferRecord.t`.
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
  _ida.Stream<List<DriverOfferRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DriverOfferRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DriverOfferRecordTable>? orderBy,
    _is.OrderByListBuilder<DriverOfferRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<DriverOfferRecord>(
      where: where?.call(DriverOfferRecord.t),
      orderBy: orderBy?.call(DriverOfferRecord.t),
      orderByList: orderByList?.call(DriverOfferRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [DriverOfferRecord] matching the given query parameters.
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
  Future<DriverOfferRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DriverOfferRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<DriverOfferRecordTable>? orderBy,
    _is.OrderByListBuilder<DriverOfferRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DriverOfferRecord>(
      where: where?.call(DriverOfferRecord.t),
      orderBy: orderBy?.call(DriverOfferRecord.t),
      orderByList: orderByList?.call(DriverOfferRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DriverOfferRecord] by its [id] or null if no such row exists.
  Future<DriverOfferRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DriverOfferRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DriverOfferRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [DriverOfferRecord]s will have their `id` fields set.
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
  Future<List<DriverOfferRecord>> insert(
    _is.DatabaseSession session,
    List<DriverOfferRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<DriverOfferRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [DriverOfferRecord] and returns the inserted row.
  ///
  /// The returned [DriverOfferRecord] will have its `id` field set.
  Future<DriverOfferRecord> insertRow(
    _is.DatabaseSession session,
    DriverOfferRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<DriverOfferRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [DriverOfferRecord]s in the list and returns the resulting rows.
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
  /// The returned [DriverOfferRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DriverOfferRecord>> upsert(
    _is.DatabaseSession session,
    List<DriverOfferRecord> rows, {
    required _is.ColumnSelections<DriverOfferRecordTable> conflictColumns,
    _is.ColumnSelections<DriverOfferRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<DriverOfferRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<DriverOfferRecord>(
      rows,
      conflictColumns: conflictColumns(DriverOfferRecord.t),
      updateColumns: updateColumns?.call(DriverOfferRecord.t),
      updateWhere: updateWhere?.call(DriverOfferRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [DriverOfferRecord] and returns the resulting row.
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
  /// The returned [DriverOfferRecord] will have its `id` field set.
  Future<DriverOfferRecord?> upsertRow(
    _is.DatabaseSession session,
    DriverOfferRecord row, {
    required _is.ColumnSelections<DriverOfferRecordTable> conflictColumns,
    _is.ColumnSelections<DriverOfferRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<DriverOfferRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<DriverOfferRecord>(
      row,
      conflictColumns: conflictColumns(DriverOfferRecord.t),
      updateColumns: updateColumns?.call(DriverOfferRecord.t),
      updateWhere: updateWhere?.call(DriverOfferRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [DriverOfferRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DriverOfferRecord>> update(
    _is.DatabaseSession session,
    List<DriverOfferRecord> rows, {
    _is.ColumnSelections<DriverOfferRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<DriverOfferRecord>(
      rows,
      columns: columns?.call(DriverOfferRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [DriverOfferRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DriverOfferRecord> updateRow(
    _is.DatabaseSession session,
    DriverOfferRecord row, {
    _is.ColumnSelections<DriverOfferRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<DriverOfferRecord>(
      row,
      columns: columns?.call(DriverOfferRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DriverOfferRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DriverOfferRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DriverOfferRecordUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<DriverOfferRecord>(
      id,
      columnValues: columnValues(DriverOfferRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DriverOfferRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DriverOfferRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DriverOfferRecordUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<DriverOfferRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DriverOfferRecordTable>? orderBy,
    _is.OrderByListBuilder<DriverOfferRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<DriverOfferRecord>(
      columnValues: columnValues(DriverOfferRecord.t.updateTable),
      where: where(DriverOfferRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DriverOfferRecord.t),
      orderByList: orderByList?.call(DriverOfferRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [DriverOfferRecord]s in the list and returns the deleted rows.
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
  Future<List<DriverOfferRecord>> delete(
    _is.DatabaseSession session,
    List<DriverOfferRecord> rows, {
    _is.OrderByBuilder<DriverOfferRecordTable>? orderBy,
    _is.OrderByListBuilder<DriverOfferRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<DriverOfferRecord>(
      rows,
      orderBy: orderBy?.call(DriverOfferRecord.t),
      orderByList: orderByList?.call(DriverOfferRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [DriverOfferRecord].
  Future<DriverOfferRecord> deleteRow(
    _is.DatabaseSession session,
    DriverOfferRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DriverOfferRecord>(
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
  Future<List<DriverOfferRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DriverOfferRecordTable> where,
    _is.OrderByBuilder<DriverOfferRecordTable>? orderBy,
    _is.OrderByListBuilder<DriverOfferRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<DriverOfferRecord>(
      where: where(DriverOfferRecord.t),
      orderBy: orderBy?.call(DriverOfferRecord.t),
      orderByList: orderByList?.call(DriverOfferRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DriverOfferRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<DriverOfferRecord>(
      where: where?.call(DriverOfferRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DriverOfferRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DriverOfferRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DriverOfferRecord>(
      where: where(DriverOfferRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
