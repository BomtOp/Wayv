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
import '../dtos/backup_outcome_dto.dart' as _i89gv7vw;

abstract class VoiceCommandDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  VoiceCommandDto._({
    required this.transcript,
    required this.languageCode,
    required this.intent,
    required this.outcome,
    required this.ok,
    this.errorType,
    this.backup,
    this.rideGroupId,
  });

  factory VoiceCommandDto({
    required String transcript,
    required String languageCode,
    required String intent,
    required String outcome,
    required bool ok,
    String? errorType,
    _i89gv7vw.BackupOutcomeDto? backup,
    int? rideGroupId,
  }) = _VoiceCommandDtoImpl;

  factory VoiceCommandDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return VoiceCommandDto(
      transcript: jsonSerialization['transcript'] as String,
      languageCode: jsonSerialization['languageCode'] as String,
      intent: jsonSerialization['intent'] as String,
      outcome: jsonSerialization['outcome'] as String,
      ok: _isc.BoolJsonExtension.fromJson(jsonSerialization['ok']),
      errorType: jsonSerialization['errorType'] as String?,
      backup: jsonSerialization['backup'] == null
          ? null
          : _ih3jmlpo.Protocol().deserialize<_i89gv7vw.BackupOutcomeDto>(
              jsonSerialization['backup'],
            ),
      rideGroupId: jsonSerialization['rideGroupId'] as int?,
    );
  }

  /// What Gnani heard (or what was typed).
  String transcript;

  /// BCP-47 language Gnani detected, e.g. en-IN, hi-IN, te-IN.
  String languageCode;

  /// driverCancel, riderCancel, runningLate, eta or unknown.
  String intent;

  /// Human-readable result shown in the app's speech bubble.
  String outcome;

  bool ok;

  /// Machine-readable failure, e.g. gnani_auth, gnani_timeout, no_ride.
  String? errorType;

  _i89gv7vw.BackupOutcomeDto? backup;

  /// The ride the speaker is on after the command ran.
  int? rideGroupId;

  /// Returns a shallow copy of this [VoiceCommandDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  VoiceCommandDto copyWith({
    String? transcript,
    String? languageCode,
    String? intent,
    String? outcome,
    bool? ok,
    String? errorType,
    _i89gv7vw.BackupOutcomeDto? backup =
        const _UndefinedVoiceCommandDto$backup(),
    int? rideGroupId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VoiceCommandDto',
      'transcript': transcript,
      'languageCode': languageCode,
      'intent': intent,
      'outcome': outcome,
      'ok': ok,
      if (errorType != null) 'errorType': errorType,
      if (backup != null) 'backup': backup?.toJson(),
      if (rideGroupId != null) 'rideGroupId': rideGroupId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VoiceCommandDto',
      'transcript': transcript,
      'languageCode': languageCode,
      'intent': intent,
      'outcome': outcome,
      'ok': ok,
      if (errorType != null) 'errorType': errorType,
      if (backup != null) 'backup': backup?.toJsonForProtocol(),
      if (rideGroupId != null) 'rideGroupId': rideGroupId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedVoiceCommandDto$backup extends _isc.UndefinedSentinel
    implements _i89gv7vw.BackupOutcomeDto {
  const _UndefinedVoiceCommandDto$backup();
}

class _VoiceCommandDtoImpl extends VoiceCommandDto {
  _VoiceCommandDtoImpl({
    required String transcript,
    required String languageCode,
    required String intent,
    required String outcome,
    required bool ok,
    String? errorType,
    _i89gv7vw.BackupOutcomeDto? backup,
    int? rideGroupId,
  }) : super._(
         transcript: transcript,
         languageCode: languageCode,
         intent: intent,
         outcome: outcome,
         ok: ok,
         errorType: errorType,
         backup: backup,
         rideGroupId: rideGroupId,
       );

  /// Returns a shallow copy of this [VoiceCommandDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  VoiceCommandDto copyWith({
    String? transcript,
    String? languageCode,
    String? intent,
    String? outcome,
    bool? ok,
    Object? errorType = _Undefined,
    _i89gv7vw.BackupOutcomeDto? backup =
        const _UndefinedVoiceCommandDto$backup(),
    Object? rideGroupId = _Undefined,
  }) {
    return VoiceCommandDto(
      transcript: transcript ?? this.transcript,
      languageCode: languageCode ?? this.languageCode,
      intent: intent ?? this.intent,
      outcome: outcome ?? this.outcome,
      ok: ok ?? this.ok,
      errorType: errorType is String? ? errorType : this.errorType,
      backup: backup is _isc.UndefinedSentinel
          ? this.backup?.copyWith()
          : backup,
      rideGroupId: rideGroupId is int? ? rideGroupId : this.rideGroupId,
    );
  }
}
