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

abstract class Community
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Community._({
    this.id,
    required this.slug,
    required this.name,
    required this.allowedDomainsCsv,
    int? monthlyRideGoal,
    DateTime? createdAt,
  }) : monthlyRideGoal = monthlyRideGoal ?? 2000,
       createdAt = createdAt ?? DateTime.now();

  factory Community({
    int? id,
    required String slug,
    required String name,
    required String allowedDomainsCsv,
    int? monthlyRideGoal,
    DateTime? createdAt,
  }) = _CommunityImpl;

  factory Community.fromJson(Map<String, dynamic> jsonSerialization) {
    return Community(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      name: jsonSerialization['name'] as String,
      allowedDomainsCsv: jsonSerialization['allowedDomainsCsv'] as String,
      monthlyRideGoal: jsonSerialization['monthlyRideGoal'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String slug;

  String name;

  String allowedDomainsCsv;

  int monthlyRideGoal;

  DateTime createdAt;

  /// Returns a shallow copy of this [Community]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Community copyWith({
    int? id,
    String? slug,
    String? name,
    String? allowedDomainsCsv,
    int? monthlyRideGoal,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Community',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      'allowedDomainsCsv': allowedDomainsCsv,
      'monthlyRideGoal': monthlyRideGoal,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Community',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      'allowedDomainsCsv': allowedDomainsCsv,
      'monthlyRideGoal': monthlyRideGoal,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CommunityImpl extends Community {
  _CommunityImpl({
    int? id,
    required String slug,
    required String name,
    required String allowedDomainsCsv,
    int? monthlyRideGoal,
    DateTime? createdAt,
  }) : super._(
         id: id,
         slug: slug,
         name: name,
         allowedDomainsCsv: allowedDomainsCsv,
         monthlyRideGoal: monthlyRideGoal,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Community]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Community copyWith({
    Object? id = _Undefined,
    String? slug,
    String? name,
    String? allowedDomainsCsv,
    int? monthlyRideGoal,
    DateTime? createdAt,
  }) {
    return Community(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      name: name ?? this.name,
      allowedDomainsCsv: allowedDomainsCsv ?? this.allowedDomainsCsv,
      monthlyRideGoal: monthlyRideGoal ?? this.monthlyRideGoal,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
