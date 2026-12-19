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
import '../payment_record.dart' as _iapbxcro;

abstract class WalletDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WalletDto._({
    required this.savedRupees,
    required this.sharedKm,
    required this.payments,
  });

  factory WalletDto({
    required int savedRupees,
    required double sharedKm,
    required List<_iapbxcro.PaymentRecord> payments,
  }) = _WalletDtoImpl;

  factory WalletDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return WalletDto(
      savedRupees: jsonSerialization['savedRupees'] as int,
      sharedKm: (jsonSerialization['sharedKm'] as num).toDouble(),
      payments: _ih3jmlpo.Protocol().deserialize<List<_iapbxcro.PaymentRecord>>(
        jsonSerialization['payments'],
      ),
    );
  }

  int savedRupees;

  double sharedKm;

  List<_iapbxcro.PaymentRecord> payments;

  /// Returns a shallow copy of this [WalletDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WalletDto copyWith({
    int? savedRupees,
    double? sharedKm,
    List<_iapbxcro.PaymentRecord>? payments,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WalletDto',
      'savedRupees': savedRupees,
      'sharedKm': sharedKm,
      'payments': payments.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WalletDto',
      'savedRupees': savedRupees,
      'sharedKm': sharedKm,
      'payments': payments.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _WalletDtoImpl extends WalletDto {
  _WalletDtoImpl({
    required int savedRupees,
    required double sharedKm,
    required List<_iapbxcro.PaymentRecord> payments,
  }) : super._(
         savedRupees: savedRupees,
         sharedKm: sharedKm,
         payments: payments,
       );

  /// Returns a shallow copy of this [WalletDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WalletDto copyWith({
    int? savedRupees,
    double? sharedKm,
    List<_iapbxcro.PaymentRecord>? payments,
  }) {
    return WalletDto(
      savedRupees: savedRupees ?? this.savedRupees,
      sharedKm: sharedKm ?? this.sharedKm,
      payments: payments ?? this.payments.map((e0) => e0.copyWith()).toList(),
    );
  }
}
