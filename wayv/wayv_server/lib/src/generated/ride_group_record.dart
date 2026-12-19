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

abstract class RideGroupRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideGroupRecord._({
    this.id,
    required this.offerKey,
    required this.driverUserKey,
    String? stage,
    String? rideCode,
    required this.departureAt,
    required this.originLat,
    required this.originLng,
    required this.destLat,
    required this.destLng,
    double? tolls,
    double? parking,
    double? totalKm,
    double? litres,
    int? fuelRupees,
    int? totalRupees,
    int? driverShareRupees,
    int? standbyCount,
    String? recurringDaysCsv,
    this.confirmDeadlineAt,
    DateTime? createdAt,
  }) : stage = stage ?? 'confirmed',
       rideCode = rideCode ?? '4821',
       tolls = tolls ?? 0.0,
       parking = parking ?? 30.0,
       totalKm = totalKm ?? 0.0,
       litres = litres ?? 0.0,
       fuelRupees = fuelRupees ?? 0,
       totalRupees = totalRupees ?? 0,
       driverShareRupees = driverShareRupees ?? 0,
       standbyCount = standbyCount ?? 0,
       recurringDaysCsv = recurringDaysCsv ?? '',
       createdAt = createdAt ?? DateTime.now();

  factory RideGroupRecord({
    int? id,
    required String offerKey,
    required String driverUserKey,
    String? stage,
    String? rideCode,
    required DateTime departureAt,
    required double originLat,
    required double originLng,
    required double destLat,
    required double destLng,
    double? tolls,
    double? parking,
    double? totalKm,
    double? litres,
    int? fuelRupees,
    int? totalRupees,
    int? driverShareRupees,
    int? standbyCount,
    String? recurringDaysCsv,
    DateTime? confirmDeadlineAt,
    DateTime? createdAt,
  }) = _RideGroupRecordImpl;

  factory RideGroupRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideGroupRecord(
      id: jsonSerialization['id'] as int?,
      offerKey: jsonSerialization['offerKey'] as String,
      driverUserKey: jsonSerialization['driverUserKey'] as String,
      stage: jsonSerialization['stage'] as String?,
      rideCode: jsonSerialization['rideCode'] as String?,
      departureAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['departureAt'],
      ),
      originLat: (jsonSerialization['originLat'] as num).toDouble(),
      originLng: (jsonSerialization['originLng'] as num).toDouble(),
      destLat: (jsonSerialization['destLat'] as num).toDouble(),
      destLng: (jsonSerialization['destLng'] as num).toDouble(),
      tolls: (jsonSerialization['tolls'] as num?)?.toDouble(),
      parking: (jsonSerialization['parking'] as num?)?.toDouble(),
      totalKm: (jsonSerialization['totalKm'] as num?)?.toDouble(),
      litres: (jsonSerialization['litres'] as num?)?.toDouble(),
      fuelRupees: jsonSerialization['fuelRupees'] as int?,
      totalRupees: jsonSerialization['totalRupees'] as int?,
      driverShareRupees: jsonSerialization['driverShareRupees'] as int?,
      standbyCount: jsonSerialization['standbyCount'] as int?,
      recurringDaysCsv: jsonSerialization['recurringDaysCsv'] as String?,
      confirmDeadlineAt: jsonSerialization['confirmDeadlineAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['confirmDeadlineAt'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = RideGroupRecordTable();

  static const db = RideGroupRecordRepository._();

  @override
  int? id;

  String offerKey;

  String driverUserKey;

  String stage;

  String rideCode;

  DateTime departureAt;

  double originLat;

  double originLng;

  double destLat;

  double destLng;

  double tolls;

  double parking;

  double totalKm;

  double litres;

  int fuelRupees;

  int totalRupees;

  int driverShareRupees;

  int standbyCount;

  String recurringDaysCsv;

  DateTime? confirmDeadlineAt;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideGroupRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideGroupRecord copyWith({
    int? id,
    String? offerKey,
    String? driverUserKey,
    String? stage,
    String? rideCode,
    DateTime? departureAt,
    double? originLat,
    double? originLng,
    double? destLat,
    double? destLng,
    double? tolls,
    double? parking,
    double? totalKm,
    double? litres,
    int? fuelRupees,
    int? totalRupees,
    int? driverShareRupees,
    int? standbyCount,
    String? recurringDaysCsv,
    DateTime? confirmDeadlineAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideGroupRecord',
      if (id != null) 'id': id,
      'offerKey': offerKey,
      'driverUserKey': driverUserKey,
      'stage': stage,
      'rideCode': rideCode,
      'departureAt': departureAt.toJson(),
      'originLat': originLat,
      'originLng': originLng,
      'destLat': destLat,
      'destLng': destLng,
      'tolls': tolls,
      'parking': parking,
      'totalKm': totalKm,
      'litres': litres,
      'fuelRupees': fuelRupees,
      'totalRupees': totalRupees,
      'driverShareRupees': driverShareRupees,
      'standbyCount': standbyCount,
      'recurringDaysCsv': recurringDaysCsv,
      if (confirmDeadlineAt != null)
        'confirmDeadlineAt': confirmDeadlineAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideGroupRecord',
      if (id != null) 'id': id,
      'offerKey': offerKey,
      'driverUserKey': driverUserKey,
      'stage': stage,
      'rideCode': rideCode,
      'departureAt': departureAt.toJson(),
      'originLat': originLat,
      'originLng': originLng,
      'destLat': destLat,
      'destLng': destLng,
      'tolls': tolls,
      'parking': parking,
      'totalKm': totalKm,
      'litres': litres,
      'fuelRupees': fuelRupees,
      'totalRupees': totalRupees,
      'driverShareRupees': driverShareRupees,
      'standbyCount': standbyCount,
      'recurringDaysCsv': recurringDaysCsv,
      if (confirmDeadlineAt != null)
        'confirmDeadlineAt': confirmDeadlineAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static RideGroupRecordInclude include() {
    return RideGroupRecordInclude._();
  }

  static RideGroupRecordIncludeList includeList({
    _is.WhereExpressionBuilder<RideGroupRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideGroupRecordTable>? orderBy,
    _is.OrderByListBuilder<RideGroupRecordTable>? orderByList,
    RideGroupRecordInclude? include,
  }) {
    return RideGroupRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideGroupRecord.t),
      orderByList: orderByList?.call(RideGroupRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideGroupRecordImpl extends RideGroupRecord {
  _RideGroupRecordImpl({
    int? id,
    required String offerKey,
    required String driverUserKey,
    String? stage,
    String? rideCode,
    required DateTime departureAt,
    required double originLat,
    required double originLng,
    required double destLat,
    required double destLng,
    double? tolls,
    double? parking,
    double? totalKm,
    double? litres,
    int? fuelRupees,
    int? totalRupees,
    int? driverShareRupees,
    int? standbyCount,
    String? recurringDaysCsv,
    DateTime? confirmDeadlineAt,
    DateTime? createdAt,
  }) : super._(
         id: id,
         offerKey: offerKey,
         driverUserKey: driverUserKey,
         stage: stage,
         rideCode: rideCode,
         departureAt: departureAt,
         originLat: originLat,
         originLng: originLng,
         destLat: destLat,
         destLng: destLng,
         tolls: tolls,
         parking: parking,
         totalKm: totalKm,
         litres: litres,
         fuelRupees: fuelRupees,
         totalRupees: totalRupees,
         driverShareRupees: driverShareRupees,
         standbyCount: standbyCount,
         recurringDaysCsv: recurringDaysCsv,
         confirmDeadlineAt: confirmDeadlineAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideGroupRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideGroupRecord copyWith({
    Object? id = _Undefined,
    String? offerKey,
    String? driverUserKey,
    String? stage,
    String? rideCode,
    DateTime? departureAt,
    double? originLat,
    double? originLng,
    double? destLat,
    double? destLng,
    double? tolls,
    double? parking,
    double? totalKm,
    double? litres,
    int? fuelRupees,
    int? totalRupees,
    int? driverShareRupees,
    int? standbyCount,
    String? recurringDaysCsv,
    DateTime? confirmDeadlineAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
  }) {
    return RideGroupRecord(
      id: id is int? ? id : this.id,
      offerKey: offerKey ?? this.offerKey,
      driverUserKey: driverUserKey ?? this.driverUserKey,
      stage: stage ?? this.stage,
      rideCode: rideCode ?? this.rideCode,
      departureAt: departureAt ?? this.departureAt,
      originLat: originLat ?? this.originLat,
      originLng: originLng ?? this.originLng,
      destLat: destLat ?? this.destLat,
      destLng: destLng ?? this.destLng,
      tolls: tolls ?? this.tolls,
      parking: parking ?? this.parking,
      totalKm: totalKm ?? this.totalKm,
      litres: litres ?? this.litres,
      fuelRupees: fuelRupees ?? this.fuelRupees,
      totalRupees: totalRupees ?? this.totalRupees,
      driverShareRupees: driverShareRupees ?? this.driverShareRupees,
      standbyCount: standbyCount ?? this.standbyCount,
      recurringDaysCsv: recurringDaysCsv ?? this.recurringDaysCsv,
      confirmDeadlineAt: confirmDeadlineAt is _is.UndefinedSentinel
          ? this.confirmDeadlineAt
          : confirmDeadlineAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RideGroupRecordUpdateTable extends _is.UpdateTable<RideGroupRecordTable> {
  RideGroupRecordUpdateTable(super.table);

  _is.ColumnValue<String, String> offerKey(String value) => _is.ColumnValue(
    table.offerKey,
    value,
  );

  _is.ColumnValue<String, String> driverUserKey(String value) =>
      _is.ColumnValue(
        table.driverUserKey,
        value,
      );

  _is.ColumnValue<String, String> stage(String value) => _is.ColumnValue(
    table.stage,
    value,
  );

  _is.ColumnValue<String, String> rideCode(String value) => _is.ColumnValue(
    table.rideCode,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> departureAt(DateTime value) =>
      _is.ColumnValue(
        table.departureAt,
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

  _is.ColumnValue<double, double> tolls(double value) => _is.ColumnValue(
    table.tolls,
    value,
  );

  _is.ColumnValue<double, double> parking(double value) => _is.ColumnValue(
    table.parking,
    value,
  );

  _is.ColumnValue<double, double> totalKm(double value) => _is.ColumnValue(
    table.totalKm,
    value,
  );

  _is.ColumnValue<double, double> litres(double value) => _is.ColumnValue(
    table.litres,
    value,
  );

  _is.ColumnValue<int, int> fuelRupees(int value) => _is.ColumnValue(
    table.fuelRupees,
    value,
  );

  _is.ColumnValue<int, int> totalRupees(int value) => _is.ColumnValue(
    table.totalRupees,
    value,
  );

  _is.ColumnValue<int, int> driverShareRupees(int value) => _is.ColumnValue(
    table.driverShareRupees,
    value,
  );

  _is.ColumnValue<int, int> standbyCount(int value) => _is.ColumnValue(
    table.standbyCount,
    value,
  );

  _is.ColumnValue<String, String> recurringDaysCsv(String value) =>
      _is.ColumnValue(
        table.recurringDaysCsv,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> confirmDeadlineAt(DateTime? value) =>
      _is.ColumnValue(
        table.confirmDeadlineAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RideGroupRecordTable extends _is.Table<int?> {
  RideGroupRecordTable({super.tableRelation})
    : super(tableName: 'ride_group_record') {
    updateTable = RideGroupRecordUpdateTable(this);
    offerKey = _is.ColumnString(
      'offerKey',
      this,
    );
    driverUserKey = _is.ColumnString(
      'driverUserKey',
      this,
    );
    stage = _is.ColumnString(
      'stage',
      this,
      hasDefault: true,
    );
    rideCode = _is.ColumnString(
      'rideCode',
      this,
      hasDefault: true,
    );
    departureAt = _is.ColumnDateTime(
      'departureAt',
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
    tolls = _is.ColumnDouble(
      'tolls',
      this,
      hasDefault: true,
    );
    parking = _is.ColumnDouble(
      'parking',
      this,
      hasDefault: true,
    );
    totalKm = _is.ColumnDouble(
      'totalKm',
      this,
      hasDefault: true,
    );
    litres = _is.ColumnDouble(
      'litres',
      this,
      hasDefault: true,
    );
    fuelRupees = _is.ColumnInt(
      'fuelRupees',
      this,
      hasDefault: true,
    );
    totalRupees = _is.ColumnInt(
      'totalRupees',
      this,
      hasDefault: true,
    );
    driverShareRupees = _is.ColumnInt(
      'driverShareRupees',
      this,
      hasDefault: true,
    );
    standbyCount = _is.ColumnInt(
      'standbyCount',
      this,
      hasDefault: true,
    );
    recurringDaysCsv = _is.ColumnString(
      'recurringDaysCsv',
      this,
      hasDefault: true,
    );
    confirmDeadlineAt = _is.ColumnDateTime(
      'confirmDeadlineAt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final RideGroupRecordUpdateTable updateTable;

  late final _is.ColumnString offerKey;

  late final _is.ColumnString driverUserKey;

  late final _is.ColumnString stage;

  late final _is.ColumnString rideCode;

  late final _is.ColumnDateTime departureAt;

  late final _is.ColumnDouble originLat;

  late final _is.ColumnDouble originLng;

  late final _is.ColumnDouble destLat;

  late final _is.ColumnDouble destLng;

  late final _is.ColumnDouble tolls;

  late final _is.ColumnDouble parking;

  late final _is.ColumnDouble totalKm;

  late final _is.ColumnDouble litres;

  late final _is.ColumnInt fuelRupees;

  late final _is.ColumnInt totalRupees;

  late final _is.ColumnInt driverShareRupees;

  late final _is.ColumnInt standbyCount;

  late final _is.ColumnString recurringDaysCsv;

  late final _is.ColumnDateTime confirmDeadlineAt;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    offerKey,
    driverUserKey,
    stage,
    rideCode,
    departureAt,
    originLat,
    originLng,
    destLat,
    destLng,
    tolls,
    parking,
    totalKm,
    litres,
    fuelRupees,
    totalRupees,
    driverShareRupees,
    standbyCount,
    recurringDaysCsv,
    confirmDeadlineAt,
    createdAt,
  ];
}

class RideGroupRecordInclude extends _is.IncludeObject {
  RideGroupRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideGroupRecord.t;
}

class RideGroupRecordIncludeList extends _is.IncludeList {
  RideGroupRecordIncludeList._({
    _is.WhereExpressionBuilder<RideGroupRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideGroupRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideGroupRecord.t;
}

class RideGroupRecordRepository {
  const RideGroupRecordRepository._();

  /// Returns a list of [RideGroupRecord]s matching the given query parameters.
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
  Future<List<RideGroupRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideGroupRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideGroupRecordTable>? orderBy,
    _is.OrderByListBuilder<RideGroupRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideGroupRecord>(
      where: where?.call(RideGroupRecord.t),
      orderBy: orderBy?.call(RideGroupRecord.t),
      orderByList: orderByList?.call(RideGroupRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideGroupRecord]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideGroupRecord.t`.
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
  _ida.Stream<List<RideGroupRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideGroupRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideGroupRecordTable>? orderBy,
    _is.OrderByListBuilder<RideGroupRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideGroupRecord>(
      where: where?.call(RideGroupRecord.t),
      orderBy: orderBy?.call(RideGroupRecord.t),
      orderByList: orderByList?.call(RideGroupRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideGroupRecord] matching the given query parameters.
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
  Future<RideGroupRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideGroupRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<RideGroupRecordTable>? orderBy,
    _is.OrderByListBuilder<RideGroupRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideGroupRecord>(
      where: where?.call(RideGroupRecord.t),
      orderBy: orderBy?.call(RideGroupRecord.t),
      orderByList: orderByList?.call(RideGroupRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideGroupRecord] by its [id] or null if no such row exists.
  Future<RideGroupRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideGroupRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideGroupRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [RideGroupRecord]s will have their `id` fields set.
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
  Future<List<RideGroupRecord>> insert(
    _is.DatabaseSession session,
    List<RideGroupRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideGroupRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideGroupRecord] and returns the inserted row.
  ///
  /// The returned [RideGroupRecord] will have its `id` field set.
  Future<RideGroupRecord> insertRow(
    _is.DatabaseSession session,
    RideGroupRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideGroupRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideGroupRecord]s in the list and returns the resulting rows.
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
  /// The returned [RideGroupRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideGroupRecord>> upsert(
    _is.DatabaseSession session,
    List<RideGroupRecord> rows, {
    required _is.ColumnSelections<RideGroupRecordTable> conflictColumns,
    _is.ColumnSelections<RideGroupRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<RideGroupRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideGroupRecord>(
      rows,
      conflictColumns: conflictColumns(RideGroupRecord.t),
      updateColumns: updateColumns?.call(RideGroupRecord.t),
      updateWhere: updateWhere?.call(RideGroupRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideGroupRecord] and returns the resulting row.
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
  /// The returned [RideGroupRecord] will have its `id` field set.
  Future<RideGroupRecord?> upsertRow(
    _is.DatabaseSession session,
    RideGroupRecord row, {
    required _is.ColumnSelections<RideGroupRecordTable> conflictColumns,
    _is.ColumnSelections<RideGroupRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<RideGroupRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideGroupRecord>(
      row,
      conflictColumns: conflictColumns(RideGroupRecord.t),
      updateColumns: updateColumns?.call(RideGroupRecord.t),
      updateWhere: updateWhere?.call(RideGroupRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideGroupRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideGroupRecord>> update(
    _is.DatabaseSession session,
    List<RideGroupRecord> rows, {
    _is.ColumnSelections<RideGroupRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideGroupRecord>(
      rows,
      columns: columns?.call(RideGroupRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideGroupRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideGroupRecord> updateRow(
    _is.DatabaseSession session,
    RideGroupRecord row, {
    _is.ColumnSelections<RideGroupRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideGroupRecord>(
      row,
      columns: columns?.call(RideGroupRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideGroupRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideGroupRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideGroupRecordUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideGroupRecord>(
      id,
      columnValues: columnValues(RideGroupRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideGroupRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideGroupRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideGroupRecordUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<RideGroupRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideGroupRecordTable>? orderBy,
    _is.OrderByListBuilder<RideGroupRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideGroupRecord>(
      columnValues: columnValues(RideGroupRecord.t.updateTable),
      where: where(RideGroupRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideGroupRecord.t),
      orderByList: orderByList?.call(RideGroupRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideGroupRecord]s in the list and returns the deleted rows.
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
  Future<List<RideGroupRecord>> delete(
    _is.DatabaseSession session,
    List<RideGroupRecord> rows, {
    _is.OrderByBuilder<RideGroupRecordTable>? orderBy,
    _is.OrderByListBuilder<RideGroupRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideGroupRecord>(
      rows,
      orderBy: orderBy?.call(RideGroupRecord.t),
      orderByList: orderByList?.call(RideGroupRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideGroupRecord].
  Future<RideGroupRecord> deleteRow(
    _is.DatabaseSession session,
    RideGroupRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideGroupRecord>(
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
  Future<List<RideGroupRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideGroupRecordTable> where,
    _is.OrderByBuilder<RideGroupRecordTable>? orderBy,
    _is.OrderByListBuilder<RideGroupRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideGroupRecord>(
      where: where(RideGroupRecord.t),
      orderBy: orderBy?.call(RideGroupRecord.t),
      orderByList: orderByList?.call(RideGroupRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideGroupRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideGroupRecord>(
      where: where?.call(RideGroupRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideGroupRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideGroupRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideGroupRecord>(
      where: where(RideGroupRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
