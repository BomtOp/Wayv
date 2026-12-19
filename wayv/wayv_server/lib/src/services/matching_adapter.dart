import 'package:serverpod/serverpod.dart';
import 'package:wayv_matching/wayv_matching.dart';

import '../generated/protocol.dart';
import 'demo_seed_service.dart';

/// Bridges PostgreSQL records and `packages/wayv_matching` domain objects.
class MatchingAdapter {
  static const routeProvider = StraightLineRouteProvider();

  static MatchingEngine createEngine() => MatchingEngine(routes: routeProvider);

  static Gender parseGender(String raw) => switch (raw) {
    'female' => Gender.female,
    'male' => Gender.male,
    'other' => Gender.other,
    _ => Gender.undisclosed,
  };

  static VehicleType parseVehicle(String raw) =>
      raw == 'bike' ? VehicleType.bike : VehicleType.car;

  static Set<int> parseDays(String csv) {
    if (csv.trim().isEmpty) return const {};
    return csv
        .split(',')
        .map((s) => int.tryParse(s.trim()))
        .whereType<int>()
        .toSet();
  }

  static ReliabilityEventType parseReliabilityEvent(String raw) =>
      switch (raw) {
        'onTime' => ReliabilityEventType.onTime,
        'late' => ReliabilityEventType.late,
        'cancelledEarly' => ReliabilityEventType.cancelledEarly,
        'cancelledLate' => ReliabilityEventType.cancelledLate,
        'noShow' => ReliabilityEventType.noShow,
        'emergency' => ReliabilityEventType.emergency,
        _ => ReliabilityEventType.onTime,
      };

  static Future<ReliabilityReport> reliabilityForUser(
    Session session,
    String userKey,
  ) async {
    final rows = await ReliabilityEventRecord.db.find(
      session,
      where: (t) => t.userKey.equals(userKey),
      orderBy: (t) => t.occurredAt,
    );
    final events = rows
        .map(
          (r) => ReliabilityEvent(
            parseReliabilityEvent(r.eventType),
            r.occurredAt,
          ),
        )
        .toList();
    return const ReliabilityScorer().score(events);
  }

  static Future<Map<String, double>> reliabilityMap(
    Session session,
    Iterable<String> userKeys,
  ) async {
    final keys = userKeys.toSet();
    if (keys.isEmpty) return const {};
    final rows = await ReliabilityEventRecord.db.find(
      session,
      where: (t) => t.userKey.inSet(keys),
      orderBy: (t) => t.occurredAt,
    );
    final byUser = <String, List<ReliabilityEvent>>{};
    for (final r in rows) {
      byUser
          .putIfAbsent(r.userKey, () => [])
          .add(
            ReliabilityEvent(parseReliabilityEvent(r.eventType), r.occurredAt),
          );
    }
    const scorer = ReliabilityScorer();
    return {
      for (final k in keys) k: scorer.score(byUser[k] ?? const []).score,
    };
  }

  static DriverOffer toDriverOffer(
    DriverOfferRecord rec, {
    required double reliability,
  }) {
    return DriverOffer(
      id: rec.offerKey,
      userId: rec.driverUserKey,
      name: rec.driverName,
      origin: GeoPoint(rec.originLat, rec.originLng),
      destination: GeoPoint(rec.destLat, rec.destLng),
      departure: rec.departureAt,
      seats: rec.seats,
      vehicle: parseVehicle(rec.vehicle),
      maxDetour: Duration(minutes: rec.maxDetourMin),
      reliability: reliability,
      gender: parseGender(rec.gender),
      womenOnly: rec.womenOnly,
      recurringDays: parseDays(rec.recurringDaysCsv),
      kmPerLitre: rec.kmPerLitre,
      communityId: rec.communitySlug,
    );
  }

  static RiderRequest toRiderRequest(
    CommuterProfile profile,
    CommutePreference pref, {
    required double reliability,
  }) {
    final demoDay = DateTime.utc(2026, 12, 22);
    final earliest = demoDay.add(Duration(minutes: pref.earliestMin));
    final latest = demoDay.add(Duration(minutes: pref.latestMin));
    final pickup = serverPlaceById(pref.pickupPlaceId);
    final drop = serverPlaceById(pref.dropPlaceId);
    return RiderRequest(
      id: 'r_${profile.userKey}',
      userId: profile.userKey,
      name: profile.name,
      pickup: pickup.point,
      drop: drop.point,
      pickupWindow: TimeWindow(earliest, latest),
      maxWalkMeters: pref.maxWalkMeters,
      vehicle: parseVehicle(pref.vehicle),
      reliability: reliability,
      gender: parseGender(profile.gender),
      womenOnly: pref.womenOnly,
      recurringDays: parseDays(pref.recurringDaysCsv),
      communityId: profile.communityVerified ? profile.communitySlug : null,
    );
  }

  static MatchItemDto toMatchItemDto(
    MatchResult m,
    CommuterProfile driverProfile,
  ) {
    var estFare = 0;
    if (m.feasible && m.plan != null) {
      final breakdown = const FareCalculator().split(
        RideGroup(m.plan!, [m], const []),
        const TripCosts(
          fuelPricePerLitre: serverPetrolPricePerLitre,
          parking: 30,
        ),
      );
      estFare = breakdown.shares
          .firstWhere((s) => !s.isDriver, orElse: () => breakdown.driverShare)
          .totalRupees;
    }
    final ratingTenths = driverProfile.ratingCount == 0
        ? 47
        : (driverProfile.ratingSum * 10 / driverProfile.ratingCount).round();
    return MatchItemDto(
      offerKey: m.offer.id,
      driverUserKey: m.offer.userId,
      driverName: driverProfile.name,
      vehicle: driverProfile.vehicle ?? m.offer.vehicle.name,
      plate: driverProfile.plate,
      ratingTenths: ratingTenths,
      driverReliability: m.offer.reliability,
      feasible: m.feasible,
      rejections: m.rejections.map((r) => r.label).toList(),
      score: m.score,
      detourScore: m.detourScore,
      timeScore: m.timeScore,
      walkScore: m.walkScore,
      reliabilityScore: m.reliabilityScore,
      routeOverlap: m.routeOverlap,
      addedDetourSec: m.addedDetour.inSeconds,
      addedDistanceMeters: m.addedDistanceMeters,
      walkMeters: m.walkMeters,
      pickupEta: m.pickupEta,
      arrivalEta: m.plan?.arrival,
      estimatedFareRupees: estFare,
      communityMatch: m.communityMatch,
      isRecurring: m.isRecurring,
      commonDaysCount: m.commonDays.length,
      explanations: m.explanation,
    );
  }
}
