import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/demo_seed_service.dart';

/// Verified communities, announcements, ambassadors, demand density, and
/// referral tracking (PS-4).
class CommunityEndpoint extends Endpoint {
  Future<CommunityDashboardDto> getDashboard(
    Session session,
    String userKey,
  ) async {
    await DemoSeedService.ensureSeeded(session);
    final me = await CommuterProfile.db.findFirstRow(
      session,
      where: (t) => t.userKey.equals(userKey),
    );
    final slug = me?.communitySlug ?? 'northfield';
    final community =
        await Community.db.findFirstRow(
          session,
          where: (t) => t.slug.equals(slug),
        ) ??
        Community(
          slug: 'northfield',
          name: 'Northfield Tech Campus',
          allowedDomainsCsv: 'northfield.edu.in,northfieldlabs.com',
        );

    final members = await CommuterProfile.db.find(
      session,
      where: (t) => t.communitySlug.equals(community.slug),
      orderBy: (t) => t.points.desc(),
    );
    final announcements = await CommunityAnnouncement.db.find(
      session,
      where: (t) => t.communitySlug.equals(community.slug),
      orderBy: (t) => t.createdAt.desc(),
      limit: 10,
    );

    final ambassadors = members.where((m) => m.isAmbassador).toList();
    final totalRides = members.fold<int>(0, (a, m) => a + m.ridesShared);
    final totalKm = members.fold<double>(0.0, (a, m) => a + m.sharedKm);

    // Compute live commuter demand density by area from saved commute preferences.
    final memberKeys = members.map((m) => m.userKey).toSet();
    final prefs = memberKeys.isEmpty
        ? const <CommutePreference>[]
        : await CommutePreference.db.find(
            session,
            where: (t) => t.userKey.inSet(memberKeys),
          );
    final counts = <String, int>{};
    for (final p in prefs) {
      final area = serverPlaceById(p.pickupPlaceId).area;
      counts[area] = (counts[area] ?? 0) + 1;
    }
    final maxCount = counts.values.isEmpty
        ? 1
        : counts.values.reduce((a, b) => a > b ? a : b);
    final areaDemand = <String, double>{
      for (final e in counts.entries)
        e.key: (e.value / maxCount).clamp(0.0, 1.0),
    };

    final leaderboard = [
      for (final m in members.take(10))
        LeaderboardEntryDto(
          userKey: m.userKey,
          name: m.name,
          initials: m.initials,
          points: m.points,
          isMe: m.userKey == userKey,
        ),
    ];

    return CommunityDashboardDto(
      community: community,
      memberCount: members.length,
      ridesThisMonth: totalRides,
      co2AvoidedKg: totalKm * serverKgCo2PerCarKm,
      announcements: announcements,
      ambassadors: ambassadors,
      areaDemand: areaDemand,
      leaderboard: leaderboard,
    );
  }

  /// Applies a friend's referral code; reward points are unlocked only after
  /// the referred user completes their first shared ride (PS-4 & PS-5).
  Future<ReferralRecord> applyReferralCode(
    Session session,
    String refereeUserKey,
    String code,
  ) async {
    await DemoSeedService.ensureSeeded(session);
    final normalized = code.trim().toUpperCase();
    final referrer = await CommuterProfile.db.findFirstRow(
      session,
      where: (t) => t.referralCode.equals(normalized),
    );
    if (referrer == null) {
      throw ArgumentError('Referral code not found: $normalized');
    }
    if (referrer.userKey == refereeUserKey) {
      throw ArgumentError('You cannot use your own referral code');
    }
    final existing = await ReferralRecord.db.findFirstRow(
      session,
      where: (t) => t.refereeUserKey.equals(refereeUserKey),
    );
    if (existing != null) return existing;

    return ReferralRecord.db.insertRow(
      session,
      ReferralRecord(
        referrerUserKey: referrer.userKey,
        refereeUserKey: refereeUserKey,
        code: normalized,
        completedFirstRide: false,
        pointsAwarded: 0,
      ),
    );
  }

  /// Posts a new community announcement (Campus Ambassadors, PS-4).
  Future<CommunityAnnouncement> postAnnouncement(
    Session session,
    String userKey, {
    required String title,
    required String body,
  }) async {
    await DemoSeedService.ensureSeeded(session);
    final profile = await CommuterProfile.db.findFirstRow(
      session,
      where: (t) => t.userKey.equals(userKey),
    );
    if (profile == null) throw ArgumentError('Unknown user: $userKey');
    final slug = profile.communitySlug ?? 'northfield';
    return CommunityAnnouncement.db.insertRow(
      session,
      CommunityAnnouncement(
        communitySlug: slug,
        title: title.trim(),
        body: body.trim(),
      ),
    );
  }
}
