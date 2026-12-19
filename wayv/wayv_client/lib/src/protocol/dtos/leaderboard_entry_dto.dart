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

abstract class LeaderboardEntryDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LeaderboardEntryDto._({
    required this.userKey,
    required this.name,
    required this.initials,
    required this.points,
    required this.isMe,
  });

  factory LeaderboardEntryDto({
    required String userKey,
    required String name,
    required String initials,
    required int points,
    required bool isMe,
  }) = _LeaderboardEntryDtoImpl;

  factory LeaderboardEntryDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return LeaderboardEntryDto(
      userKey: jsonSerialization['userKey'] as String,
      name: jsonSerialization['name'] as String,
      initials: jsonSerialization['initials'] as String,
      points: jsonSerialization['points'] as int,
      isMe: _isc.BoolJsonExtension.fromJson(jsonSerialization['isMe']),
    );
  }

  String userKey;

  String name;

  String initials;

  int points;

  bool isMe;

  /// Returns a shallow copy of this [LeaderboardEntryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LeaderboardEntryDto copyWith({
    String? userKey,
    String? name,
    String? initials,
    int? points,
    bool? isMe,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LeaderboardEntryDto',
      'userKey': userKey,
      'name': name,
      'initials': initials,
      'points': points,
      'isMe': isMe,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LeaderboardEntryDto',
      'userKey': userKey,
      'name': name,
      'initials': initials,
      'points': points,
      'isMe': isMe,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _LeaderboardEntryDtoImpl extends LeaderboardEntryDto {
  _LeaderboardEntryDtoImpl({
    required String userKey,
    required String name,
    required String initials,
    required int points,
    required bool isMe,
  }) : super._(
         userKey: userKey,
         name: name,
         initials: initials,
         points: points,
         isMe: isMe,
       );

  /// Returns a shallow copy of this [LeaderboardEntryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LeaderboardEntryDto copyWith({
    String? userKey,
    String? name,
    String? initials,
    int? points,
    bool? isMe,
  }) {
    return LeaderboardEntryDto(
      userKey: userKey ?? this.userKey,
      name: name ?? this.name,
      initials: initials ?? this.initials,
      points: points ?? this.points,
      isMe: isMe ?? this.isMe,
    );
  }
}
