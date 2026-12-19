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

abstract class RewardRedemptionRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RewardRedemptionRecord._({
    this.id,
    required this.userKey,
    required this.rewardTitle,
    required this.pointsSpent,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory RewardRedemptionRecord({
    int? id,
    required String userKey,
    required String rewardTitle,
    required int pointsSpent,
    DateTime? createdAt,
  }) = _RewardRedemptionRecordImpl;

  factory RewardRedemptionRecord.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return RewardRedemptionRecord(
      id: jsonSerialization['id'] as int?,
      userKey: jsonSerialization['userKey'] as String,
      rewardTitle: jsonSerialization['rewardTitle'] as String,
      pointsSpent: jsonSerialization['pointsSpent'] as int,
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

  String rewardTitle;

  int pointsSpent;

  DateTime createdAt;

  /// Returns a shallow copy of this [RewardRedemptionRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RewardRedemptionRecord copyWith({
    int? id,
    String? userKey,
    String? rewardTitle,
    int? pointsSpent,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RewardRedemptionRecord',
      if (id != null) 'id': id,
      'userKey': userKey,
      'rewardTitle': rewardTitle,
      'pointsSpent': pointsSpent,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RewardRedemptionRecord',
      if (id != null) 'id': id,
      'userKey': userKey,
      'rewardTitle': rewardTitle,
      'pointsSpent': pointsSpent,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RewardRedemptionRecordImpl extends RewardRedemptionRecord {
  _RewardRedemptionRecordImpl({
    int? id,
    required String userKey,
    required String rewardTitle,
    required int pointsSpent,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userKey: userKey,
         rewardTitle: rewardTitle,
         pointsSpent: pointsSpent,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RewardRedemptionRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RewardRedemptionRecord copyWith({
    Object? id = _Undefined,
    String? userKey,
    String? rewardTitle,
    int? pointsSpent,
    DateTime? createdAt,
  }) {
    return RewardRedemptionRecord(
      id: id is int? ? id : this.id,
      userKey: userKey ?? this.userKey,
      rewardTitle: rewardTitle ?? this.rewardTitle,
      pointsSpent: pointsSpent ?? this.pointsSpent,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
