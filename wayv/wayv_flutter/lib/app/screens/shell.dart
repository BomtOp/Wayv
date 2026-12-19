import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wayv_matching/wayv_matching.dart';
import 'package:wayv_theme/wayv_theme.dart';

import '../data/seed.dart';
import '../data/store.dart';
import '../widgets/common.dart';
import '../widgets/route_canvas.dart';
import 'commute_setup.dart';
import 'home.dart';
import 'matching.dart';
import 'profile.dart';
import 'ride.dart';
import 'wallet.dart';

final shellKey = GlobalKey<WayvTabShellState>();

/// Home, Explore, Rides, Wallet, Profile.
class AppShell extends StatelessWidget {
  final int initialTab;
  const AppShell({super.key, this.initialTab = 0});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WayvTabShell(
        key: shellKey,
        initialIndex: initialTab,
        tabs: [
          WayvTab(
            label: 'Home',
            icon: Icons.home_outlined,
            activeIcon: Icons.home_rounded,
            builder: (_) => const HomeTab(),
          ),
          WayvTab(
            label: 'Explore',
            icon: Icons.explore_outlined,
            activeIcon: Icons.explore_rounded,
            builder: (_) => const ExploreTab(),
          ),
          WayvTab(
            label: 'Rides',
            icon: Icons.directions_car_outlined,
            activeIcon: Icons.directions_car_rounded,
            builder: (_) => const RidesTab(),
          ),
          WayvTab(
            label: 'Wallet',
            icon: Icons.account_balance_wallet_outlined,
            activeIcon: Icons.account_balance_wallet_rounded,
            builder: (_) => const WalletTab(),
          ),
          WayvTab(
            label: 'Profile',
            icon: Icons.person_outline_rounded,
            activeIcon: Icons.person_rounded,
            builder: (_) => const ProfileTab(),
          ),
        ],
      ),
    );
  }
}

/// Explore: the corridor map with commuter density and a one-tap search.
class ExploreTab extends StatelessWidget {
  const ExploreTab({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final c = store.commute;
    final carDrivers = store.offers
        .where((o) => o.vehicle == VehicleType.car)
        .length;
    final bikeDrivers = store.offers.length - carDrivers;
    return Stack(
      children: [
        Positioned.fill(
          child: RouteCanvas(
            streetMap: store.useStreetMap,
            interactive: true,
            onTapGeo: (pt) {
              store.updateCommute((c) {
                c.pickup = Place(
                  'pin_${pt.lat.toStringAsFixed(4)}_${pt.lng.toStringAsFixed(4)}',
                  'Pinned pickup (${pt.lat.toStringAsFixed(3)}, ${pt.lng.toStringAsFixed(3)})',
                  'Hyderabad Pin',
                  pt,
                );
              });
            },
            padding: EdgeInsets.fromLTRB(
              20,
              MediaQuery.paddingOf(context).top + 90,
              20,
              330,
            ),
            dots: [
              for (final o in store.offers) o.origin,
              for (final r in store.otherRiders) r.pickup,
            ],
            dotOpacity: 0.55,
            layers: [
              RouteLayer(
                store.roadGeometryFor([c.pickup.point, c.drop.point]),
                color: WayvColors.lime,
                dashed: true,
                width: 3,
              ),
            ],
            markers: [
              if (store.currentGpsPoint != null)
                MapMarker(
                  store.currentGpsPoint!,
                  color: WayvColors.pink,
                  size: 8,
                  pulse: 0.5,
                  label: 'GPS',
                ),
              MapMarker(
                c.pickup.point,
                color: WayvColors.lime,
                size: 9,
                label: c.pickup.area,
              ),
              MapMarker(
                c.drop.point,
                color: WayvColors.cyan,
                size: 12,
                icon: Icons.school_rounded,
                label: 'HITEC City',
              ),
            ],
          ),
        ),
        Positioned(
          left: WayvSpace.page,
          right: WayvSpace.page,
          top: MediaQuery.paddingOf(context).top + WayvSpace.md,
          child: GlassPanel(
            child: Row(
              children: [
                const Icon(
                  Icons.search_rounded,
                  color: WayvColors.textSecondary,
                ),
                const SizedBox(width: WayvSpace.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${c.pickup.area} → ${c.drop.area}',
                        style: WayvText.bodyStrong,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        '${c.earliest.format(context)}–${c.latest.format(context)} · ${c.recurring ? 'Recurring' : 'One-time'}',
                        style: WayvText.caption,
                      ),
                    ],
                  ),
                ),
                IconButtonFlat(
                  icon: Icons.my_location_rounded,
                  label: 'Use my GPS',
                  onTap: () => _locateMe(context, store),
                ),
                IconButtonFlat(
                  icon: Icons.tune_rounded,
                  label: 'Edit commute',
                  onTap: () => Navigator.of(
                    context,
                  ).push(fadeRoute(const CommuteSetupScreen())),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          left: WayvSpace.md,
          right: WayvSpace.md,
          bottom:
              wayvTabBarHeight +
              MediaQuery.paddingOf(context).bottom +
              WayvSpace.xs,
          child: WayvCard(
            raised: true,
            padding: const EdgeInsets.all(WayvSpace.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Hyderabad · HITEC Corridor',
                        style: WayvText.heading,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: WayvSpace.xs),
                    GestureDetector(
                      onTap: store.toggleStreetMap,
                      child: WayvPill(
                        store.useStreetMap ? 'Street Map' : 'Comic Map',
                        icon: store.useStreetMap
                            ? Icons.map_rounded
                            : Icons.auto_awesome_mosaic_rounded,
                        tone: PillTone.cyan,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: WayvSpace.md),
                Row(
                  children: [
                    _count(
                      '$carDrivers',
                      'car drivers',
                      Icons.directions_car_rounded,
                    ),
                    _count(
                      '$bikeDrivers',
                      'bike riders',
                      Icons.two_wheeler_rounded,
                    ),
                    _count(
                      '${store.otherRiders.length}',
                      'looking',
                      Icons.person_search_rounded,
                    ),
                  ],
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
                      if (!context.mounted) return;
                      Navigator.of(
                        context,
                      ).push(fadeRoute(const MatchingScreen()));
                    }
                  },
                ),
                if (store.isDriver) ...[
                  const SizedBox(height: WayvSpace.xs),
                  WayvButton(
                    label: 'Edit my ride offer',
                    icon: Icons.tune_rounded,
                    variant: WayvButtonVariant.secondary,
                    compact: true,
                    onPressed: () async =>
                        _showDriverOfferSheet(context, store),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _locateMe(BuildContext context, AppStore store) async {
    try {
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.always ||
          perm == LocationPermission.whileInUse) {
        final pos = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.medium,
            timeLimit: Duration(seconds: 6),
          ),
        );
        store.setCurrentGpsPoint(GeoPoint(pos.latitude, pos.longitude));
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Pickup snapped to your live GPS location'),
          ),
        );
        return;
      }
    } catch (_) {}
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Enable location permission to snap pickup to your GPS'),
      ),
    );
  }

  void _showDriverOfferSheet(BuildContext context, AppStore store) {
    var origin = store.commute.pickup;
    final drop = store.commute.drop;
    var seats = 3;
    var maxDetour = 9;
    var vehicle = store.commute.vehicle;
    final womenOnly = store.commute.womenOnly;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              WayvSpace.page,
              0,
              WayvSpace.page,
              WayvSpace.lg,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Publish your ride offer', style: WayvText.heading),
                const SizedBox(height: 4),
                Text(
                  'Hyderabad corridor · riders on your route match automatically.',
                  style: WayvText.caption,
                ),
                const SizedBox(height: WayvSpace.md),
                DropdownButtonFormField<Place>(
                  initialValue: origin,
                  decoration: const InputDecoration(labelText: 'Starting area'),
                  items: [
                    for (final p in places.where((p) => p.id != 'campus'))
                      DropdownMenuItem(value: p, child: Text(p.name)),
                  ],
                  onChanged: (p) {
                    if (p != null) setSheet(() => origin = p);
                  },
                ),
                const SizedBox(height: WayvSpace.sm),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Available seats',
                        style: WayvText.bodyStrong,
                      ),
                    ),
                    Text('$seats', style: WayvText.numberM),
                  ],
                ),
                Slider(
                  value: seats.toDouble(),
                  min: 1,
                  max: 4,
                  divisions: 3,
                  onChanged: (v) => setSheet(() => seats = v.round()),
                ),
                Row(
                  children: [
                    Expanded(
                      child: Text('Max detour', style: WayvText.bodyStrong),
                    ),
                    Text('$maxDetour min', style: WayvText.numberM),
                  ],
                ),
                Slider(
                  value: maxDetour.toDouble(),
                  min: 4,
                  max: 15,
                  divisions: 11,
                  onChanged: (v) => setSheet(() => maxDetour = v.round()),
                ),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Bike pool instead of car',
                        style: WayvText.body,
                      ),
                    ),
                    Switch(
                      value: vehicle == VehicleType.bike,
                      onChanged: (v) => setSheet(() {
                        vehicle = v ? VehicleType.bike : VehicleType.car;
                        if (v) seats = 1;
                      }),
                    ),
                  ],
                ),
                const SizedBox(height: WayvSpace.md),
                WayvButton(
                  label: 'Save & publish offer',
                  icon: Icons.check_rounded,
                  onPressed: () async {
                    await store.publishMyOffer(
                      origin: origin,
                      drop: drop,
                      departure: store.commute.earliest,
                      seats: seats,
                      vehicle: vehicle,
                      maxDetourMin: maxDetour,
                      womenOnly: womenOnly,
                      days: store.commute.days,
                    );
                    if (ctx.mounted) Navigator.of(ctx).pop();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _count(String v, String l, IconData i) => Expanded(
    child: Row(
      children: [
        Icon(i, size: 18, color: WayvColors.cyanInk),
        const SizedBox(width: 6),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(v, style: WayvText.numberM),
              Text(
                l,
                style: WayvText.caption.copyWith(fontSize: 11),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

/// Rides: the active ride, the recurring group and past rides.
class RidesTab extends StatelessWidget {
  const RidesTab({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final top = MediaQuery.paddingOf(context).top;
    if (store.hasRide) {
      return Column(
        children: [
          SizedBox(height: top + WayvSpace.md),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: WayvSpace.page),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    store.isDriver
                        ? 'Your ride today'
                        : 'Today, ${hhmm(store.group!.plan.offer.departure)}',
                    style: WayvText.title,
                  ),
                ),
                if (store.group!.plan.offer.recurringDays.isNotEmpty)
                  const WayvPill(
                    'Recurring Mon–Fri',
                    icon: Icons.repeat_rounded,
                    tone: PillTone.cyan,
                  ),
              ],
            ),
          ),
          const SizedBox(height: WayvSpace.sm),
          const Expanded(child: RideBody()),
        ],
      );
    }
    return ListView(
      padding: EdgeInsets.fromLTRB(
        WayvSpace.page,
        top + WayvSpace.lg,
        WayvSpace.page,
        wayvTabBarHeight + WayvSpace.xl,
      ),
      children: [
        Text('RIDES', style: WayvText.displayM),
        const SizedBox(height: WayvSpace.lg),
        SizedBox(
          height: 260,
          child: WayvEmptyState(
            icon: Icons.directions_car_outlined,
            title: 'No ride booked for tomorrow',
            message: store.isDriver
                ? 'Fill your seats and riders on your route join automatically.'
                : 'Your commute is saved. One tap finds compatible rides.',
            actionLabel: store.isDriver ? 'Fill my seats' : 'Find my ride',
            onAction: () async {
              if (store.isDriver) {
                await store.formMyGroup();
              } else {
                Navigator.of(context).push(fadeRoute(const MatchingScreen()));
              }
            },
          ),
        ),
        const SectionHeader('Recurring commute group'),
        WayvCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.repeat_rounded, color: WayvColors.cyanInk),
                  const SizedBox(width: WayvSpace.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Mon–Fri · ${store.commute.pickup.area} → ${store.commute.drop.area}',
                          style: WayvText.bodyStrong,
                        ),
                        Text(
                          'Primary: Asha Menon · Backup: Kabir Shah',
                          style: WayvText.caption,
                        ),
                      ],
                    ),
                  ),
                  const WayvPill('Protected', tone: PillTone.lime),
                ],
              ),
              const SizedBox(height: WayvSpace.sm),
              WayvButton(
                label: 'Find fallback ride for tomorrow',
                icon: Icons.sync_rounded,
                variant: WayvButtonVariant.secondary,
                compact: true,
                onPressed: () async {
                  Navigator.of(context).push(fadeRoute(const MatchingScreen()));
                },
              ),
            ],
          ),
        ),
        const SectionHeader('Past rides'),
        WayvCard(
          padding: const EdgeInsets.symmetric(
            horizontal: WayvSpace.md,
            vertical: WayvSpace.xxs,
          ),
          child: Column(
            children: [
              for (final (d, who, f) in const [
                ('Thu 18 Dec', 'Asha Menon', 58),
                ('Wed 17 Dec', 'Kabir Shah', 63),
                ('Tue 16 Dec', 'Asha Menon', 0),
              ]) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: WayvSpace.sm),
                  child: Row(
                    children: [
                      Icon(
                        f == 0
                            ? Icons.event_busy_rounded
                            : Icons.check_circle_outline_rounded,
                        size: 20,
                        color: f == 0 ? WayvColors.textMuted : WayvColors.lime,
                      ),
                      const SizedBox(width: WayvSpace.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(d, style: WayvText.bodyStrong),
                            Text(
                              f == 0
                                  ? 'Cancelled by driver · backup found'
                                  : 'with $who',
                              style: WayvText.caption,
                            ),
                          ],
                        ),
                      ),
                      Text(f == 0 ? '—' : '₹$f', style: WayvText.numberS),
                    ],
                  ),
                ),
                if (d != 'Tue 16 Dec') const Divider(),
              ],
            ],
          ),
        ),
        const SizedBox(height: WayvSpace.xs),
        Text('Past rides are demo history.', style: WayvText.caption),
      ],
    );
  }
}
