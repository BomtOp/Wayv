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

abstract class CampusChallengeDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CampusChallengeDto._({
    required this.communityName,
    required this.ridesCompleted,
    required this.goal,
    required this.co2Kg,
  });

  factory CampusChallengeDto({
    required String communityName,
    required int ridesCompleted,
    required int goal,
    required double co2Kg,
  }) = _CampusChallengeDtoImpl;

  factory CampusChallengeDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return CampusChallengeDto(
      communityName: jsonSerialization['communityName'] as String,
      ridesCompleted: jsonSerialization['ridesCompleted'] as int,
      goal: jsonSerialization['goal'] as int,
      co2Kg: (jsonSerialization['co2Kg'] as num).toDouble(),
    );
  }

  String communityName;

  int ridesCompleted;

  int goal;

  double co2Kg;

  /// Returns a shallow copy of this [CampusChallengeDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CampusChallengeDto copyWith({
    String? communityName,
    int? ridesCompleted,
    int? goal,
    double? co2Kg,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CampusChallengeDto',
      'communityName': communityName,
      'ridesCompleted': ridesCompleted,
      'goal': goal,
      'co2Kg': co2Kg,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CampusChallengeDto',
      'communityName': communityName,
      'ridesCompleted': ridesCompleted,
      'goal': goal,
      'co2Kg': co2Kg,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CampusChallengeDtoImpl extends CampusChallengeDto {
  _CampusChallengeDtoImpl({
    required String communityName,
    required int ridesCompleted,
    required int goal,
    required double co2Kg,
  }) : super._(
         communityName: communityName,
         ridesCompleted: ridesCompleted,
         goal: goal,
         co2Kg: co2Kg,
       );

  /// Returns a shallow copy of this [CampusChallengeDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CampusChallengeDto copyWith({
    String? communityName,
    int? ridesCompleted,
    int? goal,
    double? co2Kg,
  }) {
    return CampusChallengeDto(
      communityName: communityName ?? this.communityName,
      ridesCompleted: ridesCompleted ?? this.ridesCompleted,
      goal: goal ?? this.goal,
      co2Kg: co2Kg ?? this.co2Kg,
    );
  }
}
