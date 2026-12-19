import 'package:material_ui/material_ui.dart';
import 'package:wayv_matching/wayv_matching.dart';
import 'package:wayv_theme/wayv_theme.dart';

import '../data/seed.dart';
import '../data/store.dart';
import '../widgets/common.dart';
import '../widgets/route_canvas.dart';
import 'ride.dart';

enum _Sort { best, earliest, shortestDetour }

/// Ranked matches, each with the numbers behind its score. Rejected drivers
/// are listed with their reasons so the ranking is never a black box.
class MatchResultsScreen extends StatefulWidget {
  const MatchResultsScreen({super.key});
  @override
  State<MatchResultsScreen> createState() => _MatchResultsScreenState();
}

class _MatchResultsScreenState extends State<MatchResultsScreen> {
  _Sort _sort = _Sort.best;
  bool _showRejected = false;

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final list = [...store.feasibleMatches];
    switch (_sort) {
      case _Sort.best:
        break;
      case _Sort.earliest:
        list.sort((a, b) => a.pickupEta!.compareTo(b.pickupEta!));
      case _Sort.shortestDetour:
        list.sort((a, b) => a.addedDetour.compareTo(b.addedDetour));
    }
    final rejected = store.rejectedMatches;

    return PageScaffold(
      title: '${list.length} rides for you',
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          WayvSpace.page,
          WayvSpace.xs,
          WayvSpace.page,
          WayvSpace.xxxl,
        ),
        children: [
          Text(
            '${store.commute.pickup.area} → ${store.commute.drop.area} · '
            '${store.commute.earliest.format(context)}–${store.commute.latest.format(context)}',
            style: WayvText.secondary,
          ),
          const SizedBox(height: WayvSpace.md),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final s in _Sort.values) ...[
                  ChoiceChip(
                    label: Text(switch (s) {
                      _Sort.best => 'Best match',
                      _Sort.earliest => 'Earliest pickup',
                      _Sort.shortestDetour => 'Shortest detour',
                    }),
                    selected: _sort == s,
                    onSelected: (_) => setState(() => _sort = s),
                    selectedColor: WayvColors.cyanSoft,
                    backgroundColor: WayvColors.card,
                    side: BorderSide(
                      color: WayvColors.ink,
                      width: _sort == s ? WayvStroke.regular : WayvStroke.thin,
                    ),
                    labelStyle: WayvText.caption.copyWith(
                      color: WayvColors.ink,
                      fontSize: 13.5,
                    ),
                    showCheckmark: false,
                    shape: const StadiumBorder(),
                  ),
                  const SizedBox(width: WayvSpace.xs),
                ],
              ],
            ),
          ),
          const SizedBox(height: WayvSpace.md),
          if (list.isEmpty)
            const SizedBox(
              height: 300,
              child: WayvEmptyState(
                icon: Icons.route_outlined,
                title: 'No rides fit yet',
                message: 'Widen your pickup window or allow a longer walk.',
              ),
            ),
          for (var i = 0; i < list.length; i++) ...[
            _MatchCard(
              match: list[i],
              recommended: _sort == _Sort.best && i == 0,
            ),
            const SizedBox(height: WayvSpace.sm),
          ],
          if (rejected.isNotEmpty) ...[
            const SizedBox(height: WayvSpace.sm),
            WayvCard(
              onTap: () => setState(() => _showRejected = !_showRejected),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.filter_alt_off_rounded,
                        size: 18,
                        color: WayvColors.textSecondary,
                      ),
                      const SizedBox(width: WayvSpace.xs),
                      Expanded(
                        child: Text(
                          '${rejected.length} drivers ruled out',
                          style: WayvText.bodyStrong,
                        ),
                      ),
                      Icon(
                        _showRejected
                            ? Icons.expand_less_rounded
                            : Icons.expand_more_rounded,
                        color: WayvColors.textMuted,
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Hard rules are checked before any score.',
                    style: WayvText.caption,
                  ),
                  if (_showRejected) ...[
                    const SizedBox(height: WayvSpace.sm),
                    for (final m in rejected.take(12))
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                m.offer.name,
                                style: WayvText.body,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: WayvSpace.sm),
                            Flexible(
                              child: Text(
                                m.rejections.first.label,
                                style: WayvText.caption,
                                textAlign: TextAlign.right,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _MatchCard extends StatelessWidget {
  final MatchResult match;
  final bool recommended;
  const _MatchCard({required this.match, required this.recommended});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final driver = store.personFor(match.offer.userId);
    return WayvCard(
      highlighted: recommended,
      onTap: () {
        store.select(match);
        Navigator.of(context).push(fadeRoute(const MatchDetailScreen()));
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (recommended || match.communityMatch) ...[
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                if (recommended)
                  const WayvPill(
                    'Recommended',
                    icon: Icons.auto_awesome_rounded,
                    tone: PillTone.cyan,
                  ),
                if (match.communityMatch)
                  const WayvPill(
                    'Same campus',
                    icon: Icons.verified_rounded,
                    tone: PillTone.lime,
                  ),
              ],
            ),
            const SizedBox(height: WayvSpace.sm),
          ],
          Row(
            children: [
              Avatar(driver, size: 44),
              const SizedBox(width: WayvSpace.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      driver.name,
                      style: WayvText.bodyStrong,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${driver.vehicle ?? 'Vehicle'} · ★ ${(driver.ratingTenths / 10).toStringAsFixed(1)}',
                      style: WayvText.caption,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              ScoreRing(
                value: match.score,
                label: 'match',
                size: 58,
                stroke: 5,
              ),
            ],
          ),
          const SizedBox(height: WayvSpace.md),
          Row(
            children: [
              _chip(Icons.schedule_rounded, 'Pickup ${hhmm(match.pickupEta!)}'),
              _chip(Icons.alt_route_rounded, '+${minutes(match.addedDetour)}'),
              _chip(
                match.walkMeters > 0
                    ? Icons.directions_walk_rounded
                    : Icons.home_rounded,
                match.walkMeters > 0 ? '${match.walkMeters.round()} m' : 'Door',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _chip(IconData i, String t) => Expanded(
    child: Row(
      children: [
        Icon(i, size: 15, color: WayvColors.textSecondary),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            t,
            style: WayvText.numberS.copyWith(fontWeight: FontWeight.w500),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    ),
  );
}

/// One match in full: route, score breakdown, reasons, trust profile, fare.
class MatchDetailScreen extends StatelessWidget {
  const MatchDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final m = store.selected!;
    final driver = store.personFor(m.offer.userId);
    final plan = m.plan!;
    final fare = const FareCalculator().split(
      RideGroup(plan, [m], const []),
      const TripCosts(fuelPricePerLitre: petrolPricePerLitre, parking: 30),
    );
    final mine = fare.shares.firstWhere((s) => !s.isDriver);
    final pickup = plan.stops.firstWhere(
      (s) => s.riderId == m.rider.id && s.kind == StopKind.pickup,
    );
    final w = store.engine.weights;

    return PageScaffold(
      title: 'Ride with ${driver.firstName}',
      bottom: WayvButton(
        label: 'Confirm ride · ₹${mine.totalRupees}',
        icon: Icons.check_rounded,
        onPressed: () async {
          await store.confirm(m);
          if (!context.mounted) return;
          Navigator.of(
            context,
          ).pushAndRemoveUntil(fadeRoute(const RideScreen()), (r) => r.isFirst);
        },
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          WayvSpace.page,
          WayvSpace.xs,
          WayvSpace.page,
          WayvSpace.xxl,
        ),
        children: [
          Container(
            height: 210,
            margin: const EdgeInsets.only(right: 4, bottom: 4),
            decoration: BoxDecoration(
              borderRadius: WayvRadius.lgAll,
              border: Border.all(
                color: WayvColors.ink,
                width: WayvStroke.regular,
              ),
              boxShadow: WayvShadows.card,
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.all(
                Radius.circular(WayvRadius.lg - 2),
              ),
              child: ColoredBox(
                color: WayvColors.surface,
                child: RouteCanvas(
                  streetMap: store.useStreetMap,
                  interactive: true,
                  fit: [...plan.waypoints, m.rider.pickup],
                  padding: const EdgeInsets.all(28),
                  layers: [
                    RouteLayer(
                      store.roadGeometryFor(plan.waypoints),
                      width: 4.5,
                      glow: true,
                    ),
                    if (m.walkMeters > 0)
                      RouteLayer(
                        [m.rider.pickup, pickup.point],
                        color: WayvColors.lime,
                        dashed: true,
                        width: 2.5,
                      ),
                  ],
                  markers: [
                    MapMarker(
                      m.offer.origin,
                      color: WayvColors.textSecondary,
                      size: 6,
                    ),
                    MapMarker(
                      pickup.point,
                      color: WayvColors.lime,
                      size: 8,
                      label: 'Pickup ${hhmm(m.pickupEta!)}',
                    ),
                    MapMarker(
                      m.offer.destination,
                      color: WayvColors.cyan,
                      size: 11,
                      icon: Icons.school_rounded,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: WayvSpace.md),
          WayvCard(
            child: Row(
              children: [
                ScoreRing(
                  value: m.score,
                  label: 'Compatible',
                  size: 96,
                  stroke: 7,
                ),
                const SizedBox(width: WayvSpace.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Why this match', style: WayvText.heading),
                      const SizedBox(height: WayvSpace.xs),
                      for (final line in m.explanation.take(4))
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(top: 6),
                                child: Icon(
                                  Icons.circle,
                                  size: 5,
                                  color: WayvColors.cyanInk,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  line,
                                  style: WayvText.caption.copyWith(
                                    color: WayvColors.textPrimary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SectionHeader('Score breakdown'),
          WayvCard(
            child: Column(
              children: [
                ScoreBar(
                  label:
                      'Detour for driver · weight ${percent(w.detour / w.total)}',
                  value: m.detourScore,
                  valueText: '+${minutes(m.addedDetour)}',
                ),
                ScoreBar(
                  label: 'Time fit · weight ${percent(w.time / w.total)}',
                  value: m.timeScore,
                  valueText: hhmm(m.pickupEta!),
                ),
                ScoreBar(
                  label: 'Walk · weight ${percent(w.walk / w.total)}',
                  value: m.walkScore,
                  valueText: '${m.walkMeters.round()} m',
                ),
                ScoreBar(
                  label:
                      'Driver reliability · weight ${percent(w.reliability / w.total)}',
                  value: m.reliabilityScore,
                  valueText: percent(m.reliabilityScore),
                ),
                ScoreBar(
                  label:
                      'Route overlap · weight ${percent(w.overlap / w.total)}',
                  value: m.routeOverlap,
                  valueText: percent(m.routeOverlap),
                ),
                const SizedBox(height: WayvSpace.xs),
                Text(
                  store.routingSourceLabel,
                  style: WayvText.caption.copyWith(color: WayvColors.textMuted),
                ),
              ],
            ),
          ),
          const SectionHeader('Driver'),
          TrustCard(person: driver, reliability: m.offer.reliability),
          const SectionHeader('Fare estimate'),
          WayvCard(
            child: Column(
              children: [
                MetricRow(
                  label: 'Fuel',
                  detail:
                      '${fare.totalKm.toStringAsFixed(1)} km · ${fare.litres.toStringAsFixed(2)} l · $fuelPriceLabel',
                  value: '₹${fare.fuelRupees}',
                ),
                MetricRow(
                  label: 'Parking at campus',
                  value: '₹${fare.parkingRupees}',
                ),
                MetricRow(
                  label: '${driver.firstName}\'s own share',
                  value: '₹${fare.driverShare.totalRupees}',
                  valueColor: WayvColors.textSecondary,
                ),
                const Divider(),
                MetricRow(
                  label: 'You pay',
                  detail: mine.detourRupees > 0
                      ? 'Includes ₹${mine.detourRupees} for your detour'
                      : 'No detour charge',
                  value: '₹${mine.totalRupees}',
                  emphasize: true,
                  valueColor: WayvColors.cyanInk,
                ),
                const SizedBox(height: WayvSpace.xs),
                Text(
                  'Cost-sharing only: the driver never earns from the ride. Final split updates when others join.',
                  style: WayvText.caption,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Verification and reliability at a glance.
class TrustCard extends StatelessWidget {
  final Person person;
  final double reliability;
  const TrustCard({super.key, required this.person, required this.reliability});

  @override
  Widget build(BuildContext context) {
    return WayvCard(
      child: Column(
        children: [
          Row(
            children: [
              Avatar(person, size: 52),
              const SizedBox(width: WayvSpace.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(person.name, style: WayvText.heading),
                    Text(person.headline, style: WayvText.caption),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: WayvSpace.md),
          Row(
            children: [
              _stat(percent(reliability), 'Reliability'),
              _stat(
                '★ ${(person.ratingTenths / 10).toStringAsFixed(1)}',
                'Rating',
              ),
              _stat('${person.ridesShared}', 'Rides shared'),
            ],
          ),
          const SizedBox(height: WayvSpace.md),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              if (person.verified)
                const WayvPill(
                  'Campus verified',
                  icon: Icons.verified_rounded,
                  tone: PillTone.lime,
                ),
              const WayvPill(
                'Phone verified',
                icon: Icons.phone_iphone_rounded,
                tone: PillTone.cyan,
              ),
              if (person.vehicle != null)
                const WayvPill(
                  'Licence + RC checked (demo)',
                  icon: Icons.badge_rounded,
                ),
              if (person.plate != null)
                WayvPill(person.plate!, icon: Icons.directions_car_rounded),
            ],
          ),
        ],
      ),
    );
  }

  Widget _stat(String v, String l) => Expanded(
    child: Column(
      children: [
        Text(v, style: WayvText.numberM),
        const SizedBox(height: 2),
        Text(l, style: WayvText.caption),
      ],
    ),
  );
}
