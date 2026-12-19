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

abstract class AppNotificationRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AppNotificationRecord._({
    this.id,
    required this.userKey,
    required this.iconKey,
    required this.title,
    required this.body,
    bool? read,
    DateTime? createdAt,
  }) : read = read ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory AppNotificationRecord({
    int? id,
    required String userKey,
    required String iconKey,
    required String title,
    required String body,
    bool? read,
    DateTime? createdAt,
  }) = _AppNotificationRecordImpl;

  factory AppNotificationRecord.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return AppNotificationRecord(
      id: jsonSerialization['id'] as int?,
      userKey: jsonSerialization['userKey'] as String,
      iconKey: jsonSerialization['iconKey'] as String,
      title: jsonSerialization['title'] as String,
      body: jsonSerialization['body'] as String,
      read: jsonSerialization['read'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['read']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String userKey;

  String iconKey;

  String title;

  String body;

  bool read;

  DateTime createdAt;

  /// Returns a shallow copy of this [AppNotificationRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AppNotificationRecord copyWith({
    int? id,
    String? userKey,
    String? iconKey,
    String? title,
    String? body,
    bool? read,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppNotificationRecord',
      if (id != null) 'id': id,
      'userKey': userKey,
      'iconKey': iconKey,
      'title': title,
      'body': body,
      'read': read,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AppNotificationRecord',
      if (id != null) 'id': id,
      'userKey': userKey,
      'iconKey': iconKey,
      'title': title,
      'body': body,
      'read': read,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AppNotificationRecordImpl extends AppNotificationRecord {
  _AppNotificationRecordImpl({
    int? id,
    required String userKey,
    required String iconKey,
    required String title,
    required String body,
    bool? read,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userKey: userKey,
         iconKey: iconKey,
         title: title,
         body: body,
         read: read,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AppNotificationRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AppNotificationRecord copyWith({
    Object? id = _Undefined,
    String? userKey,
    String? iconKey,
    String? title,
    String? body,
    bool? read,
    DateTime? createdAt,
  }) {
    return AppNotificationRecord(
      id: id is int? ? id : this.id,
      userKey: userKey ?? this.userKey,
      iconKey: iconKey ?? this.iconKey,
      title: title ?? this.title,
      body: body ?? this.body,
      read: read ?? this.read,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
