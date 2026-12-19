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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class CommuterProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _isc.BoolJsonExtension.fromJson(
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
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isAmbassador']),
      hasStreakFreeze: jsonSerialization['hasStreakFreeze'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['hasStreakFreeze'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [CommuterProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
