import 'package:test/test.dart';
import 'package:wayv_matching/wayv_matching.dart';

// A straight east-west corridor, about 21.7 km as the crow flies.
const origin = GeoPoint(12.90, 77.50);
const destination = GeoPoint(12.90, 77.70);
final day = DateTime(2026, 12, 21); // a Monday
DateTime at(int h, int m) => DateTime(day.year, day.month, day.day, h, m);

DriverOffer driver({
  String id = 'd1',
  int seats = 3,
  Set<int> days = const {},
  bool womenOnly = false,
  Gender gender = Gender.male,
  GeoPoint from = origin,
  GeoPoint to = destination,
  DateTime? departure,
  double reliability = 0.95,
}) =>
    DriverOffer(
      id: id,
      userId: 'u_$id',
      name: 'Driver $id',
      origin: from,
      destination: to,
      departure: departure ?? at(8, 0),
      seats: seats,
      recurringDays: days,
      womenOnly: womenOnly,
      gender: gender,
      reliability: reliability,
    );

RiderRequest rider(
  String id,
  GeoPoint pickup,
  GeoPoint drop,
  DateTime from,
  DateTime to, {
  Set<int> days = const {},
  Gender gender = Gender.female,
  bool womenOnly = false,
  double reliability = 0.8,
}) =>
    RiderRequest(
      id: id,
      userId: 'u_$id',
      name: 'Rider $id',
      pickup: pickup,
      drop: drop,
      pickupWindow: TimeWindow(from, to),
      recurringDays: days,
      gender: gender,
      womenOnly: womenOnly,
      reliability: reliability,
    );

void main() {
  late MatchingEngine engine;
  setUp(
      () => engine = MatchingEngine(routes: const StraightLineRouteProvider()));

  test('1. same pickup and destination gives high compatibility', () async {
    final m = await engine.evaluate(
        driver(), rider('r1', origin, destination, at(7, 55), at(8, 10)));
    expect(m.feasible, isTrue);
    expect(m.routeOverlap, closeTo(1.0, 0.01));
    expect(m.addedDetour.inSeconds, 0);
    expect(m.score, greaterThan(0.85));
  });

  test('2. different pickup, same destination checks route overlap', () async {
    // About 220 m north of the road, a quarter of the way along.
    final m = await engine.evaluate(
        driver(),
        rider('r2', const GeoPoint(12.902, 77.55), destination, at(8, 10),
            at(8, 30)));
    expect(m.feasible, isTrue);
    expect(m.walkMeters, greaterThan(150));
    expect(m.walkMeters, lessThan(400));
    expect(m.addedDetour.inSeconds, 0, reason: 'rider walks to the route');
    expect(m.pickupEta!.isAfter(at(8, 10)), isTrue);
    expect(m.routeOverlap, greaterThan(0.95));
  });

  group('3. same route, different departure times', () {
    test('outside the window is rejected', () async {
      final m = await engine.evaluate(
          driver(), rider('r3', origin, destination, at(9, 0), at(9, 15)));
      expect(m.rejections, [RejectionReason.outsideTimeWindow]);
    });
    test('a flexible window that covers the ETA is accepted', () async {
      final m = await engine.evaluate(
          driver(), rider('r3b', origin, destination, at(7, 30), at(8, 30)));
      expect(m.feasible, isTrue);
    });
    test('time is checked at the pickup ETA, not the driver departure',
        () async {
      // Rider halfway along; driver gets there ~35 min after leaving at 08:00.
      final m = await engine.evaluate(
          driver(),
          rider('r3c', const GeoPoint(12.90, 77.60), destination, at(8, 30),
              at(8, 45)));
      expect(m.feasible, isTrue);
      expect(m.pickupEta!.isAfter(at(8, 30)), isTrue);
    });
  });

  test('4. partial overlap computes the shared segment and a small detour',
      () async {
    final m = await engine.evaluate(
        driver(),
        rider('r4', const GeoPoint(12.90, 77.60), const GeoPoint(12.915, 77.65),
            at(8, 25), at(8, 50)));
    expect(m.feasible, isTrue, reason: m.explanation.join('; '));
    expect(m.addedDetour.inSeconds, greaterThan(0));
    expect(m.addedDetour, lessThan(const Duration(minutes: 10)));
    expect(m.routeOverlap, greaterThan(0.5));
    expect(m.routeOverlap, lessThan(1.0));
  });

  group('5. daily recurring commute', () {
    test('shared weekdays create a recurring match', () async {
      final m = await engine.evaluate(
          driver(days: {1, 2, 3, 4, 5}),
          rider('r5', origin, destination, at(7, 55), at(8, 10),
              days: {1, 3, 5}));
      expect(m.isRecurring, isTrue);
      expect(m.commonDays, {1, 3, 5});
    });
    test('no common days is rejected', () async {
      final m = await engine.evaluate(
          driver(days: {1, 2, 3, 4, 5}),
          rider('r5b', origin, destination, at(7, 55), at(8, 10),
              days: {6, 7}));
      expect(m.rejections, [RejectionReason.scheduleMismatch]);
    });
  });

  test('6. insufficient seats rejects group formation beyond capacity',
      () async {
    final riders = [
      rider('a', origin, destination, at(7, 55), at(8, 10)),
      rider('b', origin, destination, at(7, 55), at(8, 10)),
      rider('c', origin, destination, at(7, 55), at(8, 10)),
    ];
    final group = await engine.formGroup(driver(seats: 2), riders);
    expect(group.members, hasLength(2));
    expect(group.plan.seatsLeft, 0);
    expect(group.standby, hasLength(1));
    final extra =
        await engine.evaluate(group.plan.offer, riders[2], plan: group.plan);
    expect(extra.rejections, contains(RejectionReason.noSeats));
  });

  group('7. partner cancels', () {
    test('rider cancels: the standby rider fills the seat', () async {
      final a = rider('a', origin, destination, at(7, 55), at(8, 10),
          reliability: 0.9);
      final b = rider(
          'b', const GeoPoint(12.902, 77.55), destination, at(8, 5), at(8, 30));
      final group = await engine.formGroup(driver(seats: 1), [a, b]);
      final chosen = group.members.single.rider.id;
      final waiting = group.standby.single.rider.id;
      expect({chosen, waiting}, {'a', 'b'});

      final after = await engine.handleRiderCancellation(group, chosen);
      expect(after.members.map((m) => m.rider.id), [waiting]);
    });

    test('driver cancels: riders move to another driver', () async {
      final a = rider('a', origin, destination, at(7, 55), at(8, 10));
      final group = await engine.formGroup(driver(id: 'd1'), [a]);
      final backup = driver(id: 'd2', departure: at(8, 5), reliability: 0.9);
      final far = driver(id: 'd3', departure: at(10, 0));
      final res = await engine
          .handleDriverCancellation(group, [group.plan.offer, backup, far]);
      expect(res.stranded, isEmpty);
      expect(res.reassigned.single.offer.id, 'd2');
    });

    test('driver cancels with no alternative: rider is reported stranded',
        () async {
      final a = rider('a', origin, destination, at(7, 55), at(8, 10));
      final group = await engine.formGroup(driver(id: 'd1'), [a]);
      final res = await engine.handleDriverCancellation(
          group, [driver(id: 'd3', departure: at(10, 0))]);
      expect(res.stranded.single.id, 'a');
    });
  });

  test('8. large detour is rejected', () async {
    // 7.8 km north of the road: too far to walk, too far to detour.
    final m = await engine.evaluate(
        driver(),
        rider('r8', const GeoPoint(12.97, 77.60), destination, at(8, 0),
            at(9, 30)));
    expect(m.rejections, contains(RejectionReason.detourTooLong));
  });

  test('opposite direction is rejected before scoring', () async {
    final m = await engine.evaluate(
        driver(), rider('r9', destination, origin, at(7, 0), at(10, 0)));
    expect(m.rejections, [RejectionReason.wrongDirection]);
    expect(m.score, 0);
  });

  test('women-only is a hard filter both ways', () async {
    final man = rider('r10', origin, destination, at(7, 55), at(8, 10),
        gender: Gender.male);
    expect((await engine.evaluate(driver(womenOnly: true), man)).rejections,
        [RejectionReason.genderPreference]);
    final woman = rider('r11', origin, destination, at(7, 55), at(8, 10),
        womenOnly: true);
    expect(
        (await engine.evaluate(driver(gender: Gender.male), woman)).rejections,
        [RejectionReason.genderPreference]);
    expect(
        (await engine.evaluate(driver(gender: Gender.female), woman)).feasible,
        isTrue);
  });

  test('ranking puts feasible matches first, best score first', () async {
    final r = rider('r12', origin, destination, at(7, 55), at(8, 15));
    final ranked = await engine.rankDriversForRider(r, [
      driver(id: 'late', departure: at(9, 0)),
      driver(id: 'ok', departure: at(8, 10), reliability: 0.7),
      driver(id: 'best', departure: at(8, 5), reliability: 0.98),
    ]);
    expect(ranked.map((m) => m.offer.id), ['best', 'ok', 'late']);
    expect(ranked.last.feasible, isFalse);
  });

  test('explanation numbers come from the computed match', () async {
    final m = await engine.evaluate(
        driver(),
        rider('r13', const GeoPoint(12.902, 77.55), destination, at(8, 10),
            at(8, 30)));
    final text = m.explanation.join('\n');
    expect(text, contains('${(m.routeOverlap * 100).round()}%'));
    expect(text, contains('Walk ${m.walkMeters.round()} m'));
    expect(text, contains('95%'));
  });

  test('group of three keeps every pickup inside its window', () async {
    final riders = [
      rider('a', origin, destination, at(7, 55), at(8, 10)),
      rider(
          'b', const GeoPoint(12.902, 77.55), destination, at(8, 5), at(8, 35)),
      rider('c', const GeoPoint(12.90, 77.60), const GeoPoint(12.915, 77.65),
          at(8, 20), at(8, 55)),
    ];
    final group = await engine.formGroup(driver(seats: 3), riders);
    expect(group.members, hasLength(3));
    for (final m in group.members) {
      final eta = group.plan.etaFor(m.rider.id, StopKind.pickup)!;
      expect(m.rider.pickupWindow.contains(eta), isTrue, reason: m.rider.id);
    }
    expect(group.plan.addedDuration,
        lessThanOrEqualTo(const Duration(minutes: 10)));
  });

  test('same verified community ranks ahead of identical non-community driver',
      () async {
    final sameCampus = DriverOffer(
      id: 'd_comm',
      userId: 'u_comm',
      name: 'Campus Driver',
      origin: origin,
      destination: destination,
      departure: at(8, 0),
      seats: 2,
      reliability: 0.9,
      communityId: 'northfield',
    );
    final outside = DriverOffer(
      id: 'd_out',
      userId: 'u_out',
      name: 'Outside Driver',
      origin: origin,
      destination: destination,
      departure: at(8, 0),
      seats: 2,
      reliability: 0.9,
      communityId: 'other_park',
    );
    final r = RiderRequest(
      id: 'r_comm',
      userId: 'u_r',
      name: 'Rider',
      pickup: origin,
      drop: destination,
      pickupWindow: TimeWindow(at(7, 55), at(8, 10)),
      communityId: 'northfield',
    );
    final ranked = await engine.rankDriversForRider(r, [outside, sameCampus]);
    expect(ranked.first.offer.id, 'd_comm');
    expect(ranked.first.communityMatch, isTrue);
    expect(ranked.first.explanation, contains('Same verified community'));
    expect(ranked.first.score, greaterThan(ranked.last.score));
  });

  test('recommendPartners ranks frequent reliable co-commuters first', () {
    final recs = engine.recommendPartners([
      for (var i = 0; i < 4; i++)
        CommuteHistoryEntry(
          partnerUserId: 'u_asha',
          partnerName: 'Asha Menon',
          completedAt: DateTime(2026, 12, 10 + i),
          weekday: 1 + (i % 5),
          routeOverlap: 0.95,
          partnerReliability: 0.96,
          sameCommunity: true,
        ),
      CommuteHistoryEntry(
        partnerUserId: 'u_other',
        partnerName: 'Other Driver',
        completedAt: DateTime(2026, 12, 12),
        weekday: 2,
        routeOverlap: 0.70,
        partnerReliability: 0.75,
      ),
    ], preferredDays: {
      1,
      2,
      3,
      4,
      5
    });
    expect(recs.first.partnerUserId, 'u_asha');
    expect(recs.first.sharedRides, 4);
    expect(recs.first.reason, contains('same campus'));
  });

  test('OsrmRouteProvider parses GeoJSON road geometry and falls back offline',
      () async {
    final live = OsrmRouteProvider(
      fetch: (_) async =>
          '{"routes":[{"distance":6850.5,"duration":920.0,"geometry":{"coordinates":[[78.4398,17.4126],[78.4128,17.4286],[78.3792,17.4344]]}}]}',
      regionLabel: 'Hyderabad',
    );
    final leg = await live.route([
      const GeoPoint(17.4126, 78.4398),
      const GeoPoint(17.4344, 78.3792),
    ]);
    expect(leg.distanceMeters, closeTo(6850.5, 0.1));
    expect(leg.geometry, hasLength(3));
    expect(live.sourceLabel, contains('OSRM · Hyderabad'));

    final offline = OsrmRouteProvider(
      fetch: (_) async => throw Exception('offline'),
      regionLabel: 'Hyderabad',
    );
    final est = await offline.route([
      const GeoPoint(17.4126, 78.4398),
      const GeoPoint(17.4344, 78.3792),
    ]);
    expect(est.distanceMeters, greaterThan(5000));
    expect(offline.sourceLabel, contains('Estimated'));
  });
}
