// A command-line report, so printing is the point.
// ignore_for_file: avoid_print

// Monte Carlo simulation of Wayv's backup matching on one commute corridor.
//
// Usage:
//   dart run bin/backup_sim.dart [mornings] [driverCancelP] [riderCancelP] [seed] [drivers]
//
// Each simulated morning: up to [drivers] cars with 3 seats each and 40 riders
// heading to one campus along a 20 km corridor. Cars are formed with the real
// MatchingEngine. Each rider then drops out with probability riderCancelP, and
// the freed seat is refilled from the car's standby list. Each driver then
// cancels with probability driverCancelP, and the engine re-homes that car's
// riders onto the free seats of the other cars. Routes are straight lines and
// commuters are synthetic.
import 'dart:math';

import 'package:wayv_matching/wayv_matching.dart';

const campus = GeoPoint(12.90, 77.70);
final day = DateTime(2026, 12, 21);

DateTime at(double minutesAfter7) => DateTime(day.year, day.month, day.day, 7)
    .add(Duration(seconds: (minutesAfter7 * 60).round()));

Future<void> main(List<String> args) async {
  final mornings = args.isNotEmpty ? int.parse(args[0]) : 200;
  final pDriver = args.length > 1 ? double.parse(args[1]) : 0.10;
  final pRider = args.length > 2 ? double.parse(args[2]) : 0.08;
  final rnd = Random(args.length > 3 ? int.parse(args[3]) : 42);
  final nDrivers = args.length > 4 ? int.parse(args[4]) : 12;
  final engine = MatchingEngine(routes: const StraightLineRouteProvider());

  var matched = 0;
  var hitByDriverCancel = 0;
  var rescued = 0;
  var seatsFreedByRiders = 0;
  var seatsRefilled = 0;
  var morningsWithDriverCancel = 0;

  for (var m = 0; m < mornings; m++) {
    final drivers = List.generate(nDrivers, (i) {
      final lng = 77.50 + rnd.nextDouble() * 0.055;
      final lat = 12.90 + (rnd.nextDouble() - 0.5) * 0.004;
      return DriverOffer(
        id: 'd$i',
        userId: 'ud$i',
        name: 'D$i',
        origin: GeoPoint(lat, lng),
        destination: campus,
        departure: at(40 + rnd.nextDouble() * 40),
        seats: 3,
        reliability: 0.6 + rnd.nextDouble() * 0.4,
      );
    });
    final riders = List.generate(40, (i) {
      final lng = 77.50 + rnd.nextDouble() * 0.14;
      final lat = 12.90 + (rnd.nextDouble() - 0.5) * 0.005;
      final start = 45 + rnd.nextDouble() * 50;
      return RiderRequest(
        id: 'r$i',
        userId: 'ur$i',
        name: 'R$i',
        pickup: GeoPoint(lat, lng),
        drop: campus,
        pickupWindow: TimeWindow(at(start), at(start + 20)),
      );
    });

    drivers.sort((a, b) => a.departure.compareTo(b.departure));
    final unassigned = [...riders];
    final groups = <RideGroup>[];
    for (final d in drivers) {
      final g = await engine.formGroup(d, unassigned);
      groups.add(g);
      final ids = g.members.map((x) => x.rider.id).toSet();
      unassigned.removeWhere((r) => ids.contains(r.id));
    }
    matched += groups.fold(0, (s, g) => s + g.members.length);
    final plans = {for (final g in groups) g.plan.offer.id: g.plan};

    // Rider drop-outs, refilled from each car's standby list.
    for (var gi = 0; gi < groups.length; gi++) {
      final drops =
          groups[gi].members.where((_) => rnd.nextDouble() < pRider).toList();
      for (final d in drops) {
        seatsFreedByRiders++;
        final free = unassigned.map((r) => r.id).toSet();
        final g = groups[gi];
        final pool = [
          for (final s in g.standby)
            if (free.contains(s.rider.id)) s,
        ];
        final before = g.members.length;
        final ng = await engine.handleRiderCancellation(
            RideGroup(g.plan, g.members, pool), d.rider.id);
        if (ng.members.length >= before) {
          seatsRefilled++;
          final ids = ng.members.map((x) => x.rider.id).toSet();
          unassigned.removeWhere((r) => ids.contains(r.id));
        }
        groups[gi] = ng;
        plans[ng.plan.offer.id] = ng.plan;
      }
    }

    // Driver cancellations, re-homed onto the other cars.
    var anyCancel = false;
    for (final g in [...groups]) {
      if (rnd.nextDouble() >= pDriver || g.members.isEmpty) continue;
      anyCancel = true;
      hitByDriverCancel += g.members.length;
      final others = [
        for (final o in groups)
          if (o != g) o.plan.offer,
      ];
      final res =
          await engine.handleDriverCancellation(g, others, currentPlans: plans);
      rescued += res.reassigned.length;
      plans
        ..addAll(res.plans)
        ..remove(g.plan.offer.id);
      groups.remove(g);
    }
    if (anyCancel) morningsWithDriverCancel++;
  }

  String pct(int a, int b) =>
      b == 0 ? 'n/a' : '${(100 * a / b).toStringAsFixed(1)}%';
  print('mornings=$mornings drivers=${nDrivers}x3 riders=40 '
      'pDriverCancel=$pDriver pRiderCancel=$pRider');
  print('riders matched per morning: '
      '${(matched / mornings).toStringAsFixed(1)} / 40');
  print('mornings with >=1 driver cancel: $morningsWithDriverCancel');
  print('riders hit by a driver cancel: $hitByDriverCancel');
  print('re-homed by Wayv: $rescued (${pct(rescued, hitByDriverCancel)}), '
      'stranded ${pct(hitByDriverCancel - rescued, hitByDriverCancel)}');
  print('seats freed by rider drop-outs: $seatsFreedByRiders, refilled from '
      'standby: $seatsRefilled (${pct(seatsRefilled, seatsFreedByRiders)})');
}
