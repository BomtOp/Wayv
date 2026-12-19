import 'dart:math' as math;

/// A WGS84 coordinate.
class GeoPoint {
  final double lat;
  final double lng;
  const GeoPoint(this.lat, this.lng);

  @override
  bool operator ==(Object other) =>
      other is GeoPoint && other.lat == lat && other.lng == lng;

  @override
  int get hashCode => Object.hash(lat, lng);

  @override
  String toString() => 'GeoPoint($lat, $lng)';
}

const double _earthRadiusMeters = 6371008.8;

double _rad(double deg) => deg * math.pi / 180.0;

/// Great-circle distance in metres.
double haversineMeters(GeoPoint a, GeoPoint b) {
  final dLat = _rad(b.lat - a.lat);
  final dLng = _rad(b.lng - a.lng);
  final h = math.pow(math.sin(dLat / 2), 2) +
      math.cos(_rad(a.lat)) *
          math.cos(_rad(b.lat)) *
          math.pow(math.sin(dLng / 2), 2);
  return 2 * _earthRadiusMeters * math.asin(math.min(1.0, math.sqrt(h)));
}

/// Where a point falls relative to a polyline.
class PolylineProjection {
  /// Closest point on the line.
  final GeoPoint point;

  /// Distance from the query point to [point], in metres.
  final double offsetMeters;

  /// Distance along the line from its start to [point], in metres.
  final double alongMeters;

  /// [alongMeters] divided by the line's total length (0 to 1).
  final double fraction;

  const PolylineProjection({
    required this.point,
    required this.offsetMeters,
    required this.alongMeters,
    required this.fraction,
  });
}

/// Total length of a polyline in metres.
double polylineLengthMeters(List<GeoPoint> line) {
  var total = 0.0;
  for (var i = 1; i < line.length; i++) {
    total += haversineMeters(line[i - 1], line[i]);
  }
  return total;
}

/// Projects [p] onto [line]. Each segment is treated as straight in a local
/// equirectangular projection, which is accurate to well under a metre at
/// city scale.
PolylineProjection projectOntoPolyline(GeoPoint p, List<GeoPoint> line) {
  if (line.isEmpty) {
    throw ArgumentError('Polyline must have at least one point');
  }
  if (line.length == 1) {
    return PolylineProjection(
      point: line.first,
      offsetMeters: haversineMeters(p, line.first),
      alongMeters: 0,
      fraction: 0,
    );
  }

  final total = polylineLengthMeters(line);
  var best = double.infinity;
  late GeoPoint bestPoint;
  var bestAlong = 0.0;
  var walked = 0.0;

  for (var i = 1; i < line.length; i++) {
    final a = line[i - 1];
    final b = line[i];
    final cosLat = math.cos(_rad((a.lat + b.lat) / 2));
    // Local planar coordinates in degrees, x scaled by cos(lat).
    final ax = a.lng * cosLat, ay = a.lat;
    final bx = b.lng * cosLat, by = b.lat;
    final px = p.lng * cosLat, py = p.lat;
    final dx = bx - ax, dy = by - ay;
    final len2 = dx * dx + dy * dy;
    var t = len2 == 0 ? 0.0 : ((px - ax) * dx + (py - ay) * dy) / len2;
    t = t.clamp(0.0, 1.0);
    final proj =
        GeoPoint(a.lat + t * (b.lat - a.lat), a.lng + t * (b.lng - a.lng));
    final d = haversineMeters(p, proj);
    final segLen = haversineMeters(a, b);
    if (d < best) {
      best = d;
      bestPoint = proj;
      bestAlong = walked + t * segLen;
    }
    walked += segLen;
  }

  return PolylineProjection(
    point: bestPoint,
    offsetMeters: best,
    alongMeters: bestAlong,
    fraction: total == 0 ? 0 : bestAlong / total,
  );
}
