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

abstract class PartnerRecommendationDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PartnerRecommendationDto._({
    required this.partnerUserKey,
    required this.partnerName,
    required this.sharedRides,
    required this.score,
    required this.reason,
  });

  factory PartnerRecommendationDto({
    required String partnerUserKey,
    required String partnerName,
    required int sharedRides,
    required double score,
    required String reason,
  }) = _PartnerRecommendationDtoImpl;

  factory PartnerRecommendationDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return PartnerRecommendationDto(
      partnerUserKey: jsonSerialization['partnerUserKey'] as String,
      partnerName: jsonSerialization['partnerName'] as String,
      sharedRides: jsonSerialization['sharedRides'] as int,
      score: (jsonSerialization['score'] as num).toDouble(),
      reason: jsonSerialization['reason'] as String,
    );
  }

  String partnerUserKey;

  String partnerName;

  int sharedRides;

  double score;

  String reason;

  /// Returns a shallow copy of this [PartnerRecommendationDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PartnerRecommendationDto copyWith({
    String? partnerUserKey,
    String? partnerName,
    int? sharedRides,
    double? score,
    String? reason,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PartnerRecommendationDto',
      'partnerUserKey': partnerUserKey,
      'partnerName': partnerName,
      'sharedRides': sharedRides,
      'score': score,
      'reason': reason,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PartnerRecommendationDto',
      'partnerUserKey': partnerUserKey,
      'partnerName': partnerName,
      'sharedRides': sharedRides,
      'score': score,
      'reason': reason,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PartnerRecommendationDtoImpl extends PartnerRecommendationDto {
  _PartnerRecommendationDtoImpl({
    required String partnerUserKey,
    required String partnerName,
    required int sharedRides,
    required double score,
    required String reason,
  }) : super._(
         partnerUserKey: partnerUserKey,
         partnerName: partnerName,
         sharedRides: sharedRides,
         score: score,
         reason: reason,
       );

  /// Returns a shallow copy of this [PartnerRecommendationDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PartnerRecommendationDto copyWith({
    String? partnerUserKey,
    String? partnerName,
    int? sharedRides,
    double? score,
    String? reason,
  }) {
    return PartnerRecommendationDto(
      partnerUserKey: partnerUserKey ?? this.partnerUserKey,
      partnerName: partnerName ?? this.partnerName,
      sharedRides: sharedRides ?? this.sharedRides,
      score: score ?? this.score,
      reason: reason ?? this.reason,
    );
  }
}
