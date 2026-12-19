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

abstract class PaymentRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PaymentRecord._({
    this.id,
    this.rideGroupId,
    required this.payerUserKey,
    required this.payeeUserKey,
    required this.payeeName,
    this.payeeUpiId,
    required this.rideLabel,
    required this.amount,
    String? status,
    this.disputeReason,
    this.adjustmentNote,
    DateTime? createdAt,
  }) : status = status ?? 'pending',
       createdAt = createdAt ?? DateTime.now();

  factory PaymentRecord({
    int? id,
    int? rideGroupId,
    required String payerUserKey,
    required String payeeUserKey,
    required String payeeName,
    String? payeeUpiId,
    required String rideLabel,
    required int amount,
    String? status,
    String? disputeReason,
    String? adjustmentNote,
    DateTime? createdAt,
  }) = _PaymentRecordImpl;

  factory PaymentRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return PaymentRecord(
      id: jsonSerialization['id'] as int?,
      rideGroupId: jsonSerialization['rideGroupId'] as int?,
      payerUserKey: jsonSerialization['payerUserKey'] as String,
      payeeUserKey: jsonSerialization['payeeUserKey'] as String,
      payeeName: jsonSerialization['payeeName'] as String,
      payeeUpiId: jsonSerialization['payeeUpiId'] as String?,
      rideLabel: jsonSerialization['rideLabel'] as String,
      amount: jsonSerialization['amount'] as int,
      status: jsonSerialization['status'] as String?,
      disputeReason: jsonSerialization['disputeReason'] as String?,
      adjustmentNote: jsonSerialization['adjustmentNote'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int? rideGroupId;

  String payerUserKey;

  String payeeUserKey;

  String payeeName;

  String? payeeUpiId;

  String rideLabel;

  int amount;

  String status;

  String? disputeReason;

  String? adjustmentNote;

  DateTime createdAt;

  /// Returns a shallow copy of this [PaymentRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PaymentRecord copyWith({
    int? id,
    int? rideGroupId,
    String? payerUserKey,
    String? payeeUserKey,
    String? payeeName,
    String? payeeUpiId,
    String? rideLabel,
    int? amount,
    String? status,
    String? disputeReason,
    String? adjustmentNote,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PaymentRecord',
      if (id != null) 'id': id,
      if (rideGroupId != null) 'rideGroupId': rideGroupId,
      'payerUserKey': payerUserKey,
      'payeeUserKey': payeeUserKey,
      'payeeName': payeeName,
      if (payeeUpiId != null) 'payeeUpiId': payeeUpiId,
      'rideLabel': rideLabel,
      'amount': amount,
      'status': status,
      if (disputeReason != null) 'disputeReason': disputeReason,
      if (adjustmentNote != null) 'adjustmentNote': adjustmentNote,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PaymentRecord',
      if (id != null) 'id': id,
      if (rideGroupId != null) 'rideGroupId': rideGroupId,
      'payerUserKey': payerUserKey,
      'payeeUserKey': payeeUserKey,
      'payeeName': payeeName,
      if (payeeUpiId != null) 'payeeUpiId': payeeUpiId,
      'rideLabel': rideLabel,
      'amount': amount,
      'status': status,
      if (disputeReason != null) 'disputeReason': disputeReason,
      if (adjustmentNote != null) 'adjustmentNote': adjustmentNote,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PaymentRecordImpl extends PaymentRecord {
  _PaymentRecordImpl({
    int? id,
    int? rideGroupId,
    required String payerUserKey,
    required String payeeUserKey,
    required String payeeName,
    String? payeeUpiId,
    required String rideLabel,
    required int amount,
    String? status,
    String? disputeReason,
    String? adjustmentNote,
    DateTime? createdAt,
  }) : super._(
         id: id,
         rideGroupId: rideGroupId,
         payerUserKey: payerUserKey,
         payeeUserKey: payeeUserKey,
         payeeName: payeeName,
         payeeUpiId: payeeUpiId,
         rideLabel: rideLabel,
         amount: amount,
         status: status,
         disputeReason: disputeReason,
         adjustmentNote: adjustmentNote,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [PaymentRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PaymentRecord copyWith({
    Object? id = _Undefined,
    Object? rideGroupId = _Undefined,
    String? payerUserKey,
    String? payeeUserKey,
    String? payeeName,
    Object? payeeUpiId = _Undefined,
    String? rideLabel,
    int? amount,
    String? status,
    Object? disputeReason = _Undefined,
    Object? adjustmentNote = _Undefined,
    DateTime? createdAt,
  }) {
    return PaymentRecord(
      id: id is int? ? id : this.id,
      rideGroupId: rideGroupId is int? ? rideGroupId : this.rideGroupId,
      payerUserKey: payerUserKey ?? this.payerUserKey,
      payeeUserKey: payeeUserKey ?? this.payeeUserKey,
      payeeName: payeeName ?? this.payeeName,
      payeeUpiId: payeeUpiId is String? ? payeeUpiId : this.payeeUpiId,
      rideLabel: rideLabel ?? this.rideLabel,
      amount: amount ?? this.amount,
      status: status ?? this.status,
      disputeReason: disputeReason is String?
          ? disputeReason
          : this.disputeReason,
      adjustmentNote: adjustmentNote is String?
          ? adjustmentNote
          : this.adjustmentNote,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
