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

abstract class CommuterProfile
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CommuterProfile._({
    this.id,
    required this.userKey,
    required this.name,
    required this.initials,
    required this.headline,
    String? gender,
    this.communitySlug,
    this.communityEmail,
    bool? communityVerified,
    this.vehicle,
    this.plate,
    this.upiId,
    double? kmPerLitre,
    int? ratingSum,
    int? ratingCount,
    int? ridesShared,
    int? points,
    int? streakDays,
    double? sharedKm,
    int? savedRupees,
    int? ridesThisWeek,
    required this.referralCode,
    bool? isAmbassador,
    bool? hasStreakFreeze,
    DateTime? createdAt,
  }) : gender = gender ?? 'undisclosed',
       communityVerified = communityVerified ?? false,
       kmPerLitre = kmPerLitre ?? 16.0,
       ratingSum = ratingSum ?? 47,
       ratingCount = ratingCount ?? 10,
       ridesShared = ridesShared ?? 0,
       points = points ?? 0,
       streakDays = streakDays ?? 0,
       sharedKm = sharedKm ?? 0.0,
       savedRupees = savedRupees ?? 0,
       ridesThisWeek = ridesThisWeek ?? 0,
       isAmbassador = isAmbassador ?? false,
       hasStreakFreeze = hasStreakFreeze ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory CommuterProfile({
    int? id,
    required String userKey,
    required String name,
    required String initials,
    required String headline,
    String? gender,
    String? communitySlug,
    String? communityEmail,
    bool? communityVerified,
    String? vehicle,
    String? plate,
    String? upiId,
    double? kmPerLitre,
    int? ratingSum,
    int? ratingCount,
    int? ridesShared,
    int? points,
    int? streakDays,
    double? sharedKm,
    int? savedRupees,
    int? ridesThisWeek,
    required String referralCode,
    bool? isAmbassador,
    bool? hasStreakFreeze,
    DateTime? createdAt,
  }) = _CommuterProfileImpl;

  factory CommuterProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return CommuterProfile(
      id: jsonSerialization['id'] as int?,
      userKey: jsonSerialization['userKey'] as String,
      name: jsonSerialization['name'] as String,
      initials: jsonSerialization['initials'] as String,
      headline: jsonSerialization['headline'] as String,
      gender: jsonSerialization['gender'] as String?,
      communitySlug: jsonSerialization['communitySlug'] as String?,
      communityEmail: jsonSerialization['communityEmail'] as String?,
      communityVerified: jsonSerialization['communityVerified'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['communityVerified'],
            ),
      vehicle: jsonSerialization['vehicle'] as String?,
      plate: jsonSerialization['plate'] as String?,
      upiId: jsonSerialization['upiId'] as String?,
      kmPerLitre: (jsonSerialization['kmPerLitre'] as num?)?.toDouble(),
      ratingSum: jsonSerialization['ratingSum'] as int?,
      ratingCount: jsonSerialization['ratingCount'] as int?,
      ridesShared: jsonSerialization['ridesShared'] as int?,
      points: jsonSerialization['points'] as int?,
      streakDays: jsonSerialization['streakDays'] as int?,
      sharedKm: (jsonSerialization['sharedKm'] as num?)?.toDouble(),
      savedRupees: jsonSerialization['savedRupees'] as int?,
      ridesThisWeek: jsonSerialization['ridesThisWeek'] as int?,
      referralCode: jsonSerialization['referralCode'] as String,
      isAmbassador: jsonSerialization['isAmbassador'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isAmbassador']),
      hasStreakFreeze: jsonSerialization['hasStreakFreeze'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['hasStreakFreeze'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = CommuterProfileTable();

  static const db = CommuterProfileRepository._();

  @override
  int? id;

  String userKey;

  String name;

  String initials;

  String headline;

  String gender;

  String? communitySlug;

  String? communityEmail;

  bool communityVerified;

  String? vehicle;

  String? plate;

  String? upiId;

  double kmPerLitre;

  int ratingSum;

  int ratingCount;

  int ridesShared;

  int points;

  int streakDays;

  double sharedKm;

  int savedRupees;

  int ridesThisWeek;

  String referralCode;

  bool isAmbassador;

  bool hasStreakFreeze;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CommuterProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CommuterProfile copyWith({
    int? id,
    String? userKey,
    String? name,
    String? initials,
    String? headline,
    String? gender,
    String? communitySlug,
    String? communityEmail,
    bool? communityVerified,
    String? vehicle,
    String? plate,
    String? upiId,
    double? kmPerLitre,
    int? ratingSum,
    int? ratingCount,
    int? ridesShared,
    int? points,
    int? streakDays,
    double? sharedKm,
    int? savedRupees,
    int? ridesThisWeek,
    String? referralCode,
    bool? isAmbassador,
    bool? hasStreakFreeze,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CommuterProfile',
      if (id != null) 'id': id,
      'userKey': userKey,
      'name': name,
      'initials': initials,
      'headline': headline,
      'gender': gender,
      if (communitySlug != null) 'communitySlug': communitySlug,
      if (communityEmail != null) 'communityEmail': communityEmail,
      'communityVerified': communityVerified,
      if (vehicle != null) 'vehicle': vehicle,
      if (plate != null) 'plate': plate,
      if (upiId != null) 'upiId': upiId,
      'kmPerLitre': kmPerLitre,
      'ratingSum': ratingSum,
      'ratingCount': ratingCount,
      'ridesShared': ridesShared,
      'points': points,
      'streakDays': streakDays,
      'sharedKm': sharedKm,
      'savedRupees': savedRupees,
      'ridesThisWeek': ridesThisWeek,
      'referralCode': referralCode,
      'isAmbassador': isAmbassador,
      'hasStreakFreeze': hasStreakFreeze,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CommuterProfile',
      if (id != null) 'id': id,
      'userKey': userKey,
      'name': name,
      'initials': initials,
      'headline': headline,
      'gender': gender,
      if (communitySlug != null) 'communitySlug': communitySlug,
      if (communityEmail != null) 'communityEmail': communityEmail,
      'communityVerified': communityVerified,
      if (vehicle != null) 'vehicle': vehicle,
      if (plate != null) 'plate': plate,
      if (upiId != null) 'upiId': upiId,
      'kmPerLitre': kmPerLitre,
      'ratingSum': ratingSum,
      'ratingCount': ratingCount,
      'ridesShared': ridesShared,
      'points': points,
      'streakDays': streakDays,
      'sharedKm': sharedKm,
      'savedRupees': savedRupees,
      'ridesThisWeek': ridesThisWeek,
      'referralCode': referralCode,
      'isAmbassador': isAmbassador,
      'hasStreakFreeze': hasStreakFreeze,
      'createdAt': createdAt.toJson(),
    };
  }

  static CommuterProfileInclude include() {
    return CommuterProfileInclude._();
  }

  static CommuterProfileIncludeList includeList({
    _is.WhereExpressionBuilder<CommuterProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommuterProfileTable>? orderBy,
    _is.OrderByListBuilder<CommuterProfileTable>? orderByList,
    CommuterProfileInclude? include,
  }) {
    return CommuterProfileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CommuterProfile.t),
      orderByList: orderByList?.call(CommuterProfile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CommuterProfileImpl extends CommuterProfile {
  _CommuterProfileImpl({
    int? id,
    required String userKey,
    required String name,
    required String initials,
    required String headline,
    String? gender,
    String? communitySlug,
    String? communityEmail,
    bool? communityVerified,
    String? vehicle,
    String? plate,
    String? upiId,
    double? kmPerLitre,
    int? ratingSum,
    int? ratingCount,
    int? ridesShared,
    int? points,
    int? streakDays,
    double? sharedKm,
    int? savedRupees,
    int? ridesThisWeek,
    required String referralCode,
    bool? isAmbassador,
    bool? hasStreakFreeze,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userKey: userKey,
         name: name,
         initials: initials,
         headline: headline,
         gender: gender,
         communitySlug: communitySlug,
         communityEmail: communityEmail,
         communityVerified: communityVerified,
         vehicle: vehicle,
         plate: plate,
         upiId: upiId,
         kmPerLitre: kmPerLitre,
         ratingSum: ratingSum,
         ratingCount: ratingCount,
         ridesShared: ridesShared,
         points: points,
         streakDays: streakDays,
         sharedKm: sharedKm,
         savedRupees: savedRupees,
         ridesThisWeek: ridesThisWeek,
         referralCode: referralCode,
         isAmbassador: isAmbassador,
         hasStreakFreeze: hasStreakFreeze,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CommuterProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CommuterProfile copyWith({
    Object? id = _Undefined,
    String? userKey,
    String? name,
    String? initials,
    String? headline,
    String? gender,
    Object? communitySlug = _Undefined,
    Object? communityEmail = _Undefined,
    bool? communityVerified,
    Object? vehicle = _Undefined,
    Object? plate = _Undefined,
    Object? upiId = _Undefined,
    double? kmPerLitre,
    int? ratingSum,
    int? ratingCount,
    int? ridesShared,
    int? points,
    int? streakDays,
    double? sharedKm,
    int? savedRupees,
    int? ridesThisWeek,
    String? referralCode,
    bool? isAmbassador,
    bool? hasStreakFreeze,
    DateTime? createdAt,
  }) {
    return CommuterProfile(
      id: id is int? ? id : this.id,
      userKey: userKey ?? this.userKey,
      name: name ?? this.name,
      initials: initials ?? this.initials,
      headline: headline ?? this.headline,
      gender: gender ?? this.gender,
      communitySlug: communitySlug is String?
          ? communitySlug
          : this.communitySlug,
      communityEmail: communityEmail is String?
          ? communityEmail
          : this.communityEmail,
      communityVerified: communityVerified ?? this.communityVerified,
      vehicle: vehicle is String? ? vehicle : this.vehicle,
      plate: plate is String? ? plate : this.plate,
      upiId: upiId is String? ? upiId : this.upiId,
      kmPerLitre: kmPerLitre ?? this.kmPerLitre,
      ratingSum: ratingSum ?? this.ratingSum,
      ratingCount: ratingCount ?? this.ratingCount,
      ridesShared: ridesShared ?? this.ridesShared,
      points: points ?? this.points,
      streakDays: streakDays ?? this.streakDays,
      sharedKm: sharedKm ?? this.sharedKm,
      savedRupees: savedRupees ?? this.savedRupees,
      ridesThisWeek: ridesThisWeek ?? this.ridesThisWeek,
      referralCode: referralCode ?? this.referralCode,
      isAmbassador: isAmbassador ?? this.isAmbassador,
      hasStreakFreeze: hasStreakFreeze ?? this.hasStreakFreeze,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CommuterProfileUpdateTable extends _is.UpdateTable<CommuterProfileTable> {
  CommuterProfileUpdateTable(super.table);

  _is.ColumnValue<String, String> userKey(String value) => _is.ColumnValue(
    table.userKey,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> initials(String value) => _is.ColumnValue(
    table.initials,
    value,
  );

  _is.ColumnValue<String, String> headline(String value) => _is.ColumnValue(
    table.headline,
    value,
  );

  _is.ColumnValue<String, String> gender(String value) => _is.ColumnValue(
    table.gender,
    value,
  );

  _is.ColumnValue<String, String> communitySlug(String? value) =>
      _is.ColumnValue(
        table.communitySlug,
        value,
      );

  _is.ColumnValue<String, String> communityEmail(String? value) =>
      _is.ColumnValue(
        table.communityEmail,
        value,
      );

  _is.ColumnValue<bool, bool> communityVerified(bool value) => _is.ColumnValue(
    table.communityVerified,
    value,
  );

  _is.ColumnValue<String, String> vehicle(String? value) => _is.ColumnValue(
    table.vehicle,
    value,
  );

  _is.ColumnValue<String, String> plate(String? value) => _is.ColumnValue(
    table.plate,
    value,
  );

  _is.ColumnValue<String, String> upiId(String? value) => _is.ColumnValue(
    table.upiId,
    value,
  );

  _is.ColumnValue<double, double> kmPerLitre(double value) => _is.ColumnValue(
    table.kmPerLitre,
    value,
  );

  _is.ColumnValue<int, int> ratingSum(int value) => _is.ColumnValue(
    table.ratingSum,
    value,
  );

  _is.ColumnValue<int, int> ratingCount(int value) => _is.ColumnValue(
    table.ratingCount,
    value,
  );

  _is.ColumnValue<int, int> ridesShared(int value) => _is.ColumnValue(
    table.ridesShared,
    value,
  );

  _is.ColumnValue<int, int> points(int value) => _is.ColumnValue(
    table.points,
    value,
  );

  _is.ColumnValue<int, int> streakDays(int value) => _is.ColumnValue(
    table.streakDays,
    value,
  );

  _is.ColumnValue<double, double> sharedKm(double value) => _is.ColumnValue(
    table.sharedKm,
    value,
  );

  _is.ColumnValue<int, int> savedRupees(int value) => _is.ColumnValue(
    table.savedRupees,
    value,
  );

  _is.ColumnValue<int, int> ridesThisWeek(int value) => _is.ColumnValue(
    table.ridesThisWeek,
    value,
  );

  _is.ColumnValue<String, String> referralCode(String value) => _is.ColumnValue(
    table.referralCode,
    value,
  );

  _is.ColumnValue<bool, bool> isAmbassador(bool value) => _is.ColumnValue(
    table.isAmbassador,
    value,
  );

  _is.ColumnValue<bool, bool> hasStreakFreeze(bool value) => _is.ColumnValue(
    table.hasStreakFreeze,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class CommuterProfileTable extends _is.Table<int?> {
  CommuterProfileTable({super.tableRelation})
    : super(tableName: 'commuter_profile') {
    updateTable = CommuterProfileUpdateTable(this);
    userKey = _is.ColumnString(
      'userKey',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    initials = _is.ColumnString(
      'initials',
      this,
    );
    headline = _is.ColumnString(
      'headline',
      this,
    );
    gender = _is.ColumnString(
      'gender',
      this,
      hasDefault: true,
    );
    communitySlug = _is.ColumnString(
      'communitySlug',
      this,
    );
    communityEmail = _is.ColumnString(
      'communityEmail',
      this,
    );
    communityVerified = _is.ColumnBool(
      'communityVerified',
      this,
      hasDefault: true,
    );
    vehicle = _is.ColumnString(
      'vehicle',
      this,
    );
    plate = _is.ColumnString(
      'plate',
      this,
    );
    upiId = _is.ColumnString(
      'upiId',
      this,
    );
    kmPerLitre = _is.ColumnDouble(
      'kmPerLitre',
      this,
      hasDefault: true,
    );
    ratingSum = _is.ColumnInt(
      'ratingSum',
      this,
      hasDefault: true,
    );
    ratingCount = _is.ColumnInt(
      'ratingCount',
      this,
      hasDefault: true,
    );
    ridesShared = _is.ColumnInt(
      'ridesShared',
      this,
      hasDefault: true,
    );
    points = _is.ColumnInt(
      'points',
      this,
      hasDefault: true,
    );
    streakDays = _is.ColumnInt(
      'streakDays',
      this,
      hasDefault: true,
    );
    sharedKm = _is.ColumnDouble(
      'sharedKm',
      this,
      hasDefault: true,
    );
    savedRupees = _is.ColumnInt(
      'savedRupees',
      this,
      hasDefault: true,
    );
    ridesThisWeek = _is.ColumnInt(
      'ridesThisWeek',
      this,
      hasDefault: true,
    );
    referralCode = _is.ColumnString(
      'referralCode',
      this,
    );
    isAmbassador = _is.ColumnBool(
      'isAmbassador',
      this,
      hasDefault: true,
    );
    hasStreakFreeze = _is.ColumnBool(
      'hasStreakFreeze',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final CommuterProfileUpdateTable updateTable;

  late final _is.ColumnString userKey;

  late final _is.ColumnString name;

  late final _is.ColumnString initials;

  late final _is.ColumnString headline;

  late final _is.ColumnString gender;

  late final _is.ColumnString communitySlug;

  late final _is.ColumnString communityEmail;

  late final _is.ColumnBool communityVerified;

  late final _is.ColumnString vehicle;

  late final _is.ColumnString plate;

  late final _is.ColumnString upiId;

  late final _is.ColumnDouble kmPerLitre;

  late final _is.ColumnInt ratingSum;

  late final _is.ColumnInt ratingCount;

  late final _is.ColumnInt ridesShared;

  late final _is.ColumnInt points;

  late final _is.ColumnInt streakDays;

  late final _is.ColumnDouble sharedKm;

  late final _is.ColumnInt savedRupees;

  late final _is.ColumnInt ridesThisWeek;

  late final _is.ColumnString referralCode;

  late final _is.ColumnBool isAmbassador;

  late final _is.ColumnBool hasStreakFreeze;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userKey,
    name,
    initials,
    headline,
    gender,
    communitySlug,
    communityEmail,
    communityVerified,
    vehicle,
    plate,
    upiId,
    kmPerLitre,
    ratingSum,
    ratingCount,
    ridesShared,
    points,
    streakDays,
    sharedKm,
    savedRupees,
    ridesThisWeek,
    referralCode,
    isAmbassador,
    hasStreakFreeze,
    createdAt,
  ];
}

class CommuterProfileInclude extends _is.IncludeObject {
  CommuterProfileInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CommuterProfile.t;
}

class CommuterProfileIncludeList extends _is.IncludeList {
  CommuterProfileIncludeList._({
    _is.WhereExpressionBuilder<CommuterProfileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CommuterProfile.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CommuterProfile.t;
}

class CommuterProfileRepository {
  const CommuterProfileRepository._();

  /// Returns a list of [CommuterProfile]s matching the given query parameters.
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
  Future<List<CommuterProfile>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommuterProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommuterProfileTable>? orderBy,
    _is.OrderByListBuilder<CommuterProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CommuterProfile>(
      where: where?.call(CommuterProfile.t),
      orderBy: orderBy?.call(CommuterProfile.t),
      orderByList: orderByList?.call(CommuterProfile.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CommuterProfile]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CommuterProfile.t`.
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
  _ida.Stream<List<CommuterProfile>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommuterProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommuterProfileTable>? orderBy,
    _is.OrderByListBuilder<CommuterProfileTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CommuterProfile>(
      where: where?.call(CommuterProfile.t),
      orderBy: orderBy?.call(CommuterProfile.t),
      orderByList: orderByList?.call(CommuterProfile.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CommuterProfile] matching the given query parameters.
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
  Future<CommuterProfile?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommuterProfileTable>? where,
    int? offset,
    _is.OrderByBuilder<CommuterProfileTable>? orderBy,
    _is.OrderByListBuilder<CommuterProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CommuterProfile>(
      where: where?.call(CommuterProfile.t),
      orderBy: orderBy?.call(CommuterProfile.t),
      orderByList: orderByList?.call(CommuterProfile.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CommuterProfile] by its [id] or null if no such row exists.
  Future<CommuterProfile?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CommuterProfile>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CommuterProfile]s in the list and returns the inserted rows.
  ///
  /// The returned [CommuterProfile]s will have their `id` fields set.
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
  Future<List<CommuterProfile>> insert(
    _is.DatabaseSession session,
    List<CommuterProfile> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CommuterProfile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CommuterProfile] and returns the inserted row.
  ///
  /// The returned [CommuterProfile] will have its `id` field set.
  Future<CommuterProfile> insertRow(
    _is.DatabaseSession session,
    CommuterProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CommuterProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CommuterProfile]s in the list and returns the resulting rows.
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
  /// The returned [CommuterProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CommuterProfile>> upsert(
    _is.DatabaseSession session,
    List<CommuterProfile> rows, {
    required _is.ColumnSelections<CommuterProfileTable> conflictColumns,
    _is.ColumnSelections<CommuterProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<CommuterProfileTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CommuterProfile>(
      rows,
      conflictColumns: conflictColumns(CommuterProfile.t),
      updateColumns: updateColumns?.call(CommuterProfile.t),
      updateWhere: updateWhere?.call(CommuterProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CommuterProfile] and returns the resulting row.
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
  /// The returned [CommuterProfile] will have its `id` field set.
  Future<CommuterProfile?> upsertRow(
    _is.DatabaseSession session,
    CommuterProfile row, {
    required _is.ColumnSelections<CommuterProfileTable> conflictColumns,
    _is.ColumnSelections<CommuterProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<CommuterProfileTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CommuterProfile>(
      row,
      conflictColumns: conflictColumns(CommuterProfile.t),
      updateColumns: updateColumns?.call(CommuterProfile.t),
      updateWhere: updateWhere?.call(CommuterProfile.t),
      transaction: transaction,
    );
  }

  /// Updates all [CommuterProfile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CommuterProfile>> update(
    _is.DatabaseSession session,
    List<CommuterProfile> rows, {
    _is.ColumnSelections<CommuterProfileTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CommuterProfile>(
      rows,
      columns: columns?.call(CommuterProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CommuterProfile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CommuterProfile> updateRow(
    _is.DatabaseSession session,
    CommuterProfile row, {
    _is.ColumnSelections<CommuterProfileTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CommuterProfile>(
      row,
      columns: columns?.call(CommuterProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CommuterProfile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CommuterProfile?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CommuterProfileUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CommuterProfile>(
      id,
      columnValues: columnValues(CommuterProfile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CommuterProfile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CommuterProfile>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CommuterProfileUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CommuterProfileTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommuterProfileTable>? orderBy,
    _is.OrderByListBuilder<CommuterProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CommuterProfile>(
      columnValues: columnValues(CommuterProfile.t.updateTable),
      where: where(CommuterProfile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CommuterProfile.t),
      orderByList: orderByList?.call(CommuterProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CommuterProfile]s in the list and returns the deleted rows.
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
  Future<List<CommuterProfile>> delete(
    _is.DatabaseSession session,
    List<CommuterProfile> rows, {
    _is.OrderByBuilder<CommuterProfileTable>? orderBy,
    _is.OrderByListBuilder<CommuterProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CommuterProfile>(
      rows,
      orderBy: orderBy?.call(CommuterProfile.t),
      orderByList: orderByList?.call(CommuterProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CommuterProfile].
  Future<CommuterProfile> deleteRow(
    _is.DatabaseSession session,
    CommuterProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CommuterProfile>(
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
  Future<List<CommuterProfile>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CommuterProfileTable> where,
    _is.OrderByBuilder<CommuterProfileTable>? orderBy,
    _is.OrderByListBuilder<CommuterProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CommuterProfile>(
      where: where(CommuterProfile.t),
      orderBy: orderBy?.call(CommuterProfile.t),
      orderByList: orderByList?.call(CommuterProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommuterProfileTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CommuterProfile>(
      where: where?.call(CommuterProfile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CommuterProfile] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CommuterProfileTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CommuterProfile>(
      where: where(CommuterProfile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
