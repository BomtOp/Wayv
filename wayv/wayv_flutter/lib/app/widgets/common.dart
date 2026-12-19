import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:wayv_theme/wayv_theme.dart';

import '../data/seed.dart';

/// Toy-character avatar. Each person gets a stable look from their name.
class Avatar extends StatelessWidget {
  final Person person;
  final double size;
  final bool ring;
  const Avatar(this.person, {super.key, this.size = 44, this.ring = false});

  static ToyLook lookFor(Person p) => ToyLook.fromSeed(p.name);

  @override
  Widget build(BuildContext context) => Semantics(
    label: person.name,
    child: ToyAvatar(look: lookFor(person), size: size, ring: ring),
  );
}

/// Standard page: background gradient, safe area, optional back button and
/// title. Every pushed screen uses this so headers line up.
class PageScaffold extends StatelessWidget {
  final String? title;
  final Widget child;
  final Widget? bottom;
  final List<Widget> actions;
  final bool showBack;
  const PageScaffold({
    super.key,
    this.title,
    required this.child,
    this.bottom,
    this.actions = const [],
    this.showBack = true,
  });

  @override
  Widget build(BuildContext context) {
    final canPop = showBack && Navigator.of(context).canPop();
    return Scaffold(
      backgroundColor: WayvColors.background,
      body: ComicPaper(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              if (canPop || title != null || actions.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    WayvSpace.xs,
                    WayvSpace.xs,
                    WayvSpace.xs,
                    0,
                  ),
                  child: SizedBox(
                    height: 48,
                    child: Row(
                      children: [
                        if (canPop)
                          IconButtonFlat(
                            icon: Icons.arrow_back_rounded,
                            label: 'Back',
                            onTap: () => Navigator.of(context).maybePop(),
                          )
                        else
                          const SizedBox(width: WayvSpace.sm),
                        if (title != null)
                          Expanded(
                            child: Text(
                              title!.toUpperCase(),
                              style: WayvText.title.copyWith(fontSize: 26),
                              overflow: TextOverflow.ellipsis,
                            ),
                          )
                        else
                          const Spacer(),
                        ...actions,
                      ],
                    ),
                  ),
                ),
              Expanded(child: child),
              if (bottom != null)
                Container(
                  padding: EdgeInsets.fromLTRB(
                    WayvSpace.page,
                    WayvSpace.sm,
                    WayvSpace.page,
                    WayvSpace.md + MediaQuery.paddingOf(context).bottom,
                  ),
                  decoration: const BoxDecoration(
                    color: WayvColors.surface,
                    border: Border(
                      top: BorderSide(
                        color: WayvColors.ink,
                        width: WayvStroke.regular,
                      ),
                    ),
                  ),
                  child: bottom,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class IconButtonFlat extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final int badge;
  const IconButtonFlat({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.badge = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox.square(
          dimension: 48,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: WayvColors.card,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: WayvColors.ink,
                    width: WayvStroke.regular,
                  ),
                  boxShadow: WayvShadows.small,
                ),
                child: Icon(icon, color: WayvColors.ink, size: 22),
              ),
              if (badge > 0)
                Positioned(
                  top: 2,
                  right: 2,
                  child: Container(
                    width: 18,
                    height: 18,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: WayvColors.danger,
                      shape: BoxShape.circle,
                      border: Border.all(color: WayvColors.ink, width: 2),
                    ),
                    child: Text(
                      '${math.min(badge, 9)}',
                      style: WayvText.numberS.copyWith(
                        fontSize: 10,
                        color: WayvColors.onAccent,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Marks anything simulated, so demo data is never passed off as real.
class DemoTag extends StatelessWidget {
  final String text;
  const DemoTag([this.text = 'Demo data']) : super(key: null);
  @override
  Widget build(BuildContext context) =>
      WayvPill(text, icon: Icons.science_outlined, tone: PillTone.warning);
}

/// Pickup and drop with the connecting line.
class RouteSummary extends StatelessWidget {
  final String from;
  final String to;
  final String? fromDetail;
  final String? toDetail;
  const RouteSummary({
    super.key,
    required this.from,
    required this.to,
    this.fromDetail,
    this.toDetail,
  });

  @override
  Widget build(BuildContext context) {
    Widget row(Color c, String t, String? d, {bool square = false}) => Row(
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: c,
            shape: square ? BoxShape.rectangle : BoxShape.circle,
            border: Border.all(color: WayvColors.ink, width: 2),
            borderRadius: square ? BorderRadius.circular(3) : null,
          ),
        ),
        const SizedBox(width: WayvSpace.sm),
        Expanded(
          child: Text(
            t,
            style: WayvText.bodyStrong,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (d != null)
          Text(
            d,
            style: WayvText.numberS.copyWith(color: WayvColors.textSecondary),
          ),
      ],
    );
    return Column(
      children: [
        row(WayvColors.lime, from, fromDetail),
        Padding(
          padding: const EdgeInsets.only(left: 5.5),
          child: Align(
            alignment: Alignment.centerLeft,
            child: SizedBox(
              width: 3,
              height: 18,
              child: CustomPaint(painter: _DashV()),
            ),
          ),
        ),
        row(WayvColors.cyan, to, toDetail, square: true),
      ],
    );
  }
}

/// The ROUTIQ mark: three routes merging into one.
class BrandMark extends StatelessWidget {
  final double size;
  final double progress;
  const BrandMark({super.key, this.size = 56, this.progress = 1});

  @override
  Widget build(BuildContext context) => Center(
    widthFactor: 1,
    heightFactor: 1,
    child: SizedBox.square(
      dimension: size,
      child: CustomPaint(painter: _MarkPainter(progress)),
    ),
  );
}

class _MarkPainter extends CustomPainter {
  final double t;
  _MarkPainter(this.t);
  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width;
    final merge = Offset(w * 0.5, w * 0.52);
    final end = Offset(w * 0.5, w * 0.92);
    final starts = [
      Offset(w * 0.12, w * 0.1),
      Offset(w * 0.5, w * 0.06),
      Offset(w * 0.88, w * 0.1),
    ];
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = w * 0.09;
    for (var i = 0; i < 3; i++) {
      final path = Path()
        ..moveTo(starts[i].dx, starts[i].dy)
        ..quadraticBezierTo(
          starts[i].dx,
          merge.dy - w * 0.12,
          merge.dx,
          merge.dy,
        );
      final m = path.computeMetrics().first;
      final seg = m.extractPath(0, m.length * (t * 1.6).clamp(0, 1));
      canvas.drawPath(
        seg,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeWidth = w * 0.09 + 5
          ..color = WayvColors.ink,
      );
      p.color = [WayvColors.cyan, WayvColors.lime, WayvColors.pink][i];
      canvas.drawPath(seg, p);
    }
    final tail = (t * 1.6 - 0.6).clamp(0.0, 1.0);
    if (tail > 0) {
      p.color = WayvColors.ink;
      p.strokeWidth = w * 0.09 + 5;
      canvas.drawLine(merge, Offset.lerp(merge, end, tail)!, p);
    }
  }

  @override
  bool shouldRepaint(_MarkPainter old) => old.t != t;
}

/// Small stat block used on Home and Wallet.
class StatTile extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color tint;
  const StatTile({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
    this.tint = WayvColors.cyan,
  });

  @override
  Widget build(BuildContext context) {
    return WayvCard(
      padding: const EdgeInsets.all(WayvSpace.sm + 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: tint,
              shape: BoxShape.circle,
              border: Border.all(color: WayvColors.ink, width: 2),
            ),
            child: Icon(icon, size: 17, color: WayvColors.ink),
          ),
          const SizedBox(height: WayvSpace.xs),
          Text(
            value,
            style: WayvText.numberL.copyWith(fontSize: 26),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: WayvText.caption,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

/// Comic panel route for pushing screens.
Route<T> fadeRoute<T>(Widget page) => comicRoute<T>(page);

String percent(double v) => '${(v * 100).round()}%';
String minutes(Duration d) {
  final m = d.inSeconds / 60;
  if (m < 0.05) return '0 min';
  return m < 10 ? '${m.toStringAsFixed(1)} min' : '${m.round()} min';
}

String km(double meters) => '${(meters / 1000).toStringAsFixed(1)} km';

class _DashV extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final p = Paint()
      ..color = WayvColors.ink
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    for (var y = 2.0; y < s.height; y += 7) {
      canvas.drawLine(Offset(s.width / 2, y), Offset(s.width / 2, y + 2), p);
    }
  }

  @override
  bool shouldRepaint(_DashV old) => false;
}
