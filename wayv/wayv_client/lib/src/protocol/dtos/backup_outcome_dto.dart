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
import '../dtos/ride_state_dto.dart' as _i5d0uzmd;

abstract class BackupOutcomeDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BackupOutcomeDto._({
    required this.cancelledName,
    required this.driverCancelled,
    required this.searchMs,
    required this.joinedNames,
    this.newRide,
    this.newDriverName,
    this.newPickupEta,
    this.newMatchScore,
    this.newAddedDetourSec,
  });

  factory BackupOutcomeDto({
    required String cancelledName,
    required bool driverCancelled,
    required int searchMs,
    required List<String> joinedNames,
    _i5d0uzmd.RideStateDto? newRide,
    String? newDriverName,
    DateTime? newPickupEta,
    double? newMatchScore,
    int? newAddedDetourSec,
  }) = _BackupOutcomeDtoImpl;

  factory BackupOutcomeDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return BackupOutcomeDto(
      cancelledName: jsonSerialization['cancelledName'] as String,
      driverCancelled: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['driverCancelled'],
      ),
      searchMs: jsonSerialization['searchMs'] as int,
      joinedNames: _ih3jmlpo.Protocol().deserialize<List<String>>(
        jsonSerialization['joinedNames'],
      ),
      newRide: jsonSerialization['newRide'] == null
          ? null
          : _ih3jmlpo.Protocol().deserialize<_i5d0uzmd.RideStateDto>(
              jsonSerialization['newRide'],
            ),
      newDriverName: jsonSerialization['newDriverName'] as String?,
      newPickupEta: jsonSerialization['newPickupEta'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['newPickupEta'],
            ),
      newMatchScore: (jsonSerialization['newMatchScore'] as num?)?.toDouble(),
      newAddedDetourSec: jsonSerialization['newAddedDetourSec'] as int?,
    );
  }

  String cancelledName;

  bool driverCancelled;

  int searchMs;

  List<String> joinedNames;

  _i5d0uzmd.RideStateDto? newRide;

  String? newDriverName;

  DateTime? newPickupEta;

  double? newMatchScore;

  int? newAddedDetourSec;

  /// Returns a shallow copy of this [BackupOutcomeDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BackupOutcomeDto copyWith({
    String? cancelledName,
    bool? driverCancelled,
    int? searchMs,
    List<String>? joinedNames,
    _i5d0uzmd.RideStateDto? newRide =
        const _UndefinedBackupOutcomeDto$newRide(),
    String? newDriverName,
    DateTime? newPickupEta = const _isc.$UndefinedDateTime(),
    double? newMatchScore,
    int? newAddedDetourSec,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BackupOutcomeDto',
      'cancelledName': cancelledName,
      'driverCancelled': driverCancelled,
      'searchMs': searchMs,
      'joinedNames': joinedNames.toJson(),
      if (newRide != null) 'newRide': newRide?.toJson(),
      if (newDriverName != null) 'newDriverName': newDriverName,
      if (newPickupEta != null) 'newPickupEta': newPickupEta?.toJson(),
      if (newMatchScore != null) 'newMatchScore': newMatchScore,
      if (newAddedDetourSec != null) 'newAddedDetourSec': newAddedDetourSec,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BackupOutcomeDto',
      'cancelledName': cancelledName,
      'driverCancelled': driverCancelled,
      'searchMs': searchMs,
      'joinedNames': joinedNames.toJson(),
      if (newRide != null) 'newRide': newRide?.toJsonForProtocol(),
      if (newDriverName != null) 'newDriverName': newDriverName,
      if (newPickupEta != null) 'newPickupEta': newPickupEta?.toJson(),
      if (newMatchScore != null) 'newMatchScore': newMatchScore,
      if (newAddedDetourSec != null) 'newAddedDetourSec': newAddedDetourSec,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedBackupOutcomeDto$newRide extends _isc.UndefinedSentinel
    implements _i5d0uzmd.RideStateDto {
  const _UndefinedBackupOutcomeDto$newRide();
}

class _BackupOutcomeDtoImpl extends BackupOutcomeDto {
  _BackupOutcomeDtoImpl({
    required String cancelledName,
    required bool driverCancelled,
    required int searchMs,
    required List<String> joinedNames,
    _i5d0uzmd.RideStateDto? newRide,
    String? newDriverName,
    DateTime? newPickupEta,
    double? newMatchScore,
    int? newAddedDetourSec,
  }) : super._(
         cancelledName: cancelledName,
         driverCancelled: driverCancelled,
         searchMs: searchMs,
         joinedNames: joinedNames,
         newRide: newRide,
         newDriverName: newDriverName,
         newPickupEta: newPickupEta,
         newMatchScore: newMatchScore,
         newAddedDetourSec: newAddedDetourSec,
       );

  /// Returns a shallow copy of this [BackupOutcomeDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BackupOutcomeDto copyWith({
    String? cancelledName,
    bool? driverCancelled,
    int? searchMs,
    List<String>? joinedNames,
    _i5d0uzmd.RideStateDto? newRide =
        const _UndefinedBackupOutcomeDto$newRide(),
    Object? newDriverName = _Undefined,
    DateTime? newPickupEta = const _isc.$UndefinedDateTime(),
    Object? newMatchScore = _Undefined,
    Object? newAddedDetourSec = _Undefined,
  }) {
    return BackupOutcomeDto(
      cancelledName: cancelledName ?? this.cancelledName,
      driverCancelled: driverCancelled ?? this.driverCancelled,
      searchMs: searchMs ?? this.searchMs,
      joinedNames: joinedNames ?? this.joinedNames.map((e0) => e0).toList(),
      newRide: newRide is _isc.UndefinedSentinel
          ? this.newRide?.copyWith()
          : newRide,
      newDriverName: newDriverName is String?
          ? newDriverName
          : this.newDriverName,
      newPickupEta: newPickupEta is _isc.UndefinedSentinel
          ? this.newPickupEta
          : newPickupEta,
      newMatchScore: newMatchScore is double?
          ? newMatchScore
          : this.newMatchScore,
      newAddedDetourSec: newAddedDetourSec is int?
          ? newAddedDetourSec
          : this.newAddedDetourSec,
    );
  }
}
