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

abstract class ReferralRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['completedFirstRide'],
            ),
      pointsAwarded: jsonSerialization['pointsAwarded'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String referrerUserKey;

  String refereeUserKey;

  String code;

  bool completedFirstRide;

  int pointsAwarded;

  DateTime createdAt;

  /// Returns a shallow copy of this [ReferralRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
