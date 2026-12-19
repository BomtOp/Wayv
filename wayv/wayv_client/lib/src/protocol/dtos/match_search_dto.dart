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
import '../dtos/match_item_dto.dart' as _ixwcis2l;

abstract class MatchSearchDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MatchSearchDto._({
    required this.candidatesScanned,
    required this.searchMs,
    required this.sourceLabel,
    required this.feasible,
    required this.rejected,
  });

  factory MatchSearchDto({
    required int candidatesScanned,
    required int searchMs,
    required String sourceLabel,
    required List<_ixwcis2l.MatchItemDto> feasible,
    required List<_ixwcis2l.MatchItemDto> rejected,
  }) = _MatchSearchDtoImpl;

  factory MatchSearchDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return MatchSearchDto(
      candidatesScanned: jsonSerialization['candidatesScanned'] as int,
      searchMs: jsonSerialization['searchMs'] as int,
      sourceLabel: jsonSerialization['sourceLabel'] as String,
      feasible: _ih3jmlpo.Protocol().deserialize<List<_ixwcis2l.MatchItemDto>>(
        jsonSerialization['feasible'],
      ),
      rejected: _ih3jmlpo.Protocol().deserialize<List<_ixwcis2l.MatchItemDto>>(
        jsonSerialization['rejected'],
      ),
    );
  }

  int candidatesScanned;

  int searchMs;

  String sourceLabel;

  List<_ixwcis2l.MatchItemDto> feasible;

  List<_ixwcis2l.MatchItemDto> rejected;

  /// Returns a shallow copy of this [MatchSearchDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MatchSearchDto copyWith({
    int? candidatesScanned,
    int? searchMs,
    String? sourceLabel,
    List<_ixwcis2l.MatchItemDto>? feasible,
    List<_ixwcis2l.MatchItemDto>? rejected,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MatchSearchDto',
      'candidatesScanned': candidatesScanned,
      'searchMs': searchMs,
      'sourceLabel': sourceLabel,
      'feasible': feasible.toJson(valueToJson: (v) => v.toJson()),
      'rejected': rejected.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MatchSearchDto',
      'candidatesScanned': candidatesScanned,
      'searchMs': searchMs,
      'sourceLabel': sourceLabel,
      'feasible': feasible.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'rejected': rejected.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MatchSearchDtoImpl extends MatchSearchDto {
  _MatchSearchDtoImpl({
    required int candidatesScanned,
    required int searchMs,
    required String sourceLabel,
    required List<_ixwcis2l.MatchItemDto> feasible,
    required List<_ixwcis2l.MatchItemDto> rejected,
  }) : super._(
         candidatesScanned: candidatesScanned,
         searchMs: searchMs,
         sourceLabel: sourceLabel,
         feasible: feasible,
         rejected: rejected,
       );

  /// Returns a shallow copy of this [MatchSearchDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MatchSearchDto copyWith({
    int? candidatesScanned,
    int? searchMs,
    String? sourceLabel,
    List<_ixwcis2l.MatchItemDto>? feasible,
    List<_ixwcis2l.MatchItemDto>? rejected,
  }) {
    return MatchSearchDto(
      candidatesScanned: candidatesScanned ?? this.candidatesScanned,
      searchMs: searchMs ?? this.searchMs,
      sourceLabel: sourceLabel ?? this.sourceLabel,
      feasible: feasible ?? this.feasible.map((e0) => e0.copyWith()).toList(),
      rejected: rejected ?? this.rejected.map((e0) => e0.copyWith()).toList(),
    );
  }
}
