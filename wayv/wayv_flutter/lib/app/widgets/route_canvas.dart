import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:wayv_matching/wayv_matching.dart';
import 'package:wayv_theme/wayv_theme.dart';

import '../data/seed.dart';

class RouteLayer {
  final List<GeoPoint> points;
  final Color color;
  final double width;
  final bool dashed;

  /// 0 to 1: how much of the line is drawn.
  final double progress;
  final bool glow;
  const RouteLayer(
    this.points, {
    this.color = WayvColors.cyan,
    this.width = 4,
    this.dashed = false,
    this.progress = 1,
    this.glow = false,
  });
}

class MapMarker {
  final GeoPoint point;
  final Color color;
  final String? label;
  final double size;

  /// 0 to 1 phase for a pulsing ring; null for none.
  final double? pulse;
  final IconData? icon;
  const MapMarker(
    this.point, {
    this.color = WayvColors.cyan,
    this.label,
    this.size = 10,
    this.pulse,
    this.icon,
  });
}

/// Stylised dark map of the demo corridor. Offline and deterministic, so it
/// works on demo-day wifi. Roads are approximate shapes, not navigation data.
class RouteCanvas extends StatefulWidget {
  /// Ambient map motion (moving traffic, flowing routes, bouncing pins).
  /// Tests turn it off so frames settle.
  static bool ambient = true;

  final List<RouteLayer> layers;
  final List<MapMarker> markers;
  final List<GeoPoint> dots;
  final double dotOpacity;
  final bool showPlaceLabels;
  final EdgeInsets padding;

  /// When true, overlays real OpenStreetMap Hyderabad street tiles behind routes.
  final bool streetMap;

  /// Optional tap-anywhere handler returning the tapped Hyderabad coordinate.
  final ValueChanged<GeoPoint>? onTapGeo;

  /// Enables pinch-to-zoom and pan gestures.
  final bool interactive;

  /// Area to fit; defaults to every road.
  final List<GeoPoint>? fit;

  const RouteCanvas({
    super.key,
    this.layers = const [],
    this.markers = const [],
    this.dots = const [],
    this.dotOpacity = 0.5,
    this.showPlaceLabels = true,
    this.padding = const EdgeInsets.all(24),
    this.streetMap = false,
    this.onTapGeo,
    this.interactive = false,
    this.fit,
  });

  @override
  State<RouteCanvas> createState() => _RouteCanvasState();
}

class _RouteCanvasState extends State<RouteCanvas>
    with TickerProviderStateMixin {
  late final AnimationController _loop = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  );
  late final AnimationController _intro = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  );
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final still =
        !RouteCanvas.ambient || MediaQuery.disableAnimationsOf(context);
    if (still) {
      _loop.stop();
      _intro.value = 1;
    } else if (!_started) {
      _started = true;
      unawaited(_loop.repeat());
      unawaited(_intro.forward());
    }
  }

  @override
  void dispose() {
    _loop.dispose();
    _intro.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget;
    final padding = c.padding;
    final streetMap = c.streetMap;
    final onTapGeo = c.onTapGeo;
    final interactive = c.interactive;
    final fit = c.fit;
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(
          constraints.maxWidth.isFinite ? constraints.maxWidth : 390,
          constraints.maxHeight.isFinite ? constraints.maxHeight : 300,
        );
        final rect = padding.deflateRect(Offset.zero & size);
        final fitPts = fit ?? [for (final r in roads) ...r];
        final proj = _Projector(fitPts, rect);

        Widget map = Stack(
          children: [
            if (streetMap)
              Positioned.fill(
                child: ClipRect(
                  child: _OsmTileLayer(proj: proj, size: size),
                ),
              ),
            Positioned.fill(
              child: RepaintBoundary(
                child: CustomPaint(
                  painter: _MapPainter(
                    c,
                    hideBaseMap: streetMap,
                    loop: _loop,
                    intro: _intro,
                  ),
                  size: Size.infinite,
                ),
              ),
            ),
          ],
        );

        if (onTapGeo != null) {
          map = GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapUp: (d) => onTapGeo(proj.invert(d.localPosition)),
            child: map,
          );
        }
        if (interactive) {
          map = InteractiveViewer(
            minScale: 1.0,
            maxScale: 3.5,
            boundaryMargin: const EdgeInsets.all(24),
            child: map,
          );
        }
        return map;
      },
    );
  }
}

class _OsmTileLayer extends StatelessWidget {
  final _Projector proj;
  final Size size;
  const _OsmTileLayer({required this.proj, required this.size});

  static double _lngToTileX(double lng, int z) =>
      (lng + 180.0) / 360.0 * (1 << z);

  static double _latToTileY(double lat, int z) {
    final rad = lat * math.pi / 180.0;
    return (1.0 - math.log(math.tan(rad) + 1.0 / math.cos(rad)) / math.pi) /
        2.0 *
        (1 << z);
  }

  static double _tileXToLng(double x, int z) => x / (1 << z) * 360.0 - 180.0;

  static double _tileYToLat(double y, int z) {
    final n = math.pi - 2.0 * math.pi * y / (1 << z);
    return 180.0 / math.pi * math.atan(0.5 * (math.exp(n) - math.exp(-n)));
  }

  @override
  Widget build(BuildContext context) {
    final topLeft = proj.invert(Offset.zero);
    final botRight = proj.invert(Offset(size.width, size.height));
    final lngSpan = (botRight.lng - topLeft.lng).abs();
    final z = lngSpan < 0.06 ? 13 : 12;
    final minX = _lngToTileX(math.min(topLeft.lng, botRight.lng), z).floor();
    final maxX = _lngToTileX(math.max(topLeft.lng, botRight.lng), z).floor();
    final minY = _latToTileY(math.max(topLeft.lat, botRight.lat), z).floor();
    final maxY = _latToTileY(math.min(topLeft.lat, botRight.lat), z).floor();

    final tiles = <Widget>[];
    for (var x = minX; x <= maxX && tiles.length < 24; x++) {
      for (var y = minY; y <= maxY && tiles.length < 24; y++) {
        final nw = proj(
          GeoPoint(_tileYToLat(y.toDouble(), z), _tileXToLng(x.toDouble(), z)),
        );
        final se = proj(
          GeoPoint(
            _tileYToLat((y + 1).toDouble(), z),
            _tileXToLng((x + 1).toDouble(), z),
          ),
        );
        final w = (se.dx - nw.dx).abs() + 0.8;
        final h = (se.dy - nw.dy).abs() + 0.8;
        tiles.add(
          Positioned(
            left: nw.dx,
            top: nw.dy,
            width: w,
            height: h,
            child: Image.network(
              'https://tile.openstreetmap.org/$z/$x/$y.png',
              fit: BoxFit.fill,
              gaplessPlayback: true,
              errorBuilder: (_, _, _) =>
                  const ColoredBox(color: WayvColors.surface),
            ),
          ),
        );
      }
    }
    return Stack(children: tiles);
  }
}

class _Projector {
  final double minLat, maxLat, minLng, maxLng;
  final Rect area;
  late final double scale;
  late final Offset origin;
  final double cosLat;

  _Projector(List<GeoPoint> pts, this.area)
    : minLat = pts.map((p) => p.lat).reduce(math.min),
      maxLat = pts.map((p) => p.lat).reduce(math.max),
      minLng = pts.map((p) => p.lng).reduce(math.min),
      maxLng = pts.map((p) => p.lng).reduce(math.max),
      cosLat = math.cos(pts.first.lat * math.pi / 180) {
    final w = math.max(1e-6, (maxLng - minLng) * cosLat);
    final h = math.max(1e-6, maxLat - minLat);
    scale = math.min(area.width / w, area.height / h);
    final usedW = w * scale, usedH = h * scale;
    origin = Offset(
      area.left + (area.width - usedW) / 2,
      area.top + (area.height - usedH) / 2,
    );
  }

  Offset call(GeoPoint p) => Offset(
    origin.dx + (p.lng - minLng) * cosLat * scale,
    origin.dy + (maxLat - p.lat) * scale,
  );

  GeoPoint invert(Offset o) => GeoPoint(
    maxLat - (o.dy - origin.dy) / scale,
    minLng + (o.dx - origin.dx) / (cosLat * scale),
  );
}

class _MapPainter extends CustomPainter {
  final RouteCanvas c;
  final bool hideBaseMap;
  final Animation<double> loop;
  final Animation<double> intro;
  _MapPainter(
    this.c, {
    required this.loop,
    required this.intro,
    this.hideBaseMap = false,
  }) : super(repaint: Listenable.merge([loop, intro]));

  @override
  void paint(Canvas canvas, Size size) {
    final t = loop.value;
    final ambient = loop.isAnimating;
    final reveal = Curves.easeOutCubic.transform(intro.value);
    final rect = c.padding.deflateRect(Offset.zero & size);
    final fitPts = c.fit ?? [for (final r in roads) ...r];
    final proj = _Projector(fitPts, rect);

    if (!hideBaseMap) {
      // Faint dot grid for depth.
      final grid = Paint()..color = WayvColors.ink.withValues(alpha: 0.08);
      for (var x = 12.0; x < size.width; x += 22) {
        for (var y = 12.0; y < size.height; y += 22) {
          canvas.drawCircle(Offset(x, y), 1.3, grid);
        }
      }

      // City blocks and parks, comic-paper style.
      final block = Paint()..color = WayvColors.lime.withValues(alpha: 0.16);
      final park = Paint()..color = WayvColors.success.withValues(alpha: 0.14);
      final blockLine = Paint()
        ..color = WayvColors.ink.withValues(alpha: 0.10)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2;
      const cell = 46.0;
      for (var x = 0.0; x < size.width; x += cell) {
        for (var y = 0.0; y < size.height; y += cell) {
          final h = ((x * 73856093).toInt() ^ (y * 19349663).toInt()) & 15;
          if (h > 9) continue;
          final r = RRect.fromRectAndRadius(
            Rect.fromLTWH(x + 5, y + 5, cell - 10, cell - 10),
            const Radius.circular(7),
          );
          canvas.drawRRect(r, h < 2 ? park : block);
          canvas.drawRRect(r, blockLine);
        }
      }

      // Hyderabad water bodies (Durgam Cheruvu & Malkam Cheruvu).
      final lakeFill = Paint()..color = WayvColors.cyanSoft;
      final lakeStroke = Paint()
        ..color = WayvColors.cyanInk.withValues(alpha: 0.45)
        ..strokeWidth = 1.8
        ..style = PaintingStyle.stroke;
      for (final lake in lakes) {
        if (lake.length < 3) continue;
        final path = _path(lake, proj)..close();
        canvas.drawPath(path, lakeFill);
        canvas.drawPath(path, lakeStroke);
      }

      // Roads.
      final roadCasing = Paint()
        ..color = WayvColors.ink.withValues(alpha: 0.55)
        ..strokeWidth = 9
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      final road = Paint()
        ..color = WayvColors.card
        ..strokeWidth = 5
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      for (final r in roads) {
        final path = _path(r, proj);
        canvas.drawPath(path, roadCasing);
        canvas.drawPath(path, road);
      }
      final lane = Paint()
        ..color = WayvColors.lime
        ..strokeWidth = 1.4
        ..style = PaintingStyle.stroke;
      for (final r in roads) {
        canvas.drawPath(_dash(_path(r, proj), 4, 8), lane);
      }
      // Ambient traffic: little comic cars moving along each road.
      const carColors = [
        WayvColors.pink,
        WayvColors.cyan,
        WayvColors.orange,
        WayvColors.purple,
      ];
      var i = 0;
      for (final r in roads) {
        for (final m in _path(r, proj).computeMetrics()) {
          for (var k = 0; k < 2; k++) {
            final dir = (i + k).isEven;
            var f = (t * (1 + (i % 2)) + i * 0.37 + k * 0.5) % 1.0;
            if (!dir) f = 1 - f;
            final tan = m.getTangentForOffset(m.length * f);
            if (tan == null) continue;
            canvas.save();
            canvas.translate(tan.position.dx, tan.position.dy);
            canvas.rotate(-tan.angle);
            final body = RRect.fromRectAndRadius(
              Rect.fromCenter(center: Offset.zero, width: 9, height: 5.5),
              const Radius.circular(2),
            );
            canvas.drawRRect(body, Paint()..color = WayvColors.ink);
            canvas.drawRRect(
              body.deflate(1.2),
              Paint()..color = carColors[(i + k) % carColors.length],
            );
            canvas.restore();
          }
          i++;
        }
      }
    }

    // Commuter density dots.
    if (c.dots.isNotEmpty) {
      final dp = Paint()
        ..color = WayvColors.purple.withValues(alpha: c.dotOpacity);
      for (final d in c.dots) {
        canvas.drawCircle(proj(d), 2.2, dp);
      }
    }

    // Route layers.
    for (final l in c.layers) {
      if (l.points.length < 2 || l.progress <= 0) continue;
      var path = _path(l.points, proj);
      final prog = l.progress * reveal;
      if (prog <= 0) continue;
      if (prog < 1) path = _partial(path, prog);
      if (l.color.a > 0.05) {
        canvas.drawPath(
          l.dashed ? _dash(path, 2, 7) : path,
          Paint()
            ..color = WayvColors.ink.withValues(alpha: l.color.a)
            ..strokeWidth = l.width + (l.glow ? 6 : 4)
            ..style = PaintingStyle.stroke
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round,
        );
      }
      final paint = Paint()
        ..color = l.color
        ..strokeWidth = l.width
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      canvas.drawPath(l.dashed ? _dash(path, 2, 7) : path, paint);
      if (!l.dashed && l.width >= 3) {
        // Dashes flowing toward the destination.
        canvas.drawPath(
          _dash(path, 7, 13, offset: (t * 6 % 1) * 20),
          Paint()
            ..color = WayvColors.card.withValues(alpha: 0.85)
            ..strokeWidth = math.max(1.5, l.width * 0.4)
            ..style = PaintingStyle.stroke
            ..strokeCap = StrokeCap.round,
        );
      }
    }

    // Place labels.
    if (c.showPlaceLabels) {
      for (final p in places) {
        final o = proj(p.point);
        if (!rect.inflate(4).contains(o)) continue;
        final box = Rect.fromLTWH(o.dx + 6, o.dy - 16, p.area.length * 5.6, 14);
        if (box.right > size.width - 4) continue;
        if (c.markers.any(
          (m) => box.inflate(m.size + 6).contains(proj(m.point)),
        )) {
          continue;
        }
        _label(
          canvas,
          p.area,
          o + const Offset(6, -16),
          WayvColors.textSecondary,
          10.5,
        );
      }
    }

    // Markers.
    for (var mi = 0; mi < c.markers.length; mi++) {
      final m0 = c.markers[mi];
      final pop = Curves.elasticOut.transform(
        ((intro.value - mi * 0.08) / 0.7).clamp(0.0, 1.0),
      );
      if (pop <= 0.01) continue;
      final m = MapMarker(
        m0.point,
        color: m0.color,
        label: m0.label,
        size: m0.size * pop,
        pulse: m0.pulse ?? (ambient ? (t * 3 + mi * 0.3) % 1.0 : null),
        icon: m0.icon,
      );
      final bob = ambient && m0.pulse == null
          ? math.sin((t * 4 + mi * 0.25) * 2 * math.pi) * 1.8
          : 0.0;
      final o = proj(m.point) + Offset(0, bob);
      if (m.pulse != null) {
        final t = m.pulse!;
        canvas.drawCircle(
          o,
          m.size + 18 * t,
          Paint()
            ..color = WayvColors.ink.withValues(alpha: (1 - t) * 0.6)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.5,
        );
      }
      canvas.drawCircle(
        o + const Offset(2, 2),
        m.size + 2.5,
        Paint()..color = WayvColors.ink,
      );
      canvas.drawCircle(o, m.size + 2.5, Paint()..color = WayvColors.ink);
      canvas.drawCircle(o, m.size, Paint()..color = m.color);
      if (m.icon != null) {
        final tp = TextPainter(
          text: TextSpan(
            text: String.fromCharCode(m.icon!.codePoint),
            style: TextStyle(
              fontFamily: m.icon!.fontFamily,
              package: m.icon!.fontPackage,
              fontSize: m.size * 1.25,
              color: WayvColors.onAccent,
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        tp.paint(canvas, o - Offset(tp.width / 2, tp.height / 2));
      }
      if (m.label != null) {
        _pill(canvas, m.label!, o, m.size, Offset.zero & size);
      }
    }
  }

  Path _path(List<GeoPoint> pts, _Projector proj) {
    final path = Path();
    final first = proj(pts.first);
    path.moveTo(first.dx, first.dy);
    for (var i = 1; i < pts.length; i++) {
      final o = proj(pts[i]);
      path.lineTo(o.dx, o.dy);
    }
    return path;
  }

  Path _partial(Path p, double t) {
    final out = Path();
    final metrics = p.computeMetrics().toList();
    final total = metrics.fold<double>(0, (a, m) => a + m.length);
    var remaining = total * t;
    for (final m in metrics) {
      if (remaining <= 0) break;
      out.addPath(m.extractPath(0, math.min(remaining, m.length)), Offset.zero);
      remaining -= m.length;
    }
    return out;
  }

  Path _dash(Path p, double on, double off, {double offset = 0}) {
    final out = Path();
    for (final m in p.computeMetrics()) {
      var d = offset - (on + off);
      if (d < 0) {
        out.addPath(m.extractPath(0, math.max(0, d + on)), Offset.zero);
        d += on + off;
      }
      while (d < m.length) {
        out.addPath(m.extractPath(d, math.min(d + on, m.length)), Offset.zero);
        d += on + off;
      }
    }
    return out;
  }

  void _label(Canvas canvas, String text, Offset at, Color color, double size) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: WayvText.caption.copyWith(fontSize: size, color: color),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, at);
  }

  void _pill(Canvas canvas, String text, Offset o, double size, Rect bounds) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: WayvText.caption.copyWith(color: WayvColors.ink, fontSize: 11.5),
      ),
      textDirection: TextDirection.ltr,
      maxLines: 1,
      ellipsis: '…',
    )..layout(maxWidth: math.max(40, bounds.width * 0.55));
    final w = tp.width + 14;
    final h = tp.height + 8;
    var x = o.dx + size + 6;
    if (x + w > bounds.right - 4) x = o.dx - size - 6 - w;
    x = x
        .clamp(bounds.left + 4, math.max(bounds.left + 4, bounds.right - 4 - w))
        .toDouble();
    final y = (o.dy - size - 4)
        .clamp(bounds.top + 4, math.max(bounds.top + 4, bounds.bottom - 4 - h))
        .toDouble();
    final at = Offset(x, y);
    final r = RRect.fromRectAndRadius(
      Rect.fromLTWH(at.dx, at.dy, w, h),
      const Radius.circular(10),
    );
    canvas.drawRRect(
      r.shift(const Offset(2, 2)),
      Paint()..color = WayvColors.ink,
    );
    canvas.drawRRect(r, Paint()..color = WayvColors.card);
    canvas.drawRRect(
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = WayvColors.ink,
    );
    tp.paint(canvas, at + const Offset(7, 4));
  }

  @override
  bool shouldRepaint(_MapPainter old) => true;
}

/// Point a fraction [t] of the way along [pts].
GeoPoint pointAlong(List<GeoPoint> pts, double t) {
  if (pts.length == 1) return pts.first;
  final lens = <double>[];
  var total = 0.0;
  for (var i = 1; i < pts.length; i++) {
    final d = haversineMeters(pts[i - 1], pts[i]);
    lens.add(d);
    total += d;
  }
  var target = total * t.clamp(0, 1);
  for (var i = 0; i < lens.length; i++) {
    if (target <= lens[i] || i == lens.length - 1) {
      final f = lens[i] == 0 ? 0.0 : (target / lens[i]).clamp(0.0, 1.0);
      return GeoPoint(
        ui.lerpDouble(pts[i].lat, pts[i + 1].lat, f)!,
        ui.lerpDouble(pts[i].lng, pts[i + 1].lng, f)!,
      );
    }
    target -= lens[i];
  }
  return pts.last;
}
