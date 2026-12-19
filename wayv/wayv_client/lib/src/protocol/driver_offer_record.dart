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

abstract class DriverOfferRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DriverOfferRecord._({
    this.id,
    required this.offerKey,
    required this.driverUserKey,
    required this.driverName,
    required this.originLat,
    required this.originLng,
    required this.destLat,
    required this.destLng,
    required this.departureAt,
    required this.seats,
    String? vehicle,
    int? maxDetourMin,
    String? gender,
    bool? womenOnly,
    String? recurringDaysCsv,
    double? kmPerLitre,
    this.communitySlug,
    bool? active,
  }) : vehicle = vehicle ?? 'car',
       maxDetourMin = maxDetourMin ?? 10,
       gender = gender ?? 'undisclosed',
       womenOnly = womenOnly ?? false,
       recurringDaysCsv = recurringDaysCsv ?? '1,2,3,4,5',
       kmPerLitre = kmPerLitre ?? 16.0,
       active = active ?? true;

  factory DriverOfferRecord({
    int? id,
    required String offerKey,
    required String driverUserKey,
    required String driverName,
    required double originLat,
    required double originLng,
    required double destLat,
    required double destLng,
    required DateTime departureAt,
    required int seats,
    String? vehicle,
    int? maxDetourMin,
    String? gender,
    bool? womenOnly,
    String? recurringDaysCsv,
    double? kmPerLitre,
    String? communitySlug,
    bool? active,
  }) = _DriverOfferRecordImpl;

  factory DriverOfferRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return DriverOfferRecord(
      id: jsonSerialization['id'] as int?,
      offerKey: jsonSerialization['offerKey'] as String,
      driverUserKey: jsonSerialization['driverUserKey'] as String,
      driverName: jsonSerialization['driverName'] as String,
      originLat: (jsonSerialization['originLat'] as num).toDouble(),
      originLng: (jsonSerialization['originLng'] as num).toDouble(),
      destLat: (jsonSerialization['destLat'] as num).toDouble(),
      destLng: (jsonSerialization['destLng'] as num).toDouble(),
      departureAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['departureAt'],
      ),
      seats: jsonSerialization['seats'] as int,
      vehicle: jsonSerialization['vehicle'] as String?,
      maxDetourMin: jsonSerialization['maxDetourMin'] as int?,
      gender: jsonSerialization['gender'] as String?,
      womenOnly: jsonSerialization['womenOnly'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['womenOnly']),
      recurringDaysCsv: jsonSerialization['recurringDaysCsv'] as String?,
      kmPerLitre: (jsonSerialization['kmPerLitre'] as num?)?.toDouble(),
      communitySlug: jsonSerialization['communitySlug'] as String?,
      active: jsonSerialization['active'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['active']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String offerKey;

  String driverUserKey;

  String driverName;

  double originLat;

  double originLng;

  double destLat;

  double destLng;

  DateTime departureAt;

  int seats;

  String vehicle;

  int maxDetourMin;

  String gender;

  bool womenOnly;

  String recurringDaysCsv;

  double kmPerLitre;

  String? communitySlug;

  bool active;

  /// Returns a shallow copy of this [DriverOfferRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DriverOfferRecord copyWith({
    int? id,
    String? offerKey,
    String? driverUserKey,
    String? driverName,
    double? originLat,
    double? originLng,
    double? destLat,
    double? destLng,
    DateTime? departureAt,
    int? seats,
    String? vehicle,
    int? maxDetourMin,
    String? gender,
    bool? womenOnly,
    String? recurringDaysCsv,
    double? kmPerLitre,
    String? communitySlug,
    bool? active,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DriverOfferRecord',
      if (id != null) 'id': id,
      'offerKey': offerKey,
      'driverUserKey': driverUserKey,
      'driverName': driverName,
      'originLat': originLat,
      'originLng': originLng,
      'destLat': destLat,
      'destLng': destLng,
      'departureAt': departureAt.toJson(),
      'seats': seats,
      'vehicle': vehicle,
      'maxDetourMin': maxDetourMin,
      'gender': gender,
      'womenOnly': womenOnly,
      'recurringDaysCsv': recurringDaysCsv,
      'kmPerLitre': kmPerLitre,
      if (communitySlug != null) 'communitySlug': communitySlug,
      'active': active,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DriverOfferRecord',
      if (id != null) 'id': id,
      'offerKey': offerKey,
      'driverUserKey': driverUserKey,
      'driverName': driverName,
      'originLat': originLat,
      'originLng': originLng,
      'destLat': destLat,
      'destLng': destLng,
      'departureAt': departureAt.toJson(),
      'seats': seats,
      'vehicle': vehicle,
      'maxDetourMin': maxDetourMin,
      'gender': gender,
      'womenOnly': womenOnly,
      'recurringDaysCsv': recurringDaysCsv,
      'kmPerLitre': kmPerLitre,
      if (communitySlug != null) 'communitySlug': communitySlug,
      'active': active,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DriverOfferRecordImpl extends DriverOfferRecord {
  _DriverOfferRecordImpl({
    int? id,
    required String offerKey,
    required String driverUserKey,
    required String driverName,
    required double originLat,
    required double originLng,
    required double destLat,
    required double destLng,
    required DateTime departureAt,
    required int seats,
    String? vehicle,
    int? maxDetourMin,
    String? gender,
    bool? womenOnly,
    String? recurringDaysCsv,
    double? kmPerLitre,
    String? communitySlug,
    bool? active,
  }) : super._(
         id: id,
         offerKey: offerKey,
         driverUserKey: driverUserKey,
         driverName: driverName,
         originLat: originLat,
         originLng: originLng,
         destLat: destLat,
         destLng: destLng,
         departureAt: departureAt,
         seats: seats,
         vehicle: vehicle,
         maxDetourMin: maxDetourMin,
         gender: gender,
         womenOnly: womenOnly,
         recurringDaysCsv: recurringDaysCsv,
         kmPerLitre: kmPerLitre,
         communitySlug: communitySlug,
         active: active,
       );

  /// Returns a shallow copy of this [DriverOfferRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DriverOfferRecord copyWith({
    Object? id = _Undefined,
    String? offerKey,
    String? driverUserKey,
    String? driverName,
    double? originLat,
    double? originLng,
    double? destLat,
    double? destLng,
    DateTime? departureAt,
    int? seats,
    String? vehicle,
    int? maxDetourMin,
    String? gender,
    bool? womenOnly,
    String? recurringDaysCsv,
    double? kmPerLitre,
    Object? communitySlug = _Undefined,
    bool? active,
  }) {
    return DriverOfferRecord(
      id: id is int? ? id : this.id,
      offerKey: offerKey ?? this.offerKey,
      driverUserKey: driverUserKey ?? this.driverUserKey,
      driverName: driverName ?? this.driverName,
      originLat: originLat ?? this.originLat,
      originLng: originLng ?? this.originLng,
      destLat: destLat ?? this.destLat,
      destLng: destLng ?? this.destLng,
      departureAt: departureAt ?? this.departureAt,
      seats: seats ?? this.seats,
      vehicle: vehicle ?? this.vehicle,
      maxDetourMin: maxDetourMin ?? this.maxDetourMin,
      gender: gender ?? this.gender,
      womenOnly: womenOnly ?? this.womenOnly,
      recurringDaysCsv: recurringDaysCsv ?? this.recurringDaysCsv,
      kmPerLitre: kmPerLitre ?? this.kmPerLitre,
      communitySlug: communitySlug is String?
          ? communitySlug
          : this.communitySlug,
      active: active ?? this.active,
    );
  }
}
