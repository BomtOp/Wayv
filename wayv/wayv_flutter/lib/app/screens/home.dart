import 'package:material_ui/material_ui.dart';
import 'package:wayv_matching/wayv_matching.dart';
import 'package:wayv_theme/wayv_theme.dart';

import '../data/store.dart';
import '../widgets/common.dart';
import 'matching.dart';
import 'profile.dart';
import 'shell.dart';

/// Personal commute dashboard.
class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final me = store.me;
    final c = store.commute;
    final top = MediaQuery.paddingOf(context).top;

    return ListView(
      padding: EdgeInsets.fromLTRB(
        WayvSpace.page,
        top + WayvSpace.md,
        WayvSpace.page,
        wayvTabBarHeight + WayvSpace.xl,
      ),
      children: [
        Row(
          children: [
            Avatar(me, size: 40),
            const SizedBox(width: WayvSpace.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Good morning', style: WayvText.caption),
                  Text(me.firstName, style: WayvText.bodyStrong),
                ],
              ),
            ),
            IconButtonFlat(
              icon: Icons.notifications_none_rounded,
              label: 'Notifications',
              badge: store.unread,
              onTap: () => Navigator.of(
                context,
              ).push(fadeRoute(const NotificationsScreen())),
            ),
          ],
        ),
        const SizedBox(height: WayvSpace.md),
        WayvCard(
          color: WayvColors.lime,
          padding: EdgeInsets.zero,
          child: SizedBox(
            height: 168,
            child: Stack(
              children: [
                const Positioned.fill(
                  child: ClipRRect(
                    borderRadius: WayvRadius.lgAll,
                    child: CustomPaint(
                      painter: HalftonePainter(
                        color: Color(0x33FF9330),
                        focus: Alignment.bottomRight,
                      ),
                    ),
                  ),
                ),
                const Positioned(
                  right: 112,
                  top: 12,
                  child: Doodle(DoodleKind.spark, size: 26),
                ),
                const Positioned(
                  left: 16,
                  bottom: 14,
                  child: Doodle(
                    DoodleKind.squiggle,
                    color: WayvColors.pink,
                    size: 46,
                  ),
                ),
                Positioned(
                  left: WayvSpace.md,
                  top: WayvSpace.md,
                  right: 128,
                  child: ComicTitle(
                    store.hasRide
                        ? 'Your ${hhmm(store.group!.plan.offer.departure)} ride is lined up!'
                        : (store.isDriver
                              ? 'Your seats can fill themselves'
                              : 'Where are we heading today?'),
                    fill: WayvColors.card,
                    style: WayvText.displayM.copyWith(fontSize: 34),
                  ),
                ),
                Positioned(
                  right: 10,
                  bottom: 4,
                  child: ToyFigure(
                    look: Avatar.lookFor(me),
                    pose: store.hasRide ? ToyPose.cheer : ToyPose.wave,
                    height: 150,
                    flip: true,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: WayvSpace.md),
        _NextRideCard(store: store),
        const SizedBox(height: WayvSpace.md),
        Row(
          children: [
            Expanded(
              child: StatTile(
                icon: Icons.local_fire_department_rounded,
                tint: WayvColors.warning,
                value: '${store.streakDays} days',
                label: 'Streak',
              ),
            ),
            const SizedBox(width: WayvSpace.xs),
            Expanded(
              child: StatTile(
                icon: Icons.savings_rounded,
                tint: WayvColors.lime,
                value: RollingNumber.rupees(store.savedRupees),
                label: 'Saved',
              ),
            ),
            const SizedBox(width: WayvSpace.xs),
            Expanded(
              child: StatTile(
                icon: Icons.eco_rounded,
                tint: WayvColors.cyan,
                value: '${store.co2SavedKg.round()} kg',
                label: 'CO₂ avoided',
              ),
            ),
          ],
        ),
        SectionHeader(
          'This week\'s challenge',
          actionLabel: 'Rewards',
          onAction: () =>
              Navigator.of(context).push(fadeRoute(const RewardsScreen())),
        ),
        WayvCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: WayvColors.limeSoft,
                      shape: BoxShape.circle,
                      border: Border.all(color: WayvColors.ink, width: 2),
                    ),
                    child: const Icon(
                      Icons.flag_rounded,
                      color: WayvColors.limeInk,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: WayvSpace.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Share 5 rides this week',
                          style: WayvText.bodyStrong,
                        ),
                        Text(
                          '+200 points · Northfield vs Studio 4',
                          style: WayvText.caption,
                        ),
                      ],
                    ),
                  ),
                  Text('${store.ridesThisWeek}/5', style: WayvText.numberM),
                ],
              ),
              const SizedBox(height: WayvSpace.sm),
              ScoreBar(
                label: 'Progress',
                value: store.ridesThisWeek / 5,
                valueText: '${(store.ridesThisWeek / 5 * 100).round()}%',
              ),
            ],
          ),
        ),
        const SectionHeader('Recommended for you'),
        for (final rec in store.recommendations) ...[
          WayvCard(
            child: Row(
              children: [
                Avatar(store.personFor(rec.partnerUserId), size: 42),
                const SizedBox(width: WayvSpace.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(rec.partnerName, style: WayvText.bodyStrong),
                      Text(rec.reason, style: WayvText.caption, maxLines: 2),
                    ],
                  ),
                ),
                WayvPill('${percent(rec.score)} fit', tone: PillTone.cyan),
              ],
            ),
          ),
          const SizedBox(height: WayvSpace.xs),
        ],
        const SizedBox(height: WayvSpace.xs),
        Text(
          'Ranked from your ride history, reliability, and commute days.',
          style: WayvText.caption,
        ),
        const SectionHeader('Your commute'),
        WayvCard(
          child: RouteSummary(
            from: c.pickup.name,
            to: c.drop.name,
            fromDetail: c.earliest.format(context),
            toDetail: c.recurring ? '${c.days.length} days/wk' : 'One-time',
          ),
        ),
      ],
    );
  }
}

class _NextRideCard extends StatelessWidget {
  final AppStore store;
  const _NextRideCard({required this.store});

  @override
  Widget build(BuildContext context) {
    if (store.hasRide) {
      final g = store.group!;
      final d = store.driverPerson;
      final eta = store.isDriver
          ? g.plan.offer.departure
          : g.plan.etaFor(store.myMatch!.rider.id, StopKind.pickup)!;
      return WayvCard(
        highlighted: true,
        onTap: () => shellKey.currentState?.select(2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Avatar(d, size: 44),
                const SizedBox(width: WayvSpace.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        store.isDriver
                            ? 'You\'re driving'
                            : '${d.firstName} · ${d.vehicle}',
                        style: WayvText.bodyStrong,
                      ),
                      Text(
                        '${g.members.length + 1} in the car · ${store.stage.name}',
                        style: WayvText.caption,
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(hhmm(eta), style: WayvText.numberL),
                    Text(
                      store.isDriver ? 'departure' : 'pickup',
                      style: WayvText.caption,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      );
    }
    return WayvCard(
      raised: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RouteSummary(
            from: store.commute.pickup.area,
            to: store.commute.drop.name,
          ),
          const SizedBox(height: WayvSpace.lg),
          WayvButton(
            label: store.isDriver ? 'Fill my seats' : 'Find my ride',
            icon: Icons.auto_awesome_rounded,
            onPressed: () async {
              if (store.isDriver) {
                await store.formMyGroup();
                shellKey.currentState?.select(2);
              } else {
                Navigator.of(context).push(fadeRoute(const MatchingScreen()));
              }
            },
          ),
        ],
      ),
    );
  }
}
