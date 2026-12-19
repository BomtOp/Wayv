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
import '../commuter_profile.dart' as _izedawk7;
import '../ride_group_record.dart' as _i458fuit;
import '../ride_member_record.dart' as _iqu7ucfx;

abstract class RideStateDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideStateDto._({
    required this.group,
    required this.driver,
    required this.members,
  });

  factory RideStateDto({
    required _i458fuit.RideGroupRecord group,
    required _izedawk7.CommuterProfile driver,
    required List<_iqu7ucfx.RideMemberRecord> members,
  }) = _RideStateDtoImpl;

  factory RideStateDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideStateDto(
      group: _ih3jmlpo.Protocol().deserialize<_i458fuit.RideGroupRecord>(
        jsonSerialization['group'],
      ),
      driver: _ih3jmlpo.Protocol().deserialize<_izedawk7.CommuterProfile>(
        jsonSerialization['driver'],
      ),
      members: _ih3jmlpo.Protocol()
          .deserialize<List<_iqu7ucfx.RideMemberRecord>>(
            jsonSerialization['members'],
          ),
    );
  }

  _i458fuit.RideGroupRecord group;

  _izedawk7.CommuterProfile driver;

  List<_iqu7ucfx.RideMemberRecord> members;

  /// Returns a shallow copy of this [RideStateDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideStateDto copyWith({
    _i458fuit.RideGroupRecord? group,
    _izedawk7.CommuterProfile? driver,
    List<_iqu7ucfx.RideMemberRecord>? members,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideStateDto',
      'group': group.toJson(),
      'driver': driver.toJson(),
      'members': members.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideStateDto',
      'group': group.toJsonForProtocol(),
      'driver': driver.toJsonForProtocol(),
      'members': members.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RideStateDtoImpl extends RideStateDto {
  _RideStateDtoImpl({
    required _i458fuit.RideGroupRecord group,
    required _izedawk7.CommuterProfile driver,
    required List<_iqu7ucfx.RideMemberRecord> members,
  }) : super._(
         group: group,
         driver: driver,
         members: members,
       );

  /// Returns a shallow copy of this [RideStateDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideStateDto copyWith({
    _i458fuit.RideGroupRecord? group,
    _izedawk7.CommuterProfile? driver,
    List<_iqu7ucfx.RideMemberRecord>? members,
  }) {
    return RideStateDto(
      group: group ?? this.group.copyWith(),
      driver: driver ?? this.driver.copyWith(),
      members: members ?? this.members.map((e0) => e0.copyWith()).toList(),
    );
  }
}
