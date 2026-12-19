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
import 'package:wayv_client/src/protocol/protocol.dart' as _ih3jmlpo;
import '../dtos/leaderboard_entry_dto.dart' as _i215mnjf;
import '../reward_redemption_record.dart' as _iibp8j90;

abstract class RewardsDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RewardsDto._({
    required this.points,
    required this.streakDays,
    required this.ridesThisWeek,
    required this.sharedKm,
    required this.savedRupees,
    required this.co2SavedKg,
    required this.reliabilityScore,
    required this.referralsJoined,
    required this.referralsRode,
    required this.referralCode,
    required this.leaderboard,
    required this.redemptions,
  });

  factory RewardsDto({
    required int points,
    required int streakDays,
    required int ridesThisWeek,
    required double sharedKm,
    required int savedRupees,
    required double co2SavedKg,
    required double reliabilityScore,
    required int referralsJoined,
    required int referralsRode,
    required String referralCode,
    required List<_i215mnjf.LeaderboardEntryDto> leaderboard,
    required List<_iibp8j90.RewardRedemptionRecord> redemptions,
  }) = _RewardsDtoImpl;

  factory RewardsDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return RewardsDto(
      points: jsonSerialization['points'] as int,
      streakDays: jsonSerialization['streakDays'] as int,
      ridesThisWeek: jsonSerialization['ridesThisWeek'] as int,
      sharedKm: (jsonSerialization['sharedKm'] as num).toDouble(),
      savedRupees: jsonSerialization['savedRupees'] as int,
      co2SavedKg: (jsonSerialization['co2SavedKg'] as num).toDouble(),
      reliabilityScore: (jsonSerialization['reliabilityScore'] as num)
          .toDouble(),
      referralsJoined: jsonSerialization['referralsJoined'] as int,
      referralsRode: jsonSerialization['referralsRode'] as int,
      referralCode: jsonSerialization['referralCode'] as String,
      leaderboard: _ih3jmlpo.Protocol()
          .deserialize<List<_i215mnjf.LeaderboardEntryDto>>(
            jsonSerialization['leaderboard'],
          ),
      redemptions: _ih3jmlpo.Protocol()
          .deserialize<List<_iibp8j90.RewardRedemptionRecord>>(
            jsonSerialization['redemptions'],
          ),
    );
  }

  int points;

  int streakDays;

  int ridesThisWeek;

  double sharedKm;

  int savedRupees;

  double co2SavedKg;

  double reliabilityScore;

  int referralsJoined;

  int referralsRode;

  String referralCode;

  List<_i215mnjf.LeaderboardEntryDto> leaderboard;

  List<_iibp8j90.RewardRedemptionRecord> redemptions;

  /// Returns a shallow copy of this [RewardsDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RewardsDto copyWith({
    int? points,
    int? streakDays,
    int? ridesThisWeek,
    double? sharedKm,
    int? savedRupees,
    double? co2SavedKg,
    double? reliabilityScore,
    int? referralsJoined,
    int? referralsRode,
    String? referralCode,
    List<_i215mnjf.LeaderboardEntryDto>? leaderboard,
    List<_iibp8j90.RewardRedemptionRecord>? redemptions,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RewardsDto',
      'points': points,
      'streakDays': streakDays,
      'ridesThisWeek': ridesThisWeek,
      'sharedKm': sharedKm,
      'savedRupees': savedRupees,
      'co2SavedKg': co2SavedKg,
      'reliabilityScore': reliabilityScore,
      'referralsJoined': referralsJoined,
      'referralsRode': referralsRode,
      'referralCode': referralCode,
      'leaderboard': leaderboard.toJson(valueToJson: (v) => v.toJson()),
      'redemptions': redemptions.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RewardsDto',
      'points': points,
      'streakDays': streakDays,
      'ridesThisWeek': ridesThisWeek,
      'sharedKm': sharedKm,
      'savedRupees': savedRupees,
      'co2SavedKg': co2SavedKg,
      'reliabilityScore': reliabilityScore,
      'referralsJoined': referralsJoined,
      'referralsRode': referralsRode,
      'referralCode': referralCode,
      'leaderboard': leaderboard.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'redemptions': redemptions.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RewardsDtoImpl extends RewardsDto {
  _RewardsDtoImpl({
    required int points,
    required int streakDays,
    required int ridesThisWeek,
    required double sharedKm,
    required int savedRupees,
    required double co2SavedKg,
    required double reliabilityScore,
    required int referralsJoined,
    required int referralsRode,
    required String referralCode,
    required List<_i215mnjf.LeaderboardEntryDto> leaderboard,
    required List<_iibp8j90.RewardRedemptionRecord> redemptions,
  }) : super._(
         points: points,
         streakDays: streakDays,
         ridesThisWeek: ridesThisWeek,
         sharedKm: sharedKm,
         savedRupees: savedRupees,
         co2SavedKg: co2SavedKg,
         reliabilityScore: reliabilityScore,
         referralsJoined: referralsJoined,
         referralsRode: referralsRode,
         referralCode: referralCode,
         leaderboard: leaderboard,
         redemptions: redemptions,
       );

  /// Returns a shallow copy of this [RewardsDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RewardsDto copyWith({
    int? points,
    int? streakDays,
    int? ridesThisWeek,
    double? sharedKm,
    int? savedRupees,
    double? co2SavedKg,
    double? reliabilityScore,
    int? referralsJoined,
    int? referralsRode,
    String? referralCode,
    List<_i215mnjf.LeaderboardEntryDto>? leaderboard,
    List<_iibp8j90.RewardRedemptionRecord>? redemptions,
  }) {
    return RewardsDto(
      points: points ?? this.points,
      streakDays: streakDays ?? this.streakDays,
      ridesThisWeek: ridesThisWeek ?? this.ridesThisWeek,
      sharedKm: sharedKm ?? this.sharedKm,
      savedRupees: savedRupees ?? this.savedRupees,
      co2SavedKg: co2SavedKg ?? this.co2SavedKg,
      reliabilityScore: reliabilityScore ?? this.reliabilityScore,
      referralsJoined: referralsJoined ?? this.referralsJoined,
      referralsRode: referralsRode ?? this.referralsRode,
      referralCode: referralCode ?? this.referralCode,
      leaderboard:
          leaderboard ?? this.leaderboard.map((e0) => e0.copyWith()).toList(),
      redemptions:
          redemptions ?? this.redemptions.map((e0) => e0.copyWith()).toList(),
    );
  }
}
