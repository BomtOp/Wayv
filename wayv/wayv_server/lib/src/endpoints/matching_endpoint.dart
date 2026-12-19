import 'package:serverpod/serverpod.dart';
import 'package:wayv_matching/wayv_matching.dart';

import '../generated/protocol.dart';
import '../services/demo_seed_service.dart';
import '../services/matching_adapter.dart';

/// Server-side ride matching & personalised partner recommendations (PS-1, PS-4, PS-5).
class MatchingEndpoint extends Endpoint {
  Future<MatchSearchDto> findMatches(
    Session session,
    String userKey,
  ) async {
    await DemoSeedService.ensureSeeded(session);
    final sw = Stopwatch()..start();

    final profile = await CommuterProfile.db.findFirstRow(
      session,
      where: (t) => t.userKey.equals(userKey),
    );
    if (profile == null) {
      throw ArgumentError('Unknown userKey: $userKey');
    }
    final pref =
        await CommutePreference.db.findFirstRow(
          session,
          where: (t) => t.userKey.equals(userKey),
        ) ??
        CommutePreference(
          userKey: userKey,
          pickupPlaceId: 'jubilee',
          dropPlaceId: 'campus',
          earliestMin: 8 * 60,
          latestMin: 8 * 60 + 25,
        );

    final offerRecords = await DriverOfferRecord.db.find(
      session,
      where: (t) => t.active.equals(true) & t.driverUserKey.notEquals(userKey),
    );
    final driverKeys = offerRecords.map((o) => o.driverUserKey).toSet();
    final driverProfiles = {
      for (final p in await CommuterProfile.db.find(
        session,
        where: (t) => t.userKey.inSet(driverKeys),
      ))
        p.userKey: p,
    };
    final relMap = await MatchingAdapter.reliabilityMap(
      session,
      {userKey, ...driverKeys},
    );

    final request = MatchingAdapter.toRiderRequest(
      profile,
      pref,
      reliability: relMap[userKey] ?? 0.8,
    );
    final offers = [
      for (final o in offerRecords)
        MatchingAdapter.toDriverOffer(
          o,
          reliability: relMap[o.driverUserKey] ?? 0.8,
        ),
    ];

    final engine = MatchingAdapter.createEngine();
    final ranked = await engine.rankDriversForRider(request, offers);

    final feasible = <MatchItemDto>[];
    final rejected = <MatchItemDto>[];
    for (final m in ranked) {
      final dp = driverProfiles[m.offer.userId];
      if (dp == null) continue;
      final dto = MatchingAdapter.toMatchItemDto(m, dp);
      if (m.feasible) {
        feasible.add(dto);
      } else {
        rejected.add(dto);
      }
    }

    if (feasible.isNotEmpty) {
      await AppNotificationRecord.db.insertRow(
        session,
        AppNotificationRecord(
          userKey: userKey,
          iconKey: 'match',
          title: '${feasible.length} compatible rides found',
          body:
              'Best match: ${feasible.first.driverName.split(' ').first}, ${(feasible.first.score * 100).round()}% compatible.',
        ),
      );
    }

    return MatchSearchDto(
      candidatesScanned: offerRecords.length,
      searchMs: sw.elapsedMilliseconds,
      sourceLabel: MatchingAdapter.routeProvider.sourceLabel,
      feasible: feasible,
      rejected: rejected,
    );
  }

  /// Computes personalised partner recommendations from past completed rides
  /// and recurring commute overlap (PS-1 & PS-5).
  Future<List<PartnerRecommendationDto>> getRecommendations(
    Session session,
    String userKey,
  ) async {
    await DemoSeedService.ensureSeeded(session);
    final profile = await CommuterProfile.db.findFirstRow(
      session,
      where: (t) => t.userKey.equals(userKey),
    );
    final pref = await CommutePreference.db.findFirstRow(
      session,
      where: (t) => t.userKey.equals(userKey),
    );

    // Build history from completed ride groups and past paid rides.
    final payments = await PaymentRecord.db.find(
      session,
      where: (t) => t.payerUserKey.equals(userKey) & t.status.equals('paid'),
      orderBy: (t) => t.createdAt.desc(),
      limit: 30,
    );
    final partnerKeys = payments.map((p) => p.payeeUserKey).toSet();
    final relMap = await MatchingAdapter.reliabilityMap(session, partnerKeys);
    final profiles = {
      for (final p in await CommuterProfile.db.find(
        session,
        where: (t) => t.userKey.inSet(partnerKeys),
      ))
        p.userKey: p,
    };

    final history = <CommuteHistoryEntry>[
      for (final p in payments)
        CommuteHistoryEntry(
          partnerUserId: p.payeeUserKey,
          partnerName: p.payeeName,
          completedAt: p.createdAt,
          weekday: p.createdAt.weekday,
          routeOverlap: 0.92,
          partnerReliability: relMap[p.payeeUserKey] ?? 0.9,
          sameCommunity:
              profile?.communitySlug != null &&
              profiles[p.payeeUserKey]?.communitySlug == profile?.communitySlug,
        ),
    ];

    final engine = MatchingAdapter.createEngine();
    final recs = engine.recommendPartners(
      history,
      preferredDays: pref == null
          ? const {1, 2, 3, 4, 5}
          : MatchingAdapter.parseDays(pref.recurringDaysCsv),
      limit: 4,
    );
    return [
      for (final r in recs)
        PartnerRecommendationDto(
          partnerUserKey: r.partnerUserId,
          partnerName: r.partnerName,
          sharedRides: r.sharedRides,
          score: r.score,
          reason: r.reason,
        ),
    ];
  }
}
