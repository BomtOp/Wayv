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
import 'package:serverpod/serverpod.dart' as _is;
import 'package:wayv_server/src/generated/protocol.dart' as _iaqwig6t;

abstract class MatchItemDto
    implements _is.SerializableModel, _is.ProtocolSerialization {
  MatchItemDto._({
    required this.offerKey,
    required this.driverUserKey,
    required this.driverName,
    required this.vehicle,
    this.plate,
    required this.ratingTenths,
    required this.driverReliability,
    required this.feasible,
    required this.rejections,
    required this.score,
    required this.detourScore,
    required this.timeScore,
    required this.walkScore,
    required this.reliabilityScore,
    required this.routeOverlap,
    required this.addedDetourSec,
    required this.addedDistanceMeters,
    required this.walkMeters,
    this.pickupEta,
    this.arrivalEta,
    required this.estimatedFareRupees,
    required this.communityMatch,
    required this.isRecurring,
    required this.commonDaysCount,
    required this.explanations,
  });

  factory MatchItemDto({
    required String offerKey,
    required String driverUserKey,
    required String driverName,
    required String vehicle,
    String? plate,
    required int ratingTenths,
    required double driverReliability,
    required bool feasible,
    required List<String> rejections,
    required double score,
    required double detourScore,
    required double timeScore,
    required double walkScore,
    required double reliabilityScore,
    required double routeOverlap,
    required int addedDetourSec,
    required double addedDistanceMeters,
    required double walkMeters,
    DateTime? pickupEta,
    DateTime? arrivalEta,
    required int estimatedFareRupees,
    required bool communityMatch,
    required bool isRecurring,
    required int commonDaysCount,
    required List<String> explanations,
  }) = _MatchItemDtoImpl;

  factory MatchItemDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return MatchItemDto(
      offerKey: jsonSerialization['offerKey'] as String,
      driverUserKey: jsonSerialization['driverUserKey'] as String,
      driverName: jsonSerialization['driverName'] as String,
      vehicle: jsonSerialization['vehicle'] as String,
      plate: jsonSerialization['plate'] as String?,
      ratingTenths: jsonSerialization['ratingTenths'] as int,
      driverReliability: (jsonSerialization['driverReliability'] as num)
          .toDouble(),
      feasible: _is.BoolJsonExtension.fromJson(jsonSerialization['feasible']),
      rejections: _iaqwig6t.Protocol().deserialize<List<String>>(
        jsonSerialization['rejections'],
      ),
      score: (jsonSerialization['score'] as num).toDouble(),
      detourScore: (jsonSerialization['detourScore'] as num).toDouble(),
      timeScore: (jsonSerialization['timeScore'] as num).toDouble(),
      walkScore: (jsonSerialization['walkScore'] as num).toDouble(),
      reliabilityScore: (jsonSerialization['reliabilityScore'] as num)
          .toDouble(),
      routeOverlap: (jsonSerialization['routeOverlap'] as num).toDouble(),
      addedDetourSec: jsonSerialization['addedDetourSec'] as int,
      addedDistanceMeters: (jsonSerialization['addedDistanceMeters'] as num)
          .toDouble(),
      walkMeters: (jsonSerialization['walkMeters'] as num).toDouble(),
      pickupEta: jsonSerialization['pickupEta'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['pickupEta']),
      arrivalEta: jsonSerialization['arrivalEta'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['arrivalEta']),
      estimatedFareRupees: jsonSerialization['estimatedFareRupees'] as int,
      communityMatch: _is.BoolJsonExtension.fromJson(
        jsonSerialization['communityMatch'],
      ),
      isRecurring: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isRecurring'],
      ),
      commonDaysCount: jsonSerialization['commonDaysCount'] as int,
      explanations: _iaqwig6t.Protocol().deserialize<List<String>>(
        jsonSerialization['explanations'],
      ),
    );
  }

  String offerKey;

  String driverUserKey;

  String driverName;

  String vehicle;

  String? plate;

  int ratingTenths;

  double driverReliability;

  bool feasible;

  List<String> rejections;

  double score;

  double detourScore;

  double timeScore;

  double walkScore;

  double reliabilityScore;

  double routeOverlap;

  int addedDetourSec;

  double addedDistanceMeters;

  double walkMeters;

  DateTime? pickupEta;

  DateTime? arrivalEta;

  int estimatedFareRupees;

  bool communityMatch;

  bool isRecurring;

  int commonDaysCount;

  List<String> explanations;

  /// Returns a shallow copy of this [MatchItemDto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  MatchItemDto copyWith({
    String? offerKey,
    String? driverUserKey,
    String? driverName,
    String? vehicle,
    String? plate,
    int? ratingTenths,
    double? driverReliability,
    bool? feasible,
    List<String>? rejections,
    double? score,
    double? detourScore,
    double? timeScore,
    double? walkScore,
    double? reliabilityScore,
    double? routeOverlap,
    int? addedDetourSec,
    double? addedDistanceMeters,
    double? walkMeters,
    DateTime? pickupEta = const _is.$UndefinedDateTime(),
    DateTime? arrivalEta = const _is.$UndefinedDateTime(),
    int? estimatedFareRupees,
    bool? communityMatch,
    bool? isRecurring,
    int? commonDaysCount,
    List<String>? explanations,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MatchItemDto',
      'offerKey': offerKey,
      'driverUserKey': driverUserKey,
      'driverName': driverName,
      'vehicle': vehicle,
      if (plate != null) 'plate': plate,
      'ratingTenths': ratingTenths,
      'driverReliability': driverReliability,
      'feasible': feasible,
      'rejections': rejections.toJson(),
      'score': score,
      'detourScore': detourScore,
      'timeScore': timeScore,
      'walkScore': walkScore,
      'reliabilityScore': reliabilityScore,
      'routeOverlap': routeOverlap,
      'addedDetourSec': addedDetourSec,
      'addedDistanceMeters': addedDistanceMeters,
      'walkMeters': walkMeters,
      if (pickupEta != null) 'pickupEta': pickupEta?.toJson(),
      if (arrivalEta != null) 'arrivalEta': arrivalEta?.toJson(),
      'estimatedFareRupees': estimatedFareRupees,
      'communityMatch': communityMatch,
      'isRecurring': isRecurring,
      'commonDaysCount': commonDaysCount,
      'explanations': explanations.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MatchItemDto',
      'offerKey': offerKey,
      'driverUserKey': driverUserKey,
      'driverName': driverName,
      'vehicle': vehicle,
      if (plate != null) 'plate': plate,
      'ratingTenths': ratingTenths,
      'driverReliability': driverReliability,
      'feasible': feasible,
      'rejections': rejections.toJson(),
      'score': score,
      'detourScore': detourScore,
      'timeScore': timeScore,
      'walkScore': walkScore,
      'reliabilityScore': reliabilityScore,
      'routeOverlap': routeOverlap,
      'addedDetourSec': addedDetourSec,
      'addedDistanceMeters': addedDistanceMeters,
      'walkMeters': walkMeters,
      if (pickupEta != null) 'pickupEta': pickupEta?.toJson(),
      if (arrivalEta != null) 'arrivalEta': arrivalEta?.toJson(),
      'estimatedFareRupees': estimatedFareRupees,
      'communityMatch': communityMatch,
      'isRecurring': isRecurring,
      'commonDaysCount': commonDaysCount,
      'explanations': explanations.toJson(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MatchItemDtoImpl extends MatchItemDto {
  _MatchItemDtoImpl({
    required String offerKey,
    required String driverUserKey,
    required String driverName,
    required String vehicle,
    String? plate,
    required int ratingTenths,
    required double driverReliability,
    required bool feasible,
    required List<String> rejections,
    required double score,
    required double detourScore,
    required double timeScore,
    required double walkScore,
    required double reliabilityScore,
    required double routeOverlap,
    required int addedDetourSec,
    required double addedDistanceMeters,
    required double walkMeters,
    DateTime? pickupEta,
    DateTime? arrivalEta,
    required int estimatedFareRupees,
    required bool communityMatch,
    required bool isRecurring,
    required int commonDaysCount,
    required List<String> explanations,
  }) : super._(
         offerKey: offerKey,
         driverUserKey: driverUserKey,
         driverName: driverName,
         vehicle: vehicle,
         plate: plate,
         ratingTenths: ratingTenths,
         driverReliability: driverReliability,
         feasible: feasible,
         rejections: rejections,
         score: score,
         detourScore: detourScore,
         timeScore: timeScore,
         walkScore: walkScore,
         reliabilityScore: reliabilityScore,
         routeOverlap: routeOverlap,
         addedDetourSec: addedDetourSec,
         addedDistanceMeters: addedDistanceMeters,
         walkMeters: walkMeters,
         pickupEta: pickupEta,
         arrivalEta: arrivalEta,
         estimatedFareRupees: estimatedFareRupees,
         communityMatch: communityMatch,
         isRecurring: isRecurring,
         commonDaysCount: commonDaysCount,
         explanations: explanations,
       );

  /// Returns a shallow copy of this [MatchItemDto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  MatchItemDto copyWith({
    String? offerKey,
    String? driverUserKey,
    String? driverName,
    String? vehicle,
    Object? plate = _Undefined,
    int? ratingTenths,
    double? driverReliability,
    bool? feasible,
    List<String>? rejections,
    double? score,
    double? detourScore,
    double? timeScore,
    double? walkScore,
    double? reliabilityScore,
    double? routeOverlap,
    int? addedDetourSec,
    double? addedDistanceMeters,
    double? walkMeters,
    DateTime? pickupEta = const _is.$UndefinedDateTime(),
    DateTime? arrivalEta = const _is.$UndefinedDateTime(),
    int? estimatedFareRupees,
    bool? communityMatch,
    bool? isRecurring,
    int? commonDaysCount,
    List<String>? explanations,
  }) {
    return MatchItemDto(
      offerKey: offerKey ?? this.offerKey,
      driverUserKey: driverUserKey ?? this.driverUserKey,
      driverName: driverName ?? this.driverName,
      vehicle: vehicle ?? this.vehicle,
      plate: plate is String? ? plate : this.plate,
      ratingTenths: ratingTenths ?? this.ratingTenths,
      driverReliability: driverReliability ?? this.driverReliability,
      feasible: feasible ?? this.feasible,
      rejections: rejections ?? this.rejections.map((e0) => e0).toList(),
      score: score ?? this.score,
      detourScore: detourScore ?? this.detourScore,
      timeScore: timeScore ?? this.timeScore,
      walkScore: walkScore ?? this.walkScore,
      reliabilityScore: reliabilityScore ?? this.reliabilityScore,
      routeOverlap: routeOverlap ?? this.routeOverlap,
      addedDetourSec: addedDetourSec ?? this.addedDetourSec,
      addedDistanceMeters: addedDistanceMeters ?? this.addedDistanceMeters,
      walkMeters: walkMeters ?? this.walkMeters,
      pickupEta: pickupEta is _is.UndefinedSentinel
          ? this.pickupEta
          : pickupEta,
      arrivalEta: arrivalEta is _is.UndefinedSentinel
          ? this.arrivalEta
          : arrivalEta,
      estimatedFareRupees: estimatedFareRupees ?? this.estimatedFareRupees,
      communityMatch: communityMatch ?? this.communityMatch,
      isRecurring: isRecurring ?? this.isRecurring,
      commonDaysCount: commonDaysCount ?? this.commonDaysCount,
      explanations: explanations ?? this.explanations.map((e0) => e0).toList(),
    );
  }
}
