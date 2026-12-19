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

abstract class RideChatMessage
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideChatMessage._({
    this.id,
    required this.rideGroupId,
    required this.senderUserKey,
    required this.senderName,
    required this.text,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory RideChatMessage({
    int? id,
    required int rideGroupId,
    required String senderUserKey,
    required String senderName,
    required String text,
    DateTime? createdAt,
  }) = _RideChatMessageImpl;

  factory RideChatMessage.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideChatMessage(
      id: jsonSerialization['id'] as int?,
      rideGroupId: jsonSerialization['rideGroupId'] as int,
      senderUserKey: jsonSerialization['senderUserKey'] as String,
      senderName: jsonSerialization['senderName'] as String,
      text: jsonSerialization['text'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int rideGroupId;

  String senderUserKey;

  String senderName;

  String text;

  DateTime createdAt;

  /// Returns a shallow copy of this [RideChatMessage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideChatMessage copyWith({
    int? id,
    int? rideGroupId,
    String? senderUserKey,
    String? senderName,
    String? text,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideChatMessage',
      if (id != null) 'id': id,
      'rideGroupId': rideGroupId,
      'senderUserKey': senderUserKey,
      'senderName': senderName,
      'text': text,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideChatMessage',
      if (id != null) 'id': id,
      'rideGroupId': rideGroupId,
      'senderUserKey': senderUserKey,
      'senderName': senderName,
      'text': text,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideChatMessageImpl extends RideChatMessage {
  _RideChatMessageImpl({
    int? id,
    required int rideGroupId,
    required String senderUserKey,
    required String senderName,
    required String text,
    DateTime? createdAt,
  }) : super._(
         id: id,
         rideGroupId: rideGroupId,
         senderUserKey: senderUserKey,
         senderName: senderName,
         text: text,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideChatMessage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideChatMessage copyWith({
    Object? id = _Undefined,
    int? rideGroupId,
    String? senderUserKey,
    String? senderName,
    String? text,
    DateTime? createdAt,
  }) {
    return RideChatMessage(
      id: id is int? ? id : this.id,
      rideGroupId: rideGroupId ?? this.rideGroupId,
      senderUserKey: senderUserKey ?? this.senderUserKey,
      senderName: senderName ?? this.senderName,
      text: text ?? this.text,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
