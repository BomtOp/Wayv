import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/demo_seed_service.dart';

/// Manages saved commuter preferences and driver offers (PS-1).
class CommuteEndpoint extends Endpoint {
  Future<CommutePreference> getCommute(
    Session session,
    String userKey,
  ) async {
    await DemoSeedService.ensureSeeded(session);
    final existing = await CommutePreference.db.findFirstRow(
      session,
      where: (t) => t.userKey.equals(userKey),
    );
    if (existing != null) return existing;
    return CommutePreference.db.insertRow(
      session,
      CommutePreference(
        userKey: userKey,
        pickupPlaceId: 'jubilee',
        dropPlaceId: 'campus',
        earliestMin: 8 * 60,
        latestMin: 8 * 60 + 25,
      ),
    );
  }

  Future<CommutePreference> saveCommute(
    Session session,
    CommutePreference preference,
  ) async {
    await DemoSeedService.ensureSeeded(session);
    final existing = await CommutePreference.db.findFirstRow(
      session,
      where: (t) => t.userKey.equals(preference.userKey),
    );
    if (existing == null) {
      return CommutePreference.db.insertRow(session, preference);
    }
    return CommutePreference.db.updateRow(
      session,
      preference.copyWith(id: existing.id, updatedAt: DateTime.now().toUtc()),
    );
  }

  Future<List<DriverOfferRecord>> listActiveOffers(Session session) async {
    await DemoSeedService.ensureSeeded(session);
    return DriverOfferRecord.db.find(
      session,
      where: (t) => t.active.equals(true),
      orderBy: (t) => t.departureAt,
    );
  }

  /// Publishes or updates a driver's ride offer (PS-1).
  Future<DriverOfferRecord> publishOffer(
    Session session,
    String driverUserKey, {
    required String originPlaceId,
    required String destPlaceId,
    required DateTime departureAt,
    required int seats,
    required String vehicle,
    required int maxDetourMin,
    required bool womenOnly,
    required String recurringDaysCsv,
  }) async {
    await DemoSeedService.ensureSeeded(session);
    final profile = await CommuterProfile.db.findFirstRow(
      session,
      where: (t) => t.userKey.equals(driverUserKey),
    );
    if (profile == null) {
      throw ArgumentError('Unknown driver: $driverUserKey');
    }
    final origin = serverPlaceById(originPlaceId);
    final dest = serverPlaceById(destPlaceId);
    final offerKey = 'o_$driverUserKey';
    final existing = await DriverOfferRecord.db.findFirstRow(
      session,
      where: (t) => t.offerKey.equals(offerKey),
    );
    if (existing != null) {
      return DriverOfferRecord.db.updateRow(
        session,
        existing.copyWith(
          originLat: origin.point.lat,
          originLng: origin.point.lng,
          destLat: dest.point.lat,
          destLng: dest.point.lng,
          departureAt: departureAt,
          seats: seats.clamp(1, 6),
          vehicle: vehicle,
          maxDetourMin: maxDetourMin.clamp(2, 30),
          womenOnly: womenOnly,
          recurringDaysCsv: recurringDaysCsv,
          active: true,
        ),
      );
    }
    return DriverOfferRecord.db.insertRow(
      session,
      DriverOfferRecord(
        offerKey: offerKey,
        driverUserKey: driverUserKey,
        driverName: profile.name,
        originLat: origin.point.lat,
        originLng: origin.point.lng,
        destLat: dest.point.lat,
        destLng: dest.point.lng,
        departureAt: departureAt,
        seats: seats.clamp(1, 6),
        vehicle: vehicle,
        maxDetourMin: maxDetourMin.clamp(2, 30),
        gender: profile.gender,
        womenOnly: womenOnly,
        recurringDaysCsv: recurringDaysCsv,
        kmPerLitre: profile.kmPerLitre,
        communitySlug: profile.communitySlug,
        active: true,
      ),
    );
  }
}
