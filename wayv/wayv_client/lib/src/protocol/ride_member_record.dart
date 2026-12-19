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

abstract class RideMemberRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideMemberRecord._({
    this.id,
    required this.rideGroupId,
    required this.riderUserKey,
    required this.riderName,
    required this.pickupLat,
    required this.pickupLng,
    required this.dropLat,
    required this.dropLng,
    required this.pickupEta,
    double? inCarKm,
    int? sharedRupees,
    int? detourRupees,
    int? totalRupees,
    bool? committed,
    bool? noShow,
    this.ratingGiven,
  }) : inCarKm = inCarKm ?? 0.0,
       sharedRupees = sharedRupees ?? 0,
       detourRupees = detourRupees ?? 0,
       totalRupees = totalRupees ?? 0,
       committed = committed ?? false,
       noShow = noShow ?? false;

  factory RideMemberRecord({
    int? id,
    required int rideGroupId,
    required String riderUserKey,
    required String riderName,
    required double pickupLat,
    required double pickupLng,
    required double dropLat,
    required double dropLng,
    required DateTime pickupEta,
    double? inCarKm,
    int? sharedRupees,
    int? detourRupees,
    int? totalRupees,
    bool? committed,
    bool? noShow,
    int? ratingGiven,
  }) = _RideMemberRecordImpl;

  factory RideMemberRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideMemberRecord(
      id: jsonSerialization['id'] as int?,
      rideGroupId: jsonSerialization['rideGroupId'] as int,
      riderUserKey: jsonSerialization['riderUserKey'] as String,
      riderName: jsonSerialization['riderName'] as String,
      pickupLat: (jsonSerialization['pickupLat'] as num).toDouble(),
      pickupLng: (jsonSerialization['pickupLng'] as num).toDouble(),
      dropLat: (jsonSerialization['dropLat'] as num).toDouble(),
      dropLng: (jsonSerialization['dropLng'] as num).toDouble(),
      pickupEta: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['pickupEta'],
      ),
      inCarKm: (jsonSerialization['inCarKm'] as num?)?.toDouble(),
      sharedRupees: jsonSerialization['sharedRupees'] as int?,
      detourRupees: jsonSerialization['detourRupees'] as int?,
      totalRupees: jsonSerialization['totalRupees'] as int?,
      committed: jsonSerialization['committed'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['committed']),
      noShow: jsonSerialization['noShow'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['noShow']),
      ratingGiven: jsonSerialization['ratingGiven'] as int?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int rideGroupId;

  String riderUserKey;

  String riderName;

  double pickupLat;

  double pickupLng;

  double dropLat;

  double dropLng;

  DateTime pickupEta;

  double inCarKm;

  int sharedRupees;

  int detourRupees;

  int totalRupees;

  bool committed;

  bool noShow;

  int? ratingGiven;

  /// Returns a shallow copy of this [RideMemberRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideMemberRecord copyWith({
    int? id,
    int? rideGroupId,
    String? riderUserKey,
    String? riderName,
    double? pickupLat,
    double? pickupLng,
    double? dropLat,
    double? dropLng,
    DateTime? pickupEta,
    double? inCarKm,
    int? sharedRupees,
    int? detourRupees,
    int? totalRupees,
    bool? committed,
    bool? noShow,
    int? ratingGiven,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideMemberRecord',
      if (id != null) 'id': id,
      'rideGroupId': rideGroupId,
      'riderUserKey': riderUserKey,
      'riderName': riderName,
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'dropLat': dropLat,
      'dropLng': dropLng,
      'pickupEta': pickupEta.toJson(),
      'inCarKm': inCarKm,
      'sharedRupees': sharedRupees,
      'detourRupees': detourRupees,
      'totalRupees': totalRupees,
      'committed': committed,
      'noShow': noShow,
      if (ratingGiven != null) 'ratingGiven': ratingGiven,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideMemberRecord',
      if (id != null) 'id': id,
      'rideGroupId': rideGroupId,
      'riderUserKey': riderUserKey,
      'riderName': riderName,
      'pickupLat': pickupLat,
      'pickupLng': pickupLng,
      'dropLat': dropLat,
      'dropLng': dropLng,
      'pickupEta': pickupEta.toJson(),
      'inCarKm': inCarKm,
      'sharedRupees': sharedRupees,
      'detourRupees': detourRupees,
      'totalRupees': totalRupees,
      'committed': committed,
      'noShow': noShow,
      if (ratingGiven != null) 'ratingGiven': ratingGiven,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideMemberRecordImpl extends RideMemberRecord {
  _RideMemberRecordImpl({
    int? id,
    required int rideGroupId,
    required String riderUserKey,
    required String riderName,
    required double pickupLat,
    required double pickupLng,
    required double dropLat,
    required double dropLng,
    required DateTime pickupEta,
    double? inCarKm,
    int? sharedRupees,
    int? detourRupees,
    int? totalRupees,
    bool? committed,
    bool? noShow,
    int? ratingGiven,
  }) : super._(
         id: id,
         rideGroupId: rideGroupId,
         riderUserKey: riderUserKey,
         riderName: riderName,
         pickupLat: pickupLat,
         pickupLng: pickupLng,
         dropLat: dropLat,
         dropLng: dropLng,
         pickupEta: pickupEta,
         inCarKm: inCarKm,
         sharedRupees: sharedRupees,
         detourRupees: detourRupees,
         totalRupees: totalRupees,
         committed: committed,
         noShow: noShow,
         ratingGiven: ratingGiven,
       );

  /// Returns a shallow copy of this [RideMemberRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideMemberRecord copyWith({
    Object? id = _Undefined,
    int? rideGroupId,
    String? riderUserKey,
    String? riderName,
    double? pickupLat,
    double? pickupLng,
    double? dropLat,
    double? dropLng,
    DateTime? pickupEta,
    double? inCarKm,
    int? sharedRupees,
    int? detourRupees,
    int? totalRupees,
    bool? committed,
    bool? noShow,
    Object? ratingGiven = _Undefined,
  }) {
    return RideMemberRecord(
      id: id is int? ? id : this.id,
      rideGroupId: rideGroupId ?? this.rideGroupId,
      riderUserKey: riderUserKey ?? this.riderUserKey,
      riderName: riderName ?? this.riderName,
      pickupLat: pickupLat ?? this.pickupLat,
      pickupLng: pickupLng ?? this.pickupLng,
      dropLat: dropLat ?? this.dropLat,
      dropLng: dropLng ?? this.dropLng,
      pickupEta: pickupEta ?? this.pickupEta,
      inCarKm: inCarKm ?? this.inCarKm,
      sharedRupees: sharedRupees ?? this.sharedRupees,
      detourRupees: detourRupees ?? this.detourRupees,
      totalRupees: totalRupees ?? this.totalRupees,
      committed: committed ?? this.committed,
      noShow: noShow ?? this.noShow,
      ratingGiven: ratingGiven is int? ? ratingGiven : this.ratingGiven,
    );
  }
}
