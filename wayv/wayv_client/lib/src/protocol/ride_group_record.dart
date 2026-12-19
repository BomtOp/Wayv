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

abstract class RideGroupRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideGroupRecord._({
    this.id,
    required this.offerKey,
    required this.driverUserKey,
    String? stage,
    String? rideCode,
    required this.departureAt,
    required this.originLat,
    required this.originLng,
    required this.destLat,
    required this.destLng,
    double? tolls,
    double? parking,
    double? totalKm,
    double? litres,
    int? fuelRupees,
    int? totalRupees,
    int? driverShareRupees,
    int? standbyCount,
    String? recurringDaysCsv,
    this.confirmDeadlineAt,
    DateTime? createdAt,
  }) : stage = stage ?? 'confirmed',
       rideCode = rideCode ?? '4821',
       tolls = tolls ?? 0.0,
       parking = parking ?? 30.0,
       totalKm = totalKm ?? 0.0,
       litres = litres ?? 0.0,
       fuelRupees = fuelRupees ?? 0,
       totalRupees = totalRupees ?? 0,
       driverShareRupees = driverShareRupees ?? 0,
       standbyCount = standbyCount ?? 0,
       recurringDaysCsv = recurringDaysCsv ?? '',
       createdAt = createdAt ?? DateTime.now();

  factory RideGroupRecord({
    int? id,
    required String offerKey,
    required String driverUserKey,
    String? stage,
    String? rideCode,
    required DateTime departureAt,
    required double originLat,
    required double originLng,
    required double destLat,
    required double destLng,
    double? tolls,
    double? parking,
    double? totalKm,
    double? litres,
    int? fuelRupees,
    int? totalRupees,
    int? driverShareRupees,
    int? standbyCount,
    String? recurringDaysCsv,
    DateTime? confirmDeadlineAt,
    DateTime? createdAt,
  }) = _RideGroupRecordImpl;

  factory RideGroupRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideGroupRecord(
      id: jsonSerialization['id'] as int?,
      offerKey: jsonSerialization['offerKey'] as String,
      driverUserKey: jsonSerialization['driverUserKey'] as String,
      stage: jsonSerialization['stage'] as String?,
      rideCode: jsonSerialization['rideCode'] as String?,
      departureAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['departureAt'],
      ),
      originLat: (jsonSerialization['originLat'] as num).toDouble(),
      originLng: (jsonSerialization['originLng'] as num).toDouble(),
      destLat: (jsonSerialization['destLat'] as num).toDouble(),
      destLng: (jsonSerialization['destLng'] as num).toDouble(),
      tolls: (jsonSerialization['tolls'] as num?)?.toDouble(),
      parking: (jsonSerialization['parking'] as num?)?.toDouble(),
      totalKm: (jsonSerialization['totalKm'] as num?)?.toDouble(),
      litres: (jsonSerialization['litres'] as num?)?.toDouble(),
      fuelRupees: jsonSerialization['fuelRupees'] as int?,
      totalRupees: jsonSerialization['totalRupees'] as int?,
      driverShareRupees: jsonSerialization['driverShareRupees'] as int?,
      standbyCount: jsonSerialization['standbyCount'] as int?,
      recurringDaysCsv: jsonSerialization['recurringDaysCsv'] as String?,
      confirmDeadlineAt: jsonSerialization['confirmDeadlineAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['confirmDeadlineAt'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String offerKey;

  String driverUserKey;

  String stage;

  String rideCode;

  DateTime departureAt;

  double originLat;

  double originLng;

  double destLat;

  double destLng;

  double tolls;

  double parking;

  double totalKm;

  double litres;

  int fuelRupees;

  int totalRupees;

  int driverShareRupees;

  int standbyCount;

  String recurringDaysCsv;

  DateTime? confirmDeadlineAt;

  DateTime createdAt;

  /// Returns a shallow copy of this [RideGroupRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideGroupRecord copyWith({
    int? id,
    String? offerKey,
    String? driverUserKey,
    String? stage,
    String? rideCode,
    DateTime? departureAt,
    double? originLat,
    double? originLng,
    double? destLat,
    double? destLng,
    double? tolls,
    double? parking,
    double? totalKm,
    double? litres,
    int? fuelRupees,
    int? totalRupees,
    int? driverShareRupees,
    int? standbyCount,
    String? recurringDaysCsv,
    DateTime? confirmDeadlineAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideGroupRecord',
      if (id != null) 'id': id,
      'offerKey': offerKey,
      'driverUserKey': driverUserKey,
      'stage': stage,
      'rideCode': rideCode,
      'departureAt': departureAt.toJson(),
      'originLat': originLat,
      'originLng': originLng,
      'destLat': destLat,
      'destLng': destLng,
      'tolls': tolls,
      'parking': parking,
      'totalKm': totalKm,
      'litres': litres,
      'fuelRupees': fuelRupees,
      'totalRupees': totalRupees,
      'driverShareRupees': driverShareRupees,
      'standbyCount': standbyCount,
      'recurringDaysCsv': recurringDaysCsv,
      if (confirmDeadlineAt != null)
        'confirmDeadlineAt': confirmDeadlineAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideGroupRecord',
      if (id != null) 'id': id,
      'offerKey': offerKey,
      'driverUserKey': driverUserKey,
      'stage': stage,
      'rideCode': rideCode,
      'departureAt': departureAt.toJson(),
      'originLat': originLat,
      'originLng': originLng,
      'destLat': destLat,
      'destLng': destLng,
      'tolls': tolls,
      'parking': parking,
      'totalKm': totalKm,
      'litres': litres,
      'fuelRupees': fuelRupees,
      'totalRupees': totalRupees,
      'driverShareRupees': driverShareRupees,
      'standbyCount': standbyCount,
      'recurringDaysCsv': recurringDaysCsv,
      if (confirmDeadlineAt != null)
        'confirmDeadlineAt': confirmDeadlineAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideGroupRecordImpl extends RideGroupRecord {
  _RideGroupRecordImpl({
    int? id,
    required String offerKey,
    required String driverUserKey,
    String? stage,
    String? rideCode,
    required DateTime departureAt,
    required double originLat,
    required double originLng,
    required double destLat,
    required double destLng,
    double? tolls,
    double? parking,
    double? totalKm,
    double? litres,
    int? fuelRupees,
    int? totalRupees,
    int? driverShareRupees,
    int? standbyCount,
    String? recurringDaysCsv,
    DateTime? confirmDeadlineAt,
    DateTime? createdAt,
  }) : super._(
         id: id,
         offerKey: offerKey,
         driverUserKey: driverUserKey,
         stage: stage,
         rideCode: rideCode,
         departureAt: departureAt,
         originLat: originLat,
         originLng: originLng,
         destLat: destLat,
         destLng: destLng,
         tolls: tolls,
         parking: parking,
         totalKm: totalKm,
         litres: litres,
         fuelRupees: fuelRupees,
         totalRupees: totalRupees,
         driverShareRupees: driverShareRupees,
         standbyCount: standbyCount,
         recurringDaysCsv: recurringDaysCsv,
         confirmDeadlineAt: confirmDeadlineAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RideGroupRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideGroupRecord copyWith({
    Object? id = _Undefined,
    String? offerKey,
    String? driverUserKey,
    String? stage,
    String? rideCode,
    DateTime? departureAt,
    double? originLat,
    double? originLng,
    double? destLat,
    double? destLng,
    double? tolls,
    double? parking,
    double? totalKm,
    double? litres,
    int? fuelRupees,
    int? totalRupees,
    int? driverShareRupees,
    int? standbyCount,
    String? recurringDaysCsv,
    DateTime? confirmDeadlineAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  }) {
    return RideGroupRecord(
      id: id is int? ? id : this.id,
      offerKey: offerKey ?? this.offerKey,
      driverUserKey: driverUserKey ?? this.driverUserKey,
      stage: stage ?? this.stage,
      rideCode: rideCode ?? this.rideCode,
      departureAt: departureAt ?? this.departureAt,
      originLat: originLat ?? this.originLat,
      originLng: originLng ?? this.originLng,
      destLat: destLat ?? this.destLat,
      destLng: destLng ?? this.destLng,
      tolls: tolls ?? this.tolls,
      parking: parking ?? this.parking,
      totalKm: totalKm ?? this.totalKm,
      litres: litres ?? this.litres,
      fuelRupees: fuelRupees ?? this.fuelRupees,
      totalRupees: totalRupees ?? this.totalRupees,
      driverShareRupees: driverShareRupees ?? this.driverShareRupees,
      standbyCount: standbyCount ?? this.standbyCount,
      recurringDaysCsv: recurringDaysCsv ?? this.recurringDaysCsv,
      confirmDeadlineAt: confirmDeadlineAt is _isc.UndefinedSentinel
          ? this.confirmDeadlineAt
          : confirmDeadlineAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
