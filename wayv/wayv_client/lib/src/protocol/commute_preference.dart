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

abstract class CommutePreference
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CommutePreference._({
    this.id,
    required this.userKey,
    required this.pickupPlaceId,
    required this.dropPlaceId,
    required this.earliestMin,
    required this.latestMin,
    String? recurringDaysCsv,
    String? vehicle,
    double? maxWalkMeters,
    bool? womenOnly,
    DateTime? updatedAt,
  }) : recurringDaysCsv = recurringDaysCsv ?? '1,2,3,4,5',
       vehicle = vehicle ?? 'car',
       maxWalkMeters = maxWalkMeters ?? 400.0,
       womenOnly = womenOnly ?? false,
       updatedAt = updatedAt ?? DateTime.now();

  factory CommutePreference({
    int? id,
    required String userKey,
    required String pickupPlaceId,
    required String dropPlaceId,
    required int earliestMin,
    required int latestMin,
    String? recurringDaysCsv,
    String? vehicle,
    double? maxWalkMeters,
    bool? womenOnly,
    DateTime? updatedAt,
  }) = _CommutePreferenceImpl;

  factory CommutePreference.fromJson(Map<String, dynamic> jsonSerialization) {
    return CommutePreference(
      id: jsonSerialization['id'] as int?,
      userKey: jsonSerialization['userKey'] as String,
      pickupPlaceId: jsonSerialization['pickupPlaceId'] as String,
      dropPlaceId: jsonSerialization['dropPlaceId'] as String,
      earliestMin: jsonSerialization['earliestMin'] as int,
      latestMin: jsonSerialization['latestMin'] as int,
      recurringDaysCsv: jsonSerialization['recurringDaysCsv'] as String?,
      vehicle: jsonSerialization['vehicle'] as String?,
      maxWalkMeters: (jsonSerialization['maxWalkMeters'] as num?)?.toDouble(),
      womenOnly: jsonSerialization['womenOnly'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['womenOnly']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String userKey;

  String pickupPlaceId;

  String dropPlaceId;

  int earliestMin;

  int latestMin;

  String recurringDaysCsv;

  String vehicle;

  double maxWalkMeters;

  bool womenOnly;

  DateTime updatedAt;

  /// Returns a shallow copy of this [CommutePreference]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CommutePreference copyWith({
    int? id,
    String? userKey,
    String? pickupPlaceId,
    String? dropPlaceId,
    int? earliestMin,
    int? latestMin,
    String? recurringDaysCsv,
    String? vehicle,
    double? maxWalkMeters,
    bool? womenOnly,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CommutePreference',
      if (id != null) 'id': id,
      'userKey': userKey,
      'pickupPlaceId': pickupPlaceId,
      'dropPlaceId': dropPlaceId,
      'earliestMin': earliestMin,
      'latestMin': latestMin,
      'recurringDaysCsv': recurringDaysCsv,
      'vehicle': vehicle,
      'maxWalkMeters': maxWalkMeters,
      'womenOnly': womenOnly,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CommutePreference',
      if (id != null) 'id': id,
      'userKey': userKey,
      'pickupPlaceId': pickupPlaceId,
      'dropPlaceId': dropPlaceId,
      'earliestMin': earliestMin,
      'latestMin': latestMin,
      'recurringDaysCsv': recurringDaysCsv,
      'vehicle': vehicle,
      'maxWalkMeters': maxWalkMeters,
      'womenOnly': womenOnly,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CommutePreferenceImpl extends CommutePreference {
  _CommutePreferenceImpl({
    int? id,
    required String userKey,
    required String pickupPlaceId,
    required String dropPlaceId,
    required int earliestMin,
    required int latestMin,
    String? recurringDaysCsv,
    String? vehicle,
    double? maxWalkMeters,
    bool? womenOnly,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         userKey: userKey,
         pickupPlaceId: pickupPlaceId,
         dropPlaceId: dropPlaceId,
         earliestMin: earliestMin,
         latestMin: latestMin,
         recurringDaysCsv: recurringDaysCsv,
         vehicle: vehicle,
         maxWalkMeters: maxWalkMeters,
         womenOnly: womenOnly,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [CommutePreference]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CommutePreference copyWith({
    Object? id = _Undefined,
    String? userKey,
    String? pickupPlaceId,
    String? dropPlaceId,
    int? earliestMin,
    int? latestMin,
    String? recurringDaysCsv,
    String? vehicle,
    double? maxWalkMeters,
    bool? womenOnly,
    DateTime? updatedAt,
  }) {
    return CommutePreference(
      id: id is int? ? id : this.id,
      userKey: userKey ?? this.userKey,
      pickupPlaceId: pickupPlaceId ?? this.pickupPlaceId,
      dropPlaceId: dropPlaceId ?? this.dropPlaceId,
      earliestMin: earliestMin ?? this.earliestMin,
      latestMin: latestMin ?? this.latestMin,
      recurringDaysCsv: recurringDaysCsv ?? this.recurringDaysCsv,
      vehicle: vehicle ?? this.vehicle,
      maxWalkMeters: maxWalkMeters ?? this.maxWalkMeters,
      womenOnly: womenOnly ?? this.womenOnly,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
