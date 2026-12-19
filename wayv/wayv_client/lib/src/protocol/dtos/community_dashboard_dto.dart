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
import '../community.dart' as _ik163ov7;
import '../community_announcement.dart' as _irxojwcm;
import '../commuter_profile.dart' as _izedawk7;
import '../dtos/leaderboard_entry_dto.dart' as _i215mnjf;

abstract class CommunityDashboardDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CommunityDashboardDto._({
    required this.community,
    required this.memberCount,
    required this.ridesThisMonth,
    required this.co2AvoidedKg,
    required this.announcements,
    required this.ambassadors,
    required this.areaDemand,
    required this.leaderboard,
  });

  factory CommunityDashboardDto({
    required _ik163ov7.Community community,
    required int memberCount,
    required int ridesThisMonth,
    required double co2AvoidedKg,
    required List<_irxojwcm.CommunityAnnouncement> announcements,
    required List<_izedawk7.CommuterProfile> ambassadors,
    required Map<String, double> areaDemand,
    required List<_i215mnjf.LeaderboardEntryDto> leaderboard,
  }) = _CommunityDashboardDtoImpl;

  factory CommunityDashboardDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CommunityDashboardDto(
      community: _ih3jmlpo.Protocol().deserialize<_ik163ov7.Community>(
        jsonSerialization['community'],
      ),
      memberCount: jsonSerialization['memberCount'] as int,
      ridesThisMonth: jsonSerialization['ridesThisMonth'] as int,
      co2AvoidedKg: (jsonSerialization['co2AvoidedKg'] as num).toDouble(),
      announcements: _ih3jmlpo.Protocol()
          .deserialize<List<_irxojwcm.CommunityAnnouncement>>(
            jsonSerialization['announcements'],
          ),
      ambassadors: _ih3jmlpo.Protocol()
          .deserialize<List<_izedawk7.CommuterProfile>>(
            jsonSerialization['ambassadors'],
          ),
      areaDemand: _ih3jmlpo.Protocol().deserialize<Map<String, double>>(
        jsonSerialization['areaDemand'],
      ),
      leaderboard: _ih3jmlpo.Protocol()
          .deserialize<List<_i215mnjf.LeaderboardEntryDto>>(
            jsonSerialization['leaderboard'],
          ),
    );
  }

  _ik163ov7.Community community;

  int memberCount;

  int ridesThisMonth;

  double co2AvoidedKg;

  List<_irxojwcm.CommunityAnnouncement> announcements;

  List<_izedawk7.CommuterProfile> ambassadors;

  Map<String, double> areaDemand;

  List<_i215mnjf.LeaderboardEntryDto> leaderboard;

  /// Returns a shallow copy of this [CommunityDashboardDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CommunityDashboardDto copyWith({
    _ik163ov7.Community? community,
    int? memberCount,
    int? ridesThisMonth,
    double? co2AvoidedKg,
    List<_irxojwcm.CommunityAnnouncement>? announcements,
    List<_izedawk7.CommuterProfile>? ambassadors,
    Map<String, double>? areaDemand,
    List<_i215mnjf.LeaderboardEntryDto>? leaderboard,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CommunityDashboardDto',
      'community': community.toJson(),
      'memberCount': memberCount,
      'ridesThisMonth': ridesThisMonth,
      'co2AvoidedKg': co2AvoidedKg,
      'announcements': announcements.toJson(valueToJson: (v) => v.toJson()),
      'ambassadors': ambassadors.toJson(valueToJson: (v) => v.toJson()),
      'areaDemand': areaDemand.toJson(),
      'leaderboard': leaderboard.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CommunityDashboardDto',
      'community': community.toJsonForProtocol(),
      'memberCount': memberCount,
      'ridesThisMonth': ridesThisMonth,
      'co2AvoidedKg': co2AvoidedKg,
      'announcements': announcements.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'ambassadors': ambassadors.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'areaDemand': areaDemand.toJson(),
      'leaderboard': leaderboard.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CommunityDashboardDtoImpl extends CommunityDashboardDto {
  _CommunityDashboardDtoImpl({
    required _ik163ov7.Community community,
    required int memberCount,
    required int ridesThisMonth,
    required double co2AvoidedKg,
    required List<_irxojwcm.CommunityAnnouncement> announcements,
    required List<_izedawk7.CommuterProfile> ambassadors,
    required Map<String, double> areaDemand,
    required List<_i215mnjf.LeaderboardEntryDto> leaderboard,
  }) : super._(
         community: community,
         memberCount: memberCount,
         ridesThisMonth: ridesThisMonth,
         co2AvoidedKg: co2AvoidedKg,
         announcements: announcements,
         ambassadors: ambassadors,
         areaDemand: areaDemand,
         leaderboard: leaderboard,
       );

  /// Returns a shallow copy of this [CommunityDashboardDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CommunityDashboardDto copyWith({
    _ik163ov7.Community? community,
    int? memberCount,
    int? ridesThisMonth,
    double? co2AvoidedKg,
    List<_irxojwcm.CommunityAnnouncement>? announcements,
    List<_izedawk7.CommuterProfile>? ambassadors,
    Map<String, double>? areaDemand,
    List<_i215mnjf.LeaderboardEntryDto>? leaderboard,
  }) {
    return CommunityDashboardDto(
      community: community ?? this.community.copyWith(),
      memberCount: memberCount ?? this.memberCount,
      ridesThisMonth: ridesThisMonth ?? this.ridesThisMonth,
      co2AvoidedKg: co2AvoidedKg ?? this.co2AvoidedKg,
      announcements:
          announcements ??
          this.announcements.map((e0) => e0.copyWith()).toList(),
      ambassadors:
          ambassadors ?? this.ambassadors.map((e0) => e0.copyWith()).toList(),
      areaDemand:
          areaDemand ??
          this.areaDemand.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      leaderboard:
          leaderboard ?? this.leaderboard.map((e0) => e0.copyWith()).toList(),
    );
  }
}
