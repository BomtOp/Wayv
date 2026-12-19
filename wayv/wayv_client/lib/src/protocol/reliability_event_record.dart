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

abstract class ReliabilityEventRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ReliabilityEventRecord._({
    this.id,
    required this.userKey,
    this.rideGroupId,
    required this.eventType,
    required this.occurredAt,
  });

  factory ReliabilityEventRecord({
    int? id,
    required String userKey,
    int? rideGroupId,
    required String eventType,
    required DateTime occurredAt,
  }) = _ReliabilityEventRecordImpl;

  factory ReliabilityEventRecord.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ReliabilityEventRecord(
      id: jsonSerialization['id'] as int?,
      userKey: jsonSerialization['userKey'] as String,
      rideGroupId: jsonSerialization['rideGroupId'] as int?,
      eventType: jsonSerialization['eventType'] as String,
      occurredAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['occurredAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String userKey;

  int? rideGroupId;

  String eventType;

  DateTime occurredAt;

  /// Returns a shallow copy of this [ReliabilityEventRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ReliabilityEventRecord copyWith({
    int? id,
    String? userKey,
    int? rideGroupId,
    String? eventType,
    DateTime? occurredAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReliabilityEventRecord',
      if (id != null) 'id': id,
      'userKey': userKey,
      if (rideGroupId != null) 'rideGroupId': rideGroupId,
      'eventType': eventType,
      'occurredAt': occurredAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReliabilityEventRecord',
      if (id != null) 'id': id,
      'userKey': userKey,
      if (rideGroupId != null) 'rideGroupId': rideGroupId,
      'eventType': eventType,
      'occurredAt': occurredAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReliabilityEventRecordImpl extends ReliabilityEventRecord {
  _ReliabilityEventRecordImpl({
    int? id,
    required String userKey,
    int? rideGroupId,
    required String eventType,
    required DateTime occurredAt,
  }) : super._(
         id: id,
         userKey: userKey,
         rideGroupId: rideGroupId,
         eventType: eventType,
         occurredAt: occurredAt,
       );

  /// Returns a shallow copy of this [ReliabilityEventRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ReliabilityEventRecord copyWith({
    Object? id = _Undefined,
    String? userKey,
    Object? rideGroupId = _Undefined,
    String? eventType,
    DateTime? occurredAt,
  }) {
    return ReliabilityEventRecord(
      id: id is int? ? id : this.id,
      userKey: userKey ?? this.userKey,
      rideGroupId: rideGroupId is int? ? rideGroupId : this.rideGroupId,
      eventType: eventType ?? this.eventType,
      occurredAt: occurredAt ?? this.occurredAt,
    );
  }
}
