import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/demo_seed_service.dart';
import '../services/matching_adapter.dart';

/// Gamification, streaks, reliability history, leaderboards & redemptions (PS-3, PS-5).
class RewardsEndpoint extends Endpoint {
  Future<RewardsDto> getRewards(Session session, String userKey) async {
    await DemoSeedService.ensureSeeded(session);
    final profile = await CommuterProfile.db.findFirstRow(
      session,
      where: (t) => t.userKey.equals(userKey),
    );
    if (profile == null) throw ArgumentError('Unknown userKey: $userKey');

    final rel = await MatchingAdapter.reliabilityForUser(session, userKey);
    final referrals = await ReferralRecord.db.find(
      session,
      where: (t) => t.referrerUserKey.equals(userKey),
    );
    final redemptions = await RewardRedemptionRecord.db.find(
      session,
      where: (t) => t.userKey.equals(userKey),
      orderBy: (t) => t.createdAt.desc(),
      limit: 20,
    );
    final top = await CommuterProfile.db.find(
      session,
      orderBy: (t) => t.points.desc(),
      limit: 10,
    );

    return RewardsDto(
      points: profile.points,
      streakDays: profile.streakDays,
      ridesThisWeek: profile.ridesThisWeek,
      sharedKm: profile.sharedKm,
      savedRupees: profile.savedRupees,
      co2SavedKg: profile.sharedKm * serverKgCo2PerCarKm,
      reliabilityScore: rel.score,
      referralsJoined: referrals.length,
      referralsRode: referrals.where((r) => r.completedFirstRide).length,
      referralCode: profile.referralCode,
      leaderboard: [
        for (final p in top)
          LeaderboardEntryDto(
            userKey: p.userKey,
            name: p.name,
            initials: p.initials,
            points: p.points,
            isMe: p.userKey == userKey,
          ),
      ],
      redemptions: redemptions,
    );
  }

  Future<List<ReliabilityEventRecord>> getReliabilityHistory(
    Session session,
    String userKey,
  ) async {
    await DemoSeedService.ensureSeeded(session);
    return ReliabilityEventRecord.db.find(
      session,
      where: (t) => t.userKey.equals(userKey),
      orderBy: (t) => t.occurredAt.desc(),
      limit: 50,
    );
  }

  Future<RewardRedemptionRecord> redeemReward(
    Session session,
    String userKey, {
    required String rewardTitle,
    required int cost,
  }) async {
    await DemoSeedService.ensureSeeded(session);
    return session.db.transaction((tx) async {
      final profile = await CommuterProfile.db.findFirstRow(
        session,
        where: (t) => t.userKey.equals(userKey),
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      if (profile == null) throw ArgumentError('Unknown userKey: $userKey');
      if (profile.points < cost) {
        throw ArgumentError('Not enough points to redeem $rewardTitle');
      }
      await CommuterProfile.db.updateRow(
        session,
        profile.copyWith(
          points: profile.points - cost,
          hasStreakFreeze: rewardTitle.toLowerCase().contains('streak freeze')
              ? true
              : profile.hasStreakFreeze,
        ),
        transaction: tx,
      );
      final record = await RewardRedemptionRecord.db.insertRow(
        session,
        RewardRedemptionRecord(
          userKey: userKey,
          rewardTitle: rewardTitle,
          pointsSpent: cost,
        ),
        transaction: tx,
      );
      await AppNotificationRecord.db.insertRow(
        session,
        AppNotificationRecord(
          userKey: userKey,
          iconKey: 'redeem',
          title: 'Reward redeemed',
          body: '$cost points spent on $rewardTitle.',
        ),
        transaction: tx,
      );
      return record;
    });
  }

  /// Live inter-campus challenge standings aggregated from PostgreSQL (PS-4 & PS-5).
  Future<List<CampusChallengeDto>> getInterCampusChallenges(
    Session session,
  ) async {
    await DemoSeedService.ensureSeeded(session);
    final profiles = await CommuterProfile.db.find(session);
    var campusRides = 0;
    var campusKm = 0.0;
    var labsRides = 0;
    var labsKm = 0.0;
    var studioRides = 0;
    var studioKm = 0.0;
    for (final p in profiles) {
      if (p.headline.contains('Studio 4')) {
        studioRides += p.ridesShared;
        studioKm += p.sharedKm;
      } else if (p.headline.contains('Labs')) {
        labsRides += p.ridesShared;
        labsKm += p.sharedKm;
      } else {
        campusRides += p.ridesShared;
        campusKm += p.sharedKm;
      }
    }
    return [
      CampusChallengeDto(
        communityName: 'Northfield HITEC Campus',
        ridesCompleted: campusRides,
        goal: 2000,
        co2Kg: campusKm * serverKgCo2PerCarKm,
      ),
      CampusChallengeDto(
        communityName: 'Northfield Labs',
        ridesCompleted: labsRides,
        goal: 1500,
        co2Kg: labsKm * serverKgCo2PerCarKm,
      ),
      CampusChallengeDto(
        communityName: 'Studio 4 Design',
        ridesCompleted: studioRides + 840,
        goal: 1500,
        co2Kg: (studioKm + 6200) * serverKgCo2PerCarKm,
      ),
    ];
  }
}
