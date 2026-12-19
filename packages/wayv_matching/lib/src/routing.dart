import 'geo.dart';

/// A driven path between two or more points.
class RouteLeg {
  final double distanceMeters;
  final double durationSeconds;

  /// Road geometry, start to end.
  final List<GeoPoint> geometry;

  const RouteLeg({
    required this.distanceMeters,
    required this.durationSeconds,
    required this.geometry,
  });
}

/// Source of road distances and travel times.
///
/// The engine never talks to a network service directly. Plug in an OSRM or
/// Mapbox implementation on the server; tests and offline demos use
/// [StraightLineRouteProvider].
abstract class RouteProvider {
  /// Route through [waypoints] in order (at least two).
  Future<RouteLeg> route(List<GeoPoint> waypoints);

  /// Label shown in the UI so estimates are never passed off as real routing.
  String get sourceLabel;
}

/// Estimates routes from straight-line distance times a road factor at a
/// fixed average speed. Deterministic and offline. Its numbers are estimates
/// and the UI must say so (see [sourceLabel]).
class StraightLineRouteProvider implements RouteProvider {
  /// Road distance is typically 1.2 to 1.4 times straight-line distance in
  /// Indian cities.
  final double roadFactor;

  /// Average city driving speed in km/h.
  final double averageSpeedKmh;

  const StraightLineRouteProvider({
    this.roadFactor = 1.3,
    this.averageSpeedKmh = 24,
  });

  @override
  String get sourceLabel =>
      'Estimated: straight line x$roadFactor at ${averageSpeedKmh.round()} km/h';

  @override
  Future<RouteLeg> route(List<GeoPoint> waypoints) async {
    if (waypoints.length < 2) {
      throw ArgumentError('A route needs at least two waypoints');
    }
    final straight = polylineLengthMeters(waypoints);
    final distance = straight * roadFactor;
    return RouteLeg(
      distanceMeters: distance,
      durationSeconds: distance / (averageSpeedKmh * 1000 / 3600),
      geometry: List.unmodifiable(waypoints),
    );
  }
}
