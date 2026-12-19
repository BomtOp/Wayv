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

abstract class CommunityAnnouncement
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CommunityAnnouncement._({
    this.id,
    required this.communitySlug,
    required this.title,
    required this.body,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory CommunityAnnouncement({
    int? id,
    required String communitySlug,
    required String title,
    required String body,
    DateTime? createdAt,
  }) = _CommunityAnnouncementImpl;

  factory CommunityAnnouncement.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CommunityAnnouncement(
      id: jsonSerialization['id'] as int?,
      communitySlug: jsonSerialization['communitySlug'] as String,
      title: jsonSerialization['title'] as String,
      body: jsonSerialization['body'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String communitySlug;

  String title;

  String body;

  DateTime createdAt;

  /// Returns a shallow copy of this [CommunityAnnouncement]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CommunityAnnouncement copyWith({
    int? id,
    String? communitySlug,
    String? title,
    String? body,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CommunityAnnouncement',
      if (id != null) 'id': id,
      'communitySlug': communitySlug,
      'title': title,
      'body': body,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CommunityAnnouncement',
      if (id != null) 'id': id,
      'communitySlug': communitySlug,
      'title': title,
      'body': body,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CommunityAnnouncementImpl extends CommunityAnnouncement {
  _CommunityAnnouncementImpl({
    int? id,
    required String communitySlug,
    required String title,
    required String body,
    DateTime? createdAt,
  }) : super._(
         id: id,
         communitySlug: communitySlug,
         title: title,
         body: body,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CommunityAnnouncement]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CommunityAnnouncement copyWith({
    Object? id = _Undefined,
    String? communitySlug,
    String? title,
    String? body,
    DateTime? createdAt,
  }) {
    return CommunityAnnouncement(
      id: id is int? ? id : this.id,
      communitySlug: communitySlug ?? this.communitySlug,
      title: title ?? this.title,
      body: body ?? this.body,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
