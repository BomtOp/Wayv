import 'engine.dart';

/// Inputs for one trip's running cost. Wayv splits cost only: the total
/// collected never exceeds what the trip costs, and the driver pays their
/// own share (non-commercial cost-sharing, not hire or reward).
class TripCosts {
  /// Rupees per litre.
  final double fuelPricePerLitre;
  final double tolls;
  final double parking;

  const TripCosts({
    required this.fuelPricePerLitre,
    this.tolls = 0,
    this.parking = 0,
  });
}

class FareShare {
  final String personId;
  final String name;
  final bool isDriver;

  /// Kilometres this person is in the car.
  final double inCarKm;

  /// Share of the common cost (fuel on the shared distance, tolls, parking).
  final int sharedRupees;

  /// Cost of the extra kilometres the driver drove for this rider.
  final int detourRupees;

  const FareShare({
    required this.personId,
    required this.name,
    required this.isDriver,
    required this.inCarKm,
    required this.sharedRupees,
    required this.detourRupees,
  });

  int get totalRupees => sharedRupees + detourRupees;
}

class FareBreakdown {
  final double totalKm;
  final double litres;
  final int fuelRupees;
  final int tollRupees;
  final int parkingRupees;
  final List<FareShare> shares;

  const FareBreakdown({
    required this.totalKm,
    required this.litres,
    required this.fuelRupees,
    required this.tollRupees,
    required this.parkingRupees,
    required this.shares,
  });

  int get totalRupees => fuelRupees + tollRupees + parkingRupees;

  FareShare get driverShare => shares.firstWhere((s) => s.isDriver);

  /// What riders pay the driver in total. Always less than the trip cost
  /// because the driver keeps their own share.
  int get collectedFromRiders =>
      shares.where((s) => !s.isDriver).fold(0, (a, s) => a + s.totalRupees);
}

/// Splits a trip's cost.
///
/// 1. Trip cost = fuel for the whole driven distance + tolls + parking.
/// 2. Each rider pays the fuel for the detour they caused.
/// 3. Everything else is split by kilometres in the car; the driver counts
///    for the whole trip.
/// Amounts are whole rupees. Rounding leftovers go to the driver so a rider
/// never pays more than their exact share.
class FareCalculator {
  const FareCalculator();

  FareBreakdown split(RideGroup group, TripCosts costs) {
    final plan = group.plan;
    final offer = plan.offer;
    final totalKm = plan.distanceMeters / 1000;
    final litres = totalKm / offer.kmPerLitre;
    final perKm = costs.fuelPricePerLitre / offer.kmPerLitre;
    final fuel = litres * costs.fuelPricePerLitre;
    final total = fuel + costs.tolls + costs.parking;

    final members = group.members;
    final detours = {
      for (final m in members)
        m.rider.id:
            (m.addedDistanceMeters / 1000).clamp(0.0, double.infinity) * perKm,
    };
    final detourSum = detours.values.fold(0.0, (a, b) => a + b);
    final common = total - detourSum;

    final inCar = {
      for (final m in members) m.rider.id: plan.inCarMeters(m.rider.id) / 1000
    };
    final weightSum = totalKm + inCar.values.fold(0.0, (a, b) => a + b);

    final shares = <FareShare>[];
    var riderTotal = 0;
    for (final m in members) {
      final id = m.rider.id;
      final shared = (common * inCar[id]! / weightSum).floor();
      final detour = detours[id]!.floor();
      riderTotal += shared + detour;
      shares.add(FareShare(
        personId: m.rider.userId,
        name: m.rider.name,
        isDriver: false,
        inCarKm: inCar[id]!,
        sharedRupees: shared,
        detourRupees: detour,
      ));
    }
    final totalRounded = total.round();
    shares.insert(
      0,
      FareShare(
        personId: offer.userId,
        name: offer.name,
        isDriver: true,
        inCarKm: totalKm,
        sharedRupees: totalRounded - riderTotal,
        detourRupees: 0,
      ),
    );

    return FareBreakdown(
      totalKm: totalKm,
      litres: litres,
      fuelRupees: totalRounded - costs.tolls.round() - costs.parking.round(),
      tollRupees: costs.tolls.round(),
      parkingRupees: costs.parking.round(),
      shares: shares,
    );
  }
}
