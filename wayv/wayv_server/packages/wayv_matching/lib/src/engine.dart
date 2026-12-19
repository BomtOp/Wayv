import 'dart:math' as math;

import 'geo.dart';
import 'models.dart';
import 'routing.dart';

/// Why a candidate was ruled out. Hard constraints are checked before any
/// score is computed, so an infeasible match never gets a percentage.
enum RejectionReason {
  noSeats('No seats left'),
  vehicleMismatch('Different vehicle type'),
  genderPreference('Gender preference not met'),
  scheduleMismatch('No common commute days'),
  wrongDirection('Going the other way'),
  detourTooLong('Detour longer than the driver allows'),
  outsideTimeWindow('Driver reaches pickup outside your time window');

  final String label;
  const RejectionReason(this.label);
}

/// Configurable weights for ranking feasible matches. They are a starting
/// point to tune on the seeded dataset, not validated constants.
class ScoringWeights {
  final double detour;
  final double time;
  final double walk;
  final double reliability;
  final double overlap;
  final double community;

  const ScoringWeights({
    this.detour = 0.30,
    this.time = 0.25,
    this.walk = 0.15,
    this.reliability = 0.20,
    this.overlap = 0.10,
    this.community = 0.10,
  });

  double get total => detour + time + walk + reliability + overlap;
}

enum StopKind { pickup, drop }

/// One stop the driver makes for a rider.
class Stop {
  final String riderId;
  final StopKind kind;
  final GeoPoint point;

  /// Metres the rider walks between their own location and this stop.
  final double walkMeters;

  const Stop(this.riderId, this.kind, this.point, this.walkMeters);
}

/// A driver's trip with the riders placed on it so far.
class RidePlan {
  final DriverOffer offer;
  final List<Stop> stops;
  final Map<String, RiderRequest> riders;

  /// Driving time and distance of the whole trip with these stops.
  final double durationSeconds;
  final double distanceMeters;

  /// Driving time and distance of the driver's own direct trip.
  final double baseDurationSeconds;
  final double baseDistanceMeters;

  /// Estimated arrival at each stop, same order as [stops].
  final List<DateTime> stopEtas;

  /// Distance driven from the origin to each stop, same order as [stops].
  final List<double> stopDistancesMeters;
  final List<GeoPoint> baseGeometry;

  /// Full road polyline across all legs (origin -> stops -> destination).
  final List<GeoPoint> routeGeometry;

  const RidePlan({
    required this.offer,
    required this.stops,
    required this.riders,
    required this.durationSeconds,
    required this.distanceMeters,
    required this.baseDurationSeconds,
    required this.baseDistanceMeters,
    required this.stopEtas,
    required this.stopDistancesMeters,
    required this.baseGeometry,
    this.routeGeometry = const [],
  });

  int get seatsLeft => offer.seats - riders.length;

  Duration get addedDuration =>
      Duration(seconds: (durationSeconds - baseDurationSeconds).round());

  double get addedDistanceMeters => distanceMeters - baseDistanceMeters;

  DateTime get arrival =>
      offer.departure.add(Duration(seconds: durationSeconds.round()));

  /// Distance [riderId] spends in the car, in metres.
  double inCarMeters(String riderId) {
    double? from;
    for (var i = 0; i < stops.length; i++) {
      if (stops[i].riderId != riderId) continue;
      if (stops[i].kind == StopKind.pickup) from = stopDistancesMeters[i];
      if (stops[i].kind == StopKind.drop && from != null) {
        return stopDistancesMeters[i] - from;
      }
    }
    return 0;
  }

  DateTime? etaFor(String riderId, StopKind kind) {
    for (var i = 0; i < stops.length; i++) {
      if (stops[i].riderId == riderId && stops[i].kind == kind) {
        return stopEtas[i];
      }
    }
    return null;
  }

  List<GeoPoint> get waypoints => routeGeometry.length >= 2
      ? routeGeometry
      : [offer.origin, ...stops.map((s) => s.point), offer.destination];
}

/// The outcome of trying to put one rider on one driver's trip.
class MatchResult {
  final DriverOffer offer;
  final RiderRequest rider;

  /// Empty when the match is feasible.
  final List<RejectionReason> rejections;

  /// The trip with the rider inserted; null when infeasible.
  final RidePlan? plan;

  /// Extra driving time this rider adds to the trip.
  final Duration addedDetour;
  final double addedDistanceMeters;
  final double walkMeters;
  final DateTime? pickupEta;

  /// Share of the rider's own trip that lies on the driver's route, 0 to 1.
  final double routeOverlap;

  /// Component scores, each 0 to 1.
  final double detourScore;
  final double timeScore;
  final double walkScore;
  final double reliabilityScore;

  /// Weighted total, 0 to 1. Zero when infeasible.
  final double score;

  /// Days both commute on, for recurring matches.
  final Set<int> commonDays;

  /// True when both driver and rider belong to the same verified community.
  final bool communityMatch;

  const MatchResult({
    required this.offer,
    required this.rider,
    required this.rejections,
    this.plan,
    this.addedDetour = Duration.zero,
    this.addedDistanceMeters = 0,
    this.walkMeters = 0,
    this.pickupEta,
    this.routeOverlap = 0,
    this.detourScore = 0,
    this.timeScore = 0,
    this.walkScore = 0,
    this.reliabilityScore = 0,
    this.score = 0,
    this.commonDays = const {},
    this.communityMatch = false,
  });

  bool get feasible => rejections.isEmpty;

  bool get isRecurring => commonDays.isNotEmpty;

  /// Human-readable reasons, each traced to a number the user can check.
  List<String> get explanation {
    if (!feasible) return rejections.map((r) => r.label).toList();
    final mins = addedDetour.inSeconds / 60;
    final km = addedDistanceMeters / 1000;
    final eta = pickupEta!;
    final early = eta.difference(rider.pickupWindow.earliest).inMinutes;
    return [
      '${(routeOverlap * 100).round()}% of your trip is on the driver\'s route',
      if (mins < 0.05 && km < 0.05)
        'No detour for the driver: you are already on their route'
      else
        '+${mins.toStringAsFixed(1)} min detour for the driver (${km.toStringAsFixed(1)} km)',
      'Pickup ${_hhmm(eta)}, $early min into your window',
      if (walkMeters > 0)
        'Walk ${walkMeters.round()} m to the meeting point'
      else
        'Door-to-door pickup',
      'Driver reliability ${(offer.reliability * 100).round()}%',
      if (communityMatch) 'Same verified community',
      if (isRecurring) 'Recurring on ${commonDays.length} day(s) a week',
    ];
  }

  static String _hhmm(DateTime t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
}

/// A driver's trip and the riders chosen for it.
class RideGroup {
  final RidePlan plan;

  /// The match for each rider at the moment they were added.
  final List<MatchResult> members;

  /// Feasible riders not chosen, best first. Precomputed so a cancellation
  /// can be covered immediately.
  final List<MatchResult> standby;

  const RideGroup(this.plan, this.members, this.standby);
}

/// Matching engine: hard constraints first, then a weighted score among
/// feasible candidates, and a driver-anchored greedy insertion heuristic for
/// group formation. Deterministic for a given [RouteProvider].
class MatchingEngine {
  final RouteProvider routes;
  final ScoringWeights weights;

  final Map<String, RouteLeg> _legCache = {};

  MatchingEngine({required this.routes, this.weights = const ScoringWeights()});

  Future<RouteLeg> _leg(GeoPoint a, GeoPoint b) async {
    final key = '${a.lat},${a.lng}>${b.lat},${b.lng}';
    return _legCache[key] ??= await routes.route([a, b]);
  }

  /// The driver's trip with no riders.
  Future<RidePlan> emptyPlan(DriverOffer offer) async {
    final base = await _leg(offer.origin, offer.destination);
    return RidePlan(
      offer: offer,
      stops: const [],
      riders: const {},
      durationSeconds: base.durationSeconds,
      distanceMeters: base.distanceMeters,
      baseDurationSeconds: base.durationSeconds,
      baseDistanceMeters: base.distanceMeters,
      stopEtas: const [],
      stopDistancesMeters: const [],
      baseGeometry: base.geometry,
      routeGeometry: base.geometry,
    );
  }

  Future<RidePlan> _buildPlan(
    RidePlan from,
    List<Stop> stops,
    Map<String, RiderRequest> riders,
  ) async {
    final points = [
      from.offer.origin,
      ...stops.map((s) => s.point),
      from.offer.destination
    ];
    var t = 0.0;
    var d = 0.0;
    final etas = <DateTime>[];
    final dists = <double>[];
    final geom = <GeoPoint>[];
    for (var i = 1; i < points.length; i++) {
      final leg = await _leg(points[i - 1], points[i]);
      t += leg.durationSeconds;
      d += leg.distanceMeters;
      if (geom.isEmpty) {
        geom.addAll(leg.geometry);
      } else {
        geom.addAll(leg.geometry.skip(1));
      }
      if (i < points.length - 1) {
        etas.add(from.offer.departure.add(Duration(seconds: t.round())));
        dists.add(d);
      }
    }
    return RidePlan(
      offer: from.offer,
      stops: List.unmodifiable(stops),
      riders: Map.unmodifiable(riders),
      durationSeconds: t,
      distanceMeters: d,
      baseDurationSeconds: from.baseDurationSeconds,
      baseDistanceMeters: from.baseDistanceMeters,
      stopEtas: List.unmodifiable(etas),
      stopDistancesMeters: List.unmodifiable(dists),
      baseGeometry: from.baseGeometry,
      routeGeometry: List.unmodifiable(geom),
    );
  }

  /// Every rider already on [plan] must still be picked up inside their window.
  bool _windowsHold(RidePlan plan) {
    for (var i = 0; i < plan.stops.length; i++) {
      final s = plan.stops[i];
      if (s.kind != StopKind.pickup) continue;
      if (!plan.riders[s.riderId]!.pickupWindow.contains(plan.stopEtas[i])) {
        return false;
      }
    }
    return true;
  }

  List<RejectionReason> _staticChecks(RidePlan plan, RiderRequest rider) {
    final o = plan.offer;
    return [
      if (plan.seatsLeft <= 0) RejectionReason.noSeats,
      if (o.vehicle != rider.vehicle) RejectionReason.vehicleMismatch,
      if ((o.womenOnly && rider.gender != Gender.female) ||
          (rider.womenOnly && o.gender != Gender.female))
        RejectionReason.genderPreference,
      if (o.recurringDays.isNotEmpty &&
          rider.recurringDays.isNotEmpty &&
          o.recurringDays.intersection(rider.recurringDays).isEmpty)
        RejectionReason.scheduleMismatch,
    ];
  }

  /// Tries to add [rider] to [plan] (an empty plan when null) at the cheapest
  /// feasible position.
  Future<MatchResult> evaluate(
    DriverOffer offer,
    RiderRequest rider, {
    RidePlan? plan,
  }) async {
    final current = plan ?? await emptyPlan(offer);
    final rejections = _staticChecks(current, rider);
    if (rejections.isNotEmpty) {
      return MatchResult(offer: offer, rider: rider, rejections: rejections);
    }

    final route = current.baseGeometry;
    final pu = projectOntoPolyline(rider.pickup, route);
    final dr = projectOntoPolyline(rider.drop, route);
    if (pu.fraction >= dr.fraction) {
      return MatchResult(
        offer: offer,
        rider: rider,
        rejections: const [RejectionReason.wrongDirection],
      );
    }

    // Meet on the driver's route when the rider can walk there; otherwise
    // the driver goes to the rider's door.
    final pickupStop = pu.offsetMeters <= rider.maxWalkMeters
        ? Stop(rider.id, StopKind.pickup, pu.point, pu.offsetMeters)
        : Stop(rider.id, StopKind.pickup, rider.pickup, 0);
    final dropStop = dr.offsetMeters <= rider.maxWalkMeters
        ? Stop(rider.id, StopKind.drop, dr.point, dr.offsetMeters)
        : Stop(rider.id, StopKind.drop, rider.drop, 0);

    final riders = {...current.riders, rider.id: rider};
    RidePlan? best;
    var detourExceeded = false;
    var windowMissed = false;
    final n = current.stops.length;
    for (var i = 0; i <= n; i++) {
      for (var j = i; j <= n; j++) {
        final stops = [...current.stops];
        stops.insert(j, dropStop);
        stops.insert(i, pickupStop);
        final candidate = await _buildPlan(current, stops, riders);
        if (candidate.addedDuration > offer.maxDetour) {
          detourExceeded = true;
          continue;
        }
        if (!_windowsHold(candidate)) {
          windowMissed = true;
          continue;
        }
        if (best == null || candidate.durationSeconds < best.durationSeconds) {
          best = candidate;
        }
      }
    }

    if (best == null) {
      return MatchResult(
        offer: offer,
        rider: rider,
        rejections: [
          if (detourExceeded) RejectionReason.detourTooLong,
          if (windowMissed) RejectionReason.outsideTimeWindow,
        ],
      );
    }

    final added = Duration(
        seconds: (best.durationSeconds - current.durationSeconds).round());
    final addedDist = best.distanceMeters - current.distanceMeters;
    final eta = best.etaFor(rider.id, StopKind.pickup)!;
    final walk = pickupStop.walkMeters + dropStop.walkMeters;

    final riderTrip = await _leg(rider.pickup, rider.drop);
    final shared = (dr.alongMeters - pu.alongMeters) *
        (current.baseDistanceMeters / math.max(1, polylineLengthMeters(route)));
    final overlap =
        (shared / math.max(1, riderTrip.distanceMeters)).clamp(0.0, 1.0);

    final maxDetourS = math.max(1, offer.maxDetour.inSeconds);
    final detourScore = (1 - added.inSeconds / maxDetourS).clamp(0.0, 1.0);
    final halfWindow = rider.pickupWindow.length.inSeconds / 2;
    final timeScore = halfWindow == 0
        ? 1.0
        : (1 -
                eta.difference(rider.pickupWindow.midpoint).inSeconds.abs() /
                    halfWindow)
            .clamp(0.0, 1.0);
    final walkScore = rider.maxWalkMeters == 0
        ? 1.0
        : (1 - walk / (2 * rider.maxWalkMeters)).clamp(0.0, 1.0);
    final reliabilityScore = offer.reliability.clamp(0.0, 1.0);

    final communityMatch = offer.communityId != null &&
        rider.communityId != null &&
        offer.communityId == rider.communityId;
    final useCommunityWeight =
        rider.communityId != null && weights.community > 0;
    final communityScore = communityMatch ? 1.0 : 0.0;

    final w = weights;
    final denom = w.total + (useCommunityWeight ? w.community : 0.0);
    final score = (w.detour * detourScore +
            w.time * timeScore +
            w.walk * walkScore +
            w.reliability * reliabilityScore +
            w.overlap * overlap +
            (useCommunityWeight ? w.community * communityScore : 0.0)) /
        denom;

    return MatchResult(
      offer: offer,
      rider: rider,
      rejections: const [],
      plan: best,
      addedDetour: added,
      addedDistanceMeters: addedDist,
      walkMeters: walk,
      pickupEta: eta,
      routeOverlap: overlap,
      detourScore: detourScore,
      timeScore: timeScore,
      walkScore: walkScore,
      reliabilityScore: reliabilityScore,
      score: score,
      commonDays: offer.recurringDays.intersection(rider.recurringDays),
      communityMatch: communityMatch,
    );
  }

  /// Ranks drivers for one rider. Feasible matches first, best score first;
  /// infeasible ones follow with their reasons so the UI can explain them.
  Future<List<MatchResult>> rankDriversForRider(
    RiderRequest rider,
    List<DriverOffer> offers, {
    Map<String, RidePlan> currentPlans = const {},
  }) async {
    final results = <MatchResult>[];
    for (final o in offers) {
      results.add(await evaluate(o, rider, plan: currentPlans[o.id]));
    }
    results.sort((a, b) {
      if (a.feasible != b.feasible) return a.feasible ? -1 : 1;
      return b.score.compareTo(a.score);
    });
    return results;
  }

  /// Fills a driver's seats from [candidates] by greedy insertion: each round
  /// adds the feasible rider with the best score, until seats run out or no
  /// one fits. Riders who fit but were not chosen become the standby list.
  Future<RideGroup> formGroup(
    DriverOffer offer,
    List<RiderRequest> candidates, {
    RidePlan? startFrom,
    List<MatchResult> keepMembers = const [],
  }) async {
    var plan = startFrom ?? await emptyPlan(offer);
    final members = [...keepMembers];
    final remaining =
        candidates.where((r) => !plan.riders.containsKey(r.id)).toList();

    while (plan.seatsLeft > 0 && remaining.isNotEmpty) {
      MatchResult? pick;
      for (final r in remaining) {
        final m = await evaluate(offer, r, plan: plan);
        if (!m.feasible) continue;
        if (pick == null ||
            m.score > pick.score ||
            (m.score == pick.score && m.addedDetour < pick.addedDetour)) {
          pick = m;
        }
      }
      if (pick == null) break;
      plan = pick.plan!;
      members.add(pick);
      remaining.removeWhere((r) => r.id == pick!.rider.id);
    }

    final standby = <MatchResult>[];
    final probe = plan.seatsLeft > 0 ? plan : await _withExtraSeat(plan);
    for (final r in remaining) {
      final m = await evaluate(offer, r, plan: probe);
      if (m.feasible) standby.add(m);
    }
    standby.sort((a, b) => b.score.compareTo(a.score));
    return RideGroup(plan, members, standby);
  }

  /// Standby riders for a full car are checked as if one seat were free,
  /// because they only ride once someone drops out.
  Future<RidePlan> _withExtraSeat(RidePlan plan) async {
    final o = plan.offer;
    final bigger = DriverOffer(
      id: o.id,
      userId: o.userId,
      name: o.name,
      origin: o.origin,
      destination: o.destination,
      departure: o.departure,
      seats: o.seats + 1,
      vehicle: o.vehicle,
      maxDetour: o.maxDetour,
      reliability: o.reliability,
      gender: o.gender,
      womenOnly: o.womenOnly,
      recurringDays: o.recurringDays,
      kmPerLitre: o.kmPerLitre,
      communityId: o.communityId,
    );
    return RidePlan(
      offer: bigger,
      stops: plan.stops,
      riders: plan.riders,
      durationSeconds: plan.durationSeconds,
      distanceMeters: plan.distanceMeters,
      baseDurationSeconds: plan.baseDurationSeconds,
      baseDistanceMeters: plan.baseDistanceMeters,
      stopEtas: plan.stopEtas,
      stopDistancesMeters: plan.stopDistancesMeters,
      baseGeometry: plan.baseGeometry,
      routeGeometry: plan.routeGeometry,
    );
  }

  /// A rider dropped out: rebuild the trip without them, then refill the
  /// free seat from the standby list (and any other [candidates]).
  Future<RideGroup> handleRiderCancellation(
    RideGroup group,
    String cancelledRiderId, {
    List<RiderRequest> candidates = const [],
  }) async {
    final offer = group.plan.offer;
    final stays =
        group.members.where((m) => m.rider.id != cancelledRiderId).toList();
    var plan = await emptyPlan(offer);
    final kept = <MatchResult>[];
    for (final m in stays) {
      final re = await evaluate(offer, m.rider, plan: plan);
      if (re.feasible) {
        plan = re.plan!;
        kept.add(re);
      }
    }
    final pool = <String, RiderRequest>{
      for (final s in group.standby) s.rider.id: s.rider,
      for (final c in candidates)
        if (c.id != cancelledRiderId) c.id: c,
    };
    return formGroup(offer, pool.values.toList(),
        startFrom: plan, keepMembers: kept);
  }

  /// A driver dropped out: move each rider to the best other driver with a
  /// free seat. Riders are placed in order of how early their window opens.
  Future<DriverCancellationResult> handleDriverCancellation(
    RideGroup cancelled,
    List<DriverOffer> otherOffers, {
    Map<String, RidePlan> currentPlans = const {},
  }) async {
    final plans = {...currentPlans};
    final moved = <MatchResult>[];
    final stranded = <RiderRequest>[];
    final riders = cancelled.members.map((m) => m.rider).toList()
      ..sort(
          (a, b) => a.pickupWindow.earliest.compareTo(b.pickupWindow.earliest));
    final offers =
        otherOffers.where((o) => o.id != cancelled.plan.offer.id).toList();

    for (final r in riders) {
      final ranked = await rankDriversForRider(r, offers, currentPlans: plans);
      final best =
          ranked.isNotEmpty && ranked.first.feasible ? ranked.first : null;
      if (best == null) {
        stranded.add(r);
      } else {
        moved.add(best);
        plans[best.offer.id] = best.plan!;
      }
    }
    return DriverCancellationResult(moved, stranded, plans);
  }

  /// Ranks personalised commute partners from past completed rides,
  /// weighting frequency, reliability, route overlap, and community affinity.
  List<PartnerRecommendation> recommendPartners(
    List<CommuteHistoryEntry> history, {
    Set<int> preferredDays = const {},
    int limit = 5,
  }) {
    if (history.isEmpty) return const [];
    final byPartner = <String, List<CommuteHistoryEntry>>{};
    for (final h in history) {
      byPartner.putIfAbsent(h.partnerUserId, () => []).add(h);
    }
    final recs = <PartnerRecommendation>[];
    for (final entries in byPartner.values) {
      entries.sort((a, b) => b.completedAt.compareTo(a.completedAt));
      final latest = entries.first;
      final count = entries.length;
      final freqScore = (count / 6.0).clamp(0.0, 1.0);
      final avgOverlap =
          entries.fold(0.0, (a, e) => a + e.routeOverlap) / count;
      final rel = latest.partnerReliability.clamp(0.0, 1.0);
      final days = entries.map((e) => e.weekday).toSet();
      final dayFit = preferredDays.isEmpty
          ? 1.0
          : (days.intersection(preferredDays).length / preferredDays.length)
              .clamp(0.0, 1.0);
      final commBonus = latest.sameCommunity ? 0.1 : 0.0;
      final score = (0.35 * freqScore +
              0.30 * rel +
              0.20 * avgOverlap +
              0.15 * dayFit +
              commBonus)
          .clamp(0.0, 1.0);
      final reasonParts = <String>[
        '$count shared ${count == 1 ? 'ride' : 'rides'}',
        '${(rel * 100).round()}% reliable',
        if (latest.sameCommunity) 'same campus',
      ];
      recs.add(PartnerRecommendation(
        partnerUserId: latest.partnerUserId,
        partnerName: latest.partnerName,
        sharedRides: count,
        score: score,
        reason: reasonParts.join(' · '),
      ));
    }
    recs.sort((a, b) => b.score.compareTo(a.score));
    return recs.take(limit).toList();
  }
}

class DriverCancellationResult {
  /// New match for each rider who was re-homed.
  final List<MatchResult> reassigned;

  /// Riders no other driver could take.
  final List<RiderRequest> stranded;

  /// Updated plans for every driver who took someone.
  final Map<String, RidePlan> plans;

  const DriverCancellationResult(this.reassigned, this.stranded, this.plans);
}
