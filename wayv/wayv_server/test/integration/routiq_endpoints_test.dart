import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given ROUTIQ endpoints', (sessionBuilder, endpoints) {
    test(
      'seeds demo world, verifies community, and finds matches (PS-1 & PS-4)',
      () async {
        final profile = await endpoints.bootstrap.seedAndGetProfile(
          sessionBuilder,
          'u_rohit',
        );
        expect(profile.name, 'Rohit Naidu');

        final verified = await endpoints.bootstrap.verifyCommunity(
          sessionBuilder,
          'u_rohit',
          'rohit@northfield.edu.in',
        );
        expect(verified.communityVerified, isTrue);
        expect(verified.communitySlug, 'northfield');

        final search = await endpoints.matching.findMatches(
          sessionBuilder,
          'u_rohit',
        );
        expect(search.candidatesScanned, greaterThan(5));
        expect(search.feasible, isNotEmpty);
        expect(search.feasible.first.communityMatch, isTrue);
        expect(
          search.feasible.first.explanations,
          contains('Same verified community'),
        );

        final recs = await endpoints.matching.getRecommendations(
          sessionBuilder,
          'u_rohit',
        );
        expect(recs, isNotEmpty);
      },
    );

    test(
      'confirms ride, updates tolls/parking, reports no-show, completes & settles payment (PS-2, PS-3, PS-5)',
      () async {
        final search = await endpoints.matching.findMatches(
          sessionBuilder,
          'u_rohit',
        );
        final best = search.feasible.first;

        final ride = await endpoints.ride.confirmRide(
          sessionBuilder,
          'u_rohit',
          best.offerKey,
        );
        expect(ride.group.id, isNotNull);
        expect(ride.members, isNotEmpty);

        final updatedCosts = await endpoints.ride.updateTripCosts(
          sessionBuilder,
          ride.group.id!,
          tolls: 40,
          parking: 30,
        );
        expect(updatedCosts.group.tolls, 40);
        expect(updatedCosts.group.parking, 30);

        // Advance through all stages to completion.
        var current = updatedCosts;
        for (var i = 0; i < 4; i++) {
          current = await endpoints.ride.advanceStage(
            sessionBuilder,
            ride.group.id!,
          );
        }
        expect(current.group.stage, 'completed');

        final wallet = await endpoints.wallet.getWallet(
          sessionBuilder,
          'u_rohit',
        );
        expect(wallet.payments, isNotEmpty);
        final latest = wallet.payments.first;
        expect(latest.status, 'pending');

        final disputed = await endpoints.wallet.raiseDispute(
          sessionBuilder,
          latest.id!,
          'Charged for a detour I did not take',
        );
        expect(disputed.status, 'disputed');

        final refunded = await endpoints.wallet.refundOrAdjust(
          sessionBuilder,
          latest.id!,
          note: 'Refunded after review',
        );
        expect(refunded.status, 'refunded');

        final rewards = await endpoints.rewards.getRewards(
          sessionBuilder,
          'u_rohit',
        );
        expect(rewards.points, greaterThan(1240));
        expect(rewards.ridesThisWeek, 4);

        final redeemed = await endpoints.rewards.redeemReward(
          sessionBuilder,
          'u_rohit',
          rewardTitle: 'Campus café coffee',
          cost: 300,
        );
        expect(redeemed.pointsSpent, 300);

        final dash = await endpoints.community.getDashboard(
          sessionBuilder,
          'u_rohit',
        );
        expect(dash.community.slug, 'northfield');
        expect(dash.areaDemand, isNotEmpty);
        expect(dash.ambassadors, isNotEmpty);

        final offer = await endpoints.commute.publishOffer(
          sessionBuilder,
          'u_asha',
          originPlaceId: 'kondapur',
          destPlaceId: 'campus',
          departureAt: DateTime.utc(2026, 12, 22, 8, 10),
          seats: 3,
          vehicle: 'car',
          maxDetourMin: 10,
          womenOnly: false,
          recurringDaysCsv: '1,2,3,4,5',
        );
        expect(offer.seats, 3);

        final ann = await endpoints.community.postAnnouncement(
          sessionBuilder,
          'u_asha',
          title: 'Durgam Cheruvu bridge traffic',
          body: 'Start 10 min early via Jubilee Hills.',
        );
        expect(ann.title, contains('Durgam Cheruvu'));

        // In-ride chat & pre-ride reminder check
        final msg = await endpoints.ride.sendRideMessage(
          sessionBuilder,
          ride.group.id!,
          'u_rohit',
          'At Cyber Towers gate!',
        );
        expect(msg.text, 'At Cyber Towers gate!');
        final msgs = await endpoints.ride.listRideMessages(
          sessionBuilder,
          ride.group.id!,
        );
        expect(msgs, hasLength(1));

        await endpoints.ride.triggerPreRideReminder(
          sessionBuilder,
          ride.group.id!,
        );

        // Inter-campus challenges & Streak Freeze
        final challenges = await endpoints.rewards.getInterCampusChallenges(
          sessionBuilder,
        );
        expect(challenges, hasLength(3));
        expect(challenges.first.ridesCompleted, greaterThan(0));

        final freeze = await endpoints.rewards.redeemReward(
          sessionBuilder,
          'u_rohit',
          rewardTitle: 'Streak Freeze (protects 1 missed day)',
          cost: 250,
        );
        expect(freeze.pointsSpent, 250);
      },
    );
    test(
      'typed voice commands run the real ride logic (late, ETA, driver cancel)',
      () async {
        final search = await endpoints.matching.findMatches(
          sessionBuilder,
          'u_rohit',
        );
        final ride = await endpoints.ride.confirmRide(
          sessionBuilder,
          'u_rohit',
          search.feasible.first.offerKey,
        );
        final gid = ride.group.id!;

        final late = await endpoints.voice.typedCommand(
          sessionBuilder,
          'मुझे दस मिनट देर होगी',
          'u_rohit',
          gid,
        );
        expect(late.ok, isTrue);
        expect(late.intent, 'runningLate');
        expect(late.languageCode, 'hi-IN');
        final chat = await endpoints.ride.listRideMessages(sessionBuilder, gid);
        expect(chat.last.text, contains('10 min late'));

        final eta = await endpoints.voice.typedCommand(
          sessionBuilder,
          'Where is my ride?',
          'u_rohit',
          gid,
        );
        expect(eta.intent, 'eta');
        expect(eta.outcome, contains('picks you up'));

        final cancel = await endpoints.voice.typedCommand(
          sessionBuilder,
          'My driver cancelled',
          'u_rohit',
          gid,
        );
        expect(cancel.ok, isTrue);
        expect(cancel.intent, 'driverCancel');
        expect(cancel.backup?.driverCancelled, isTrue);
        expect(cancel.rideGroupId, isNot(gid));
      },
    );

    test(
      'judge view is scoped to the demo ride and drives the backup flow',
      () async {
        final search = await endpoints.matching.findMatches(
          sessionBuilder,
          'u_rohit',
        );
        final ride = await endpoints.ride.confirmRide(
          sessionBuilder,
          'u_rohit',
          search.feasible.first.offerKey,
        );
        final gid = ride.group.id!;

        final now = await endpoints.judge.current(sessionBuilder, gid);
        expect(now.group.id, gid);
        expect(now.members.map((m) => m.riderUserKey), contains('u_rohit'));

        final outcome = await endpoints.judge.driverCancels(
          sessionBuilder,
          gid,
        );
        expect(outcome.driverCancelled, isTrue);
        expect(outcome.newRide, isNotNull);
        expect(outcome.newRide!.group.id, isNot(gid));

        // A second judge tapping again just follows the rider to the new ride.
        final again = await endpoints.judge.driverCancels(sessionBuilder, gid);
        expect(again.newRide?.group.id, outcome.newRide!.group.id);
        final followed = await endpoints.judge.current(sessionBuilder, gid);
        expect(followed.group.id, outcome.newRide!.group.id);

        await expectLater(
          endpoints.judge.current(sessionBuilder, 999999),
          throwsA(anything),
        );
      },
    );
  });
}
