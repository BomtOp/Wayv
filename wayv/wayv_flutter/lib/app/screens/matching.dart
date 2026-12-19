import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wayv_matching/wayv_matching.dart';
import 'package:wayv_theme/wayv_theme.dart';

import '../data/seed.dart';
import '../data/store.dart';
import '../widgets/cast.dart';
import '../widgets/common.dart';
import '../widgets/route_canvas.dart';
import 'matches.dart';

/// The signature moment: independent routes converge into one shared ride,
/// then the numbers behind it are revealed. Every number comes from the
/// engine's result for the best match.
class MatchingScreen extends StatefulWidget {
  const MatchingScreen({super.key});
  @override
  State<MatchingScreen> createState() => _MatchingScreenState();
}

class _MatchingScreenState extends State<MatchingScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: WayvMotion.signature,
  );
  bool _searched = false;
  bool _revealed = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_searched) {
      _searched = true;
      _run();
    }
  }

  Future<void> _run() async {
    final store = StoreScope.read(context);
    await store.findMatches();
    if (!mounted) return;
    if (WayvMotion.reduced(context)) {
      _c.value = 1;
    } else {
      await _c.forward();
    }
    if (!mounted) return;
    unawaited(HapticFeedback.mediumImpact());
    setState(() => _revealed = true);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final feasible = store.feasibleMatches;
    final best = feasible.isEmpty ? null : feasible.first;
    final searchedNoResult =
        store.matches.isNotEmpty && best == null && _revealed;

    return PageScaffold(
      title: 'Finding your ride',
      child: searchedNoResult
          ? WayvEmptyState(
              icon: Icons.route_outlined,
              title: 'No compatible rides yet',
              message:
                  '${store.rejectedMatches.length} drivers checked. The most common reason: '
                  '${_topReason(store.rejectedMatches)}. Try a wider pickup window.',
              actionLabel: 'Edit commute',
              onAction: () async => Navigator.of(context).pop(),
            )
          : Stack(
              children: [
                Positioned.fill(
                  child: AnimatedBuilder(
                    animation: _c,
                    builder: (context, _) => _scene(store, feasible, _c.value),
                  ),
                ),
                Positioned(
                  left: WayvSpace.page,
                  right: WayvSpace.page,
                  top: WayvSpace.sm,
                  child: AnimatedBuilder(
                    animation: _c,
                    builder: (context, _) => _status(store, _c.value),
                  ),
                ),
                if (!_revealed)
                  Positioned(
                    left: WayvSpace.page,
                    right: WayvSpace.page,
                    bottom: MediaQuery.paddingOf(context).bottom + WayvSpace.xl,
                    child: AnimatedBuilder(
                      animation: _c,
                      builder: (context, _) => CharacterSays(
                        look: Avatar.lookFor(store.me),
                        pose: _c.value < 0.62 ? ToyPose.think : ToyPose.cheer,
                        height: 120,
                        text: _c.value < 0.3
                            ? 'Who else is going my way?'
                            : (_c.value < 0.62
                                  ? 'Ooh, these routes overlap...'
                                  : 'Found one!'),
                      ),
                    ),
                  ),
                if (_revealed && best != null)
                  const Positioned(
                    top: 70,
                    right: 18,
                    child: ComicBurst('MATCHED!', size: 132),
                  ),
                if (best != null)
                  AnimatedPositioned(
                    duration: WayvMotion.of(context, WayvMotion.slow),
                    curve: WayvMotion.emphasized,
                    left: WayvSpace.md,
                    right: WayvSpace.md,
                    bottom: _revealed
                        ? MediaQuery.paddingOf(context).bottom + WayvSpace.md
                        : -420,
                    child: _RevealCard(
                      store: store,
                      best: best,
                      total: feasible.length,
                    ),
                  ),
              ],
            ),
    );
  }

  String _topReason(List<MatchResult> rejected) {
    final counts = <RejectionReason, int>{};
    for (final m in rejected) {
      for (final r in m.rejections) {
        counts[r] = (counts[r] ?? 0) + 1;
      }
    }
    if (counts.isEmpty) return 'no drivers nearby';
    final top = counts.entries.reduce((a, b) => a.value >= b.value ? a : b).key;
    return top.label.toLowerCase();
  }

  Widget _status(AppStore store, double t) {
    final phase = t < 0.3 ? 0 : (t < 0.65 ? 1 : 2);
    final text = switch (phase) {
      0 => 'Scanning ${store.candidatesScanned} drivers near your route',
      1 => 'Comparing routes, timing and detours',
      _ => 'Forming your shared ride',
    };
    return GlassPanel(
      padding: const EdgeInsets.symmetric(
        horizontal: WayvSpace.md,
        vertical: WayvSpace.sm,
      ),
      child: Row(
        children: [
          SizedBox.square(
            dimension: 18,
            child: _revealed
                ? const Icon(
                    Icons.check_circle_rounded,
                    size: 18,
                    color: WayvColors.limeInk,
                  )
                : const CircularProgressIndicator(strokeWidth: 2),
          ),
          const SizedBox(width: WayvSpace.sm),
          Expanded(
            child: AnimatedSwitcher(
              duration: WayvMotion.fast,
              child: Text(
                _revealed
                    ? 'Match found in ${store.lastSearch.inMilliseconds} ms'
                    : text,
                key: ValueKey(_revealed ? 'done' : phase),
                style: WayvText.bodyStrong,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _scene(AppStore store, List<MatchResult> feasible, double t) {
    double seg(double a, double b) =>
        Curves.easeInOutCubic.transform(((t - a) / (b - a)).clamp(0, 1));
    final scan = seg(0, 0.3);
    final converge = seg(0.25, 0.7);
    final merge = seg(0.62, 1);
    final me = store.commute;
    final dots = [
      for (final o in store.offers) o.origin,
      for (final r in store.otherRiders) r.pickup,
    ];

    const palette = [WayvColors.pink, WayvColors.purple, WayvColors.orange];
    final contenders = feasible.take(3).toList();
    final best = contenders.isEmpty ? null : contenders.first;
    final bestRoute = best?.plan?.waypoints;
    final carAt = bestRoute == null ? null : pointAlong(bestRoute, merge);

    return RouteCanvas(
      streetMap: store.useStreetMap,
      padding: const EdgeInsets.fromLTRB(20, 80, 20, 260),
      dots: dots,
      dotOpacity: 0.15 + 0.5 * scan * (1 - merge * 0.7),
      layers: [
        // Independent routes of the top candidates, converging.
        for (var i = 0; i < contenders.length; i++)
          RouteLayer(
            [contenders[i].offer.origin, contenders[i].offer.destination],
            color: palette[i % palette.length].withValues(
              alpha: (1 - merge) * 0.9,
            ),
            width: 3,
            progress: converge,
          ),
        // My own trip.
        RouteLayer(
          [me.pickup.point, me.drop.point],
          color: WayvColors.lime.withValues(alpha: 0.9),
          width: 3,
          dashed: true,
          progress: converge,
        ),
        // The shared route.
        if (bestRoute != null)
          RouteLayer(
            bestRoute,
            color: WayvColors.cyan,
            width: 5,
            glow: true,
            progress: merge,
          ),
      ],
      markers: [
        MapMarker(
          me.pickup.point,
          color: WayvColors.lime,
          size: 9,
          pulse: t < 0.62 ? (t * 3) % 1 : null,
          label: merge > 0.9 ? 'You' : null,
        ),
        MapMarker(
          me.drop.point,
          color: WayvColors.cyan,
          size: 11,
          icon: Icons.school_rounded,
        ),
        if (best != null && merge > 0)
          for (final s in best.plan!.stops.where(
            (s) => s.kind == StopKind.pickup,
          ))
            MapMarker(s.point, color: WayvColors.lime, size: 6),
        if (carAt != null && merge > 0)
          MapMarker(
            carAt,
            color: WayvColors.cyan,
            size: 12,
            icon: best!.offer.vehicle == VehicleType.bike
                ? Icons.two_wheeler_rounded
                : Icons.directions_car_rounded,
          ),
      ],
    );
  }
}

class _RevealCard extends StatelessWidget {
  final AppStore store;
  final MatchResult best;
  final int total;
  const _RevealCard({
    required this.store,
    required this.best,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final driver = store.personFor(best.offer.userId);
    final fare = const FareCalculator().split(
      RideGroup(best.plan!, [best], const []),
      const TripCosts(fuelPricePerLitre: petrolPricePerLitre, parking: 30),
    );
    final myShare = fare.shares.firstWhere((s) => !s.isDriver).totalRupees;
    final commuters = best.plan!.riders.length + 1;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        WayvCard(
          raised: true,
          highlighted: true,
          padding: const EdgeInsets.all(WayvSpace.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ScoreRing(
                    value: best.score,
                    label: 'Match',
                    size: 84,
                    stroke: 7,
                  ),
                  const SizedBox(width: WayvSpace.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${driver.firstName} · ${driver.vehicle}',
                          style: WayvText.heading,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '$commuters commuters in this ride',
                          style: WayvText.secondary,
                        ),
                        const SizedBox(height: WayvSpace.xs),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            if (best.isRecurring)
                              const WayvPill(
                                'Recurring',
                                icon: Icons.repeat_rounded,
                                tone: PillTone.cyan,
                              ),
                            WayvPill(
                              '${percent(best.offer.reliability)} reliable',
                              icon: Icons.verified_user_rounded,
                              tone: PillTone.lime,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: WayvSpace.md),
              Row(
                children: [
                  _fact('Route overlap', percent(best.routeOverlap)),
                  _fact('Detour', '+${minutes(best.addedDetour)}'),
                  _fact('Arrive', hhmm(best.plan!.arrival)),
                  _fact('Your share', '₹$myShare'),
                ],
              ),
              const SizedBox(height: WayvSpace.lg),
              WayvButton(
                label: 'See all $total matches',
                onPressed: () async => Navigator.of(
                  context,
                ).pushReplacement(fadeRoute(const MatchResultsScreen())),
              ),
            ],
          ),
        ),
        Positioned(
          left: 8,
          top: -78,
          child: ToyCar(
            riders: [Avatar.lookFor(driver), Avatar.lookFor(store.me)],
            bike: best.offer.vehicle == VehicleType.bike,
            width: 132,
          ),
        ),
      ],
    );
  }

  Widget _fact(String label, String value) => Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: WayvText.numberM, maxLines: 1),
        const SizedBox(height: 2),
        Text(
          label,
          style: WayvText.caption.copyWith(fontSize: 11),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    ),
  );
}
