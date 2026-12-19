import 'package:test/test.dart';
import 'package:wayv_matching/wayv_matching.dart';

void main() {
  group('fare split', () {
    late RideGroup group;
    const costs = TripCosts(fuelPricePerLitre: 102.9, tolls: 40, parking: 30);

    setUp(() async {
      final engine = MatchingEngine(routes: const StraightLineRouteProvider());
      final d = DriverOffer(
        id: 'd',
        userId: 'ud',
        name: 'Asha',
        origin: const GeoPoint(12.90, 77.50),
        destination: const GeoPoint(12.90, 77.70),
        departure: DateTime(2026, 12, 21, 8),
        seats: 3,
        kmPerLitre: 15,
      );
      RiderRequest r(String id, GeoPoint p, GeoPoint q, int h, int m) =>
          RiderRequest(
            id: id,
            userId: 'u$id',
            name: id,
            pickup: p,
            drop: q,
            pickupWindow: TimeWindow(DateTime(2026, 12, 21, h, m),
                DateTime(2026, 12, 21, h, m + 30)),
          );
      group = await engine.formGroup(d, [
        r('full', const GeoPoint(12.90, 77.50), const GeoPoint(12.90, 77.70), 7,
            50),
        r('half', const GeoPoint(12.90, 77.60), const GeoPoint(12.90, 77.70), 8,
            25),
        r('detour', const GeoPoint(12.90, 77.60), const GeoPoint(12.915, 77.65),
            8, 25),
      ]);
    });

    test('shares add up to the trip cost exactly', () {
      final f = const FareCalculator().split(group, costs);
      final sum = f.shares.fold(0, (a, s) => a + s.totalRupees);
      expect(sum, f.totalRupees);
      expect(f.tollRupees, 40);
      expect(f.parkingRupees, 30);
    });

    test('driver pays their own share, so riders pay less than the cost', () {
      final f = const FareCalculator().split(group, costs);
      expect(f.driverShare.totalRupees, greaterThan(0));
      expect(f.collectedFromRiders, lessThan(f.totalRupees));
    });

    test('longer ride costs more; detour is charged to whoever caused it', () {
      final f = const FareCalculator().split(group, costs);
      final byName = {for (final s in f.shares) s.name: s};
      expect(byName['full']!.sharedRupees,
          greaterThan(byName['half']!.sharedRupees));
      expect(byName['half']!.detourRupees, 0);
      expect(byName['detour']!.detourRupees, greaterThan(0));
    });
  });

  group('reliability', () {
    const scorer = ReliabilityScorer();
    final t = DateTime(2026, 12, 1);

    test('new users start from a neutral 80%', () {
      expect(scorer.score(const []).percent, 80);
    });

    test('one no-show does not sink a new user', () {
      final r =
          scorer.score([ReliabilityEvent(ReliabilityEventType.noShow, t)]);
      expect(r.percent, 67);
      expect(r.history.single.explanation, contains('-13.3 pts'));
    });

    test('first emergency of the month is excused, the second is not', () {
      final r = scorer.score([
        ReliabilityEvent(ReliabilityEventType.emergency, t),
        ReliabilityEvent(
            ReliabilityEventType.emergency, t.add(const Duration(days: 3))),
      ]);
      expect(r.history.first.change, 0);
      expect(r.history.last.applied, ReliabilityEventType.cancelledLate);
      expect(r.percent, lessThan(80));
    });

    test('on-time rides raise the score', () {
      final r = scorer.score([
        for (var i = 0; i < 10; i++)
          ReliabilityEvent(
              ReliabilityEventType.onTime, t.add(Duration(days: i))),
      ]);
      expect(r.percent, 93);
      expect(r.ridesCounted, 10);
    });
  });
}
