import 'geo.dart';

enum VehicleType { car, bike }

enum Gender { female, male, other, undisclosed }

/// An inclusive time window.
class TimeWindow {
  final DateTime earliest;
  final DateTime latest;

  TimeWindow(this.earliest, this.latest) {
    if (latest.isBefore(earliest)) {
      throw ArgumentError('Window ends before it starts');
    }
  }

  bool contains(DateTime t) => !t.isBefore(earliest) && !t.isAfter(latest);

  DateTime get midpoint => earliest.add(latest.difference(earliest) ~/ 2);

  Duration get length => latest.difference(earliest);
}

/// A driver offering seats on a trip.
class DriverOffer {
  final String id;
  final String userId;
  final String name;
  final GeoPoint origin;
  final GeoPoint destination;
  final DateTime departure;
  final int seats;
  final VehicleType vehicle;

  /// Most extra driving time the driver accepts for all pickups together.
  final Duration maxDetour;

  /// 0 to 1, from the reliability engine.
  final double reliability;
  final Gender gender;

  /// Driver only accepts women passengers.
  final bool womenOnly;

  /// ISO weekdays (1 = Monday) for a recurring offer; empty for one-time.
  final Set<int> recurringDays;

  /// Vehicle fuel efficiency in km per litre, used by the fare calculator.
  final double kmPerLitre;

  /// Verified college or corporate community identifier, if any.
  final String? communityId;

  const DriverOffer({
    required this.id,
    required this.userId,
    required this.name,
    required this.origin,
    required this.destination,
    required this.departure,
    required this.seats,
    this.vehicle = VehicleType.car,
    this.maxDetour = const Duration(minutes: 10),
    this.reliability = 0.8,
    this.gender = Gender.undisclosed,
    this.womenOnly = false,
    this.recurringDays = const {},
    this.kmPerLitre = 15,
    this.communityId,
  });
}

/// A rider looking for a seat.
class RiderRequest {
  final String id;
  final String userId;
  final String name;
  final GeoPoint pickup;
  final GeoPoint drop;

  /// When the rider can be picked up.
  final TimeWindow pickupWindow;

  /// Furthest the rider will walk to a meeting point on the driver's route.
  final double maxWalkMeters;
  final VehicleType vehicle;
  final double reliability;
  final Gender gender;

  /// Rider only rides with women drivers.
  final bool womenOnly;
  final Set<int> recurringDays;

  /// Verified college or corporate community identifier, if any.
  final String? communityId;

  const RiderRequest({
    required this.id,
    required this.userId,
    required this.name,
    required this.pickup,
    required this.drop,
    required this.pickupWindow,
    this.maxWalkMeters = 400,
    this.vehicle = VehicleType.car,
    this.reliability = 0.8,
    this.gender = Gender.undisclosed,
    this.womenOnly = false,
    this.recurringDays = const {},
    this.communityId,
  });
}

/// Summary of a past completed ride with a co-commuter, used for
/// pattern-based personalised recommendations.
class CommuteHistoryEntry {
  final String partnerUserId;
  final String partnerName;
  final DateTime completedAt;
  final int weekday;
  final double routeOverlap;
  final double partnerReliability;
  final bool sameCommunity;

  const CommuteHistoryEntry({
    required this.partnerUserId,
    required this.partnerName,
    required this.completedAt,
    required this.weekday,
    required this.routeOverlap,
    required this.partnerReliability,
    this.sameCommunity = false,
  });
}

/// A personalised partner suggestion ranked from past commute patterns.
class PartnerRecommendation {
  final String partnerUserId;
  final String partnerName;
  final int sharedRides;
  final double score;
  final String reason;

  const PartnerRecommendation({
    required this.partnerUserId,
    required this.partnerName,
    required this.sharedRides,
    required this.score,
    required this.reason,
  });
}
