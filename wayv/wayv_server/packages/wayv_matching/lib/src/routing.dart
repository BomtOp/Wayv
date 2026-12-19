import 'dart:convert';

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

/// Live road-routing provider backed by OSRM (OpenStreetMap road network).
///
/// Pure Dart: callers inject an HTTP [fetch] callback so this package stays
/// free of platform/network dependencies. Automatically falls back to
/// [fallback] when offline or rate-limited, and updates [sourceLabel] to match.
class OsrmRouteProvider implements RouteProvider {
  final Future<String> Function(Uri uri) fetch;
  final RouteProvider fallback;
  final String baseUrl;
  final String regionLabel;
  bool _usedLive = false;

  OsrmRouteProvider({
    required this.fetch,
    this.fallback = const StraightLineRouteProvider(),
    this.baseUrl = 'https://router.project-osrm.org',
    this.regionLabel = 'Hyderabad',
  });

  @override
  String get sourceLabel => _usedLive
      ? 'Live road routing (OSRM · $regionLabel)'
      : fallback.sourceLabel;

  @override
  Future<RouteLeg> route(List<GeoPoint> waypoints) async {
    if (waypoints.length < 2) {
      throw ArgumentError('A route needs at least two waypoints');
    }
    final coords = waypoints
        .map((p) => '${p.lng.toStringAsFixed(6)},${p.lat.toStringAsFixed(6)}')
        .join(';');
    final uri = Uri.parse(
      '$baseUrl/route/v1/driving/$coords?overview=full&geometries=geojson',
    );
    try {
      final raw = await fetch(uri);
      final data = jsonDecode(raw) as Map<String, dynamic>;
      final routes = data['routes'] as List<dynamic>?;
      if (routes == null || routes.isEmpty) {
        return await fallback.route(waypoints);
      }
      final first = routes.first as Map<String, dynamic>;
      final dist = (first['distance'] as num).toDouble();
      final dur = (first['duration'] as num).toDouble();
      final geom = first['geometry'] as Map<String, dynamic>?;
      final coordList = geom?['coordinates'] as List<dynamic>?;
      final pts = coordList == null || coordList.length < 2
          ? waypoints
          : [
              for (final c in coordList)
                GeoPoint(
                  ((c as List<dynamic>)[1] as num).toDouble(),
                  (c[0] as num).toDouble(),
                ),
            ];
      _usedLive = true;
      return RouteLeg(
        distanceMeters: dist,
        durationSeconds: dur,
        geometry: List.unmodifiable(pts),
      );
    } catch (_) {
      return fallback.route(waypoints);
    }
  }
}
