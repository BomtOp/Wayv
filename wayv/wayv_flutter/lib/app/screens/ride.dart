import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wayv_matching/wayv_matching.dart';
import 'package:wayv_theme/wayv_theme.dart';

import '../data/seed.dart';
import '../data/store.dart';
import '../widgets/cast.dart';
import '../widgets/common.dart';
import '../widgets/route_canvas.dart';
import '../widgets/voice_command.dart';
import 'judge.dart';
import 'wallet.dart';

/// The active ride: live status, the people in the car, safety tools and
/// demo controls that drive the story on stage.
class RideScreen extends StatelessWidget {
  const RideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    if (!store.hasRide) {
      return const PageScaffold(
        child: WayvEmptyState(
          icon: Icons.directions_car_outlined,
          title: 'No active ride',
        ),
      );
    }
    return PageScaffold(
      title: store.isDriver
          ? 'Your ride today'
          : 'Ride with ${store.driverPerson.firstName}',
      child: const RideBody(),
    );
  }
}

/// Ride content, shared by the pushed screen and the Rides tab.
class RideBody extends StatelessWidget {
  const RideBody({super.key});

  double _carFraction(RideStage s) => switch (s) {
    RideStage.confirmed || RideStage.committed => 0.0,
    RideStage.approaching => 0.28,
    RideStage.started => 0.62,
    RideStage.completed => 1.0,
  };

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final g = store.group!;
    final plan = g.plan;
    final driver = store.driverPerson;
    final myPickup = store.isDriver
        ? null
        : plan.etaFor(store.myMatch!.rider.id, StopKind.pickup);
    final pickupStops = plan.stops
        .where((s) => s.kind == StopKind.pickup)
        .toList();

    return _RemoteBackupListener(
      store: store,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          WayvSpace.page,
          WayvSpace.xs,
          WayvSpace.page,
          wayvTabBarHeight + WayvSpace.xl,
        ),
        children: [
          Container(
            height: 220,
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
                child: TweenAnimationBuilder<double>(
                  tween: Tween(end: _carFraction(store.stage)),
                  duration: WayvMotion.of(
                    context,
                    const Duration(milliseconds: 1600),
                  ),
                  curve: Curves.easeInOutCubic,
                  builder: (context, f, _) => Stack(
                    children: [
                      Positioned.fill(
                        child: RouteCanvas(
                          streetMap: store.useStreetMap,
                          interactive: true,
                          fit: plan.waypoints,
                          padding: const EdgeInsets.all(28),
                          layers: [
                            RouteLayer(
                              store.roadGeometryFor(plan.waypoints),
                              color: WayvColors.lime,
                              width: 4.5,
                            ),
                            RouteLayer(
                              store.roadGeometryFor(plan.waypoints),
                              width: 4.5,
                              glow: true,
                              progress: f,
                            ),
                          ],
                          markers: [
                            for (final s in pickupStops)
                              MapMarker(
                                s.point,
                                color: WayvColors.lime,
                                size: 6,
                                label: s.riderId == store.myMatch?.rider.id
                                    ? 'You'
                                    : null,
                              ),
                            MapMarker(
                              plan.offer.destination,
                              color: WayvColors.cyan,
                              size: 11,
                              icon: Icons.school_rounded,
                            ),
                            MapMarker(
                              pointAlong(
                                store.roadGeometryFor(plan.waypoints),
                                f,
                              ),
                              color: WayvColors.cyan,
                              size: 12,
                              icon: Icons.directions_car_rounded,
                            ),
                          ],
                        ),
                      ),
                      const Positioned(
                        left: 12,
                        top: 12,
                        child: DemoTag('Simulated location'),
                      ),
                      Positioned(
                        right: 12,
                        top: 12,
                        child: GestureDetector(
                          onTap: store.toggleStreetMap,
                          child: WayvPill(
                            store.useStreetMap ? 'Street' : 'Comic',
                            icon: Icons.layers_rounded,
                            tone: PillTone.cyan,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: WayvSpace.md),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              ToyCar(
                riders: [
                  Avatar.lookFor(driver),
                  for (final m in g.members.take(2))
                    ToyLook.fromSeed(m.rider.name),
                ],
                width: 120,
                moving:
                    store.stage == RideStage.approaching ||
                    store.stage == RideStage.started,
              ),
              const SizedBox(width: WayvSpace.xs),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 30),
                  child: SpeechBubble(
                    tail: BubbleTail.left,
                    child: Text(
                      store.isDriver
                          ? switch (store.stage) {
                              RideStage.confirmed =>
                                'You: ${g.members.length} riders, leaving ${hhmm(plan.offer.departure)}. Confirm you\'re driving!',
                              RideStage.committed =>
                                '${g.members.isEmpty ? 'Riders' : g.members.first.rider.name.split(' ').first}: Thanks, see you at pickup!',
                              RideStage.approaching =>
                                'You: Heading to the first pickup.',
                              RideStage.started => 'Everyone: Off to campus!',
                              RideStage.completed =>
                                'Everyone: Same time tomorrow?',
                            }
                          : switch (store.stage) {
                              RideStage.confirmed =>
                                '${driver.firstName}: Leaving at ${hhmm(plan.offer.departure)}. Confirm so I know you\'re in!',
                              RideStage.committed =>
                                '${driver.firstName}: Great, see you soon!',
                              RideStage.approaching =>
                                '${driver.firstName}: On my way! Code is ${store.rideCode}.',
                              RideStage.started =>
                                '${driver.firstName}: Buckle up, campus in a bit!',
                              RideStage.completed =>
                                '${driver.firstName}: That was fun. Same time tomorrow?',
                            },
                      style: WayvText.bodyStrong.copyWith(fontSize: 14.5),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: WayvSpace.sm),
          _StatusTimeline(stage: store.stage),
          const SizedBox(height: WayvSpace.md),
          if (store.stage == RideStage.confirmed)
            WayvCard(
              highlighted: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.alarm_rounded,
                        color: WayvColors.cyanInk,
                      ),
                      const SizedBox(width: WayvSpace.sm),
                      Expanded(
                        child: Text(
                          'Are you still coming?',
                          style: WayvText.heading,
                        ),
                      ),
                      if (store.confirmDeadlineAt != null)
                        WayvPill(
                          'T−${store.confirmDeadlineAt!.difference(DateTime.now()).inMinutes.clamp(1, 30)}m',
                          tone: PillTone.warning,
                        ),
                    ],
                  ),
                  const SizedBox(height: WayvSpace.xs),
                  Text(
                    store.isDriver
                        ? 'Confirm 30 minutes before departure so your riders can rely on you.'
                        : 'Confirm by ${myPickup == null ? '' : hhmm(myPickup.subtract(const Duration(minutes: 30)))}. '
                              'Confirming keeps your reliability high; ${g.standby.length} standby riders are ready if you can\'t.',
                    style: WayvText.secondary,
                  ),
                  const SizedBox(height: WayvSpace.md),
                  WayvButton(
                    label: 'Yes, I\'m coming',
                    onPressed: () async => store.advance(),
                  ),
                ],
              ),
            ),
          if (store.stage == RideStage.approaching && !store.isDriver)
            WayvCard(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Ride code', style: WayvText.overline),
                        const SizedBox(height: 4),
                        Text(
                          store.rideCode,
                          style: WayvText.numberXL.copyWith(
                            color: WayvColors.cyanInk,
                            letterSpacing: 8,
                          ),
                        ),
                        Text(
                          'Check it matches ${driver.firstName}\'s screen',
                          style: WayvText.caption,
                        ),
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      Text(driver.plate ?? '', style: WayvText.numberS),
                      const SizedBox(height: 4),
                      Text(driver.vehicle ?? '', style: WayvText.caption),
                    ],
                  ),
                ],
              ),
            ),
          if (store.stage == RideStage.approaching && store.isDriver)
            _DriverCodeVerifyCard(store: store),
          if (store.stage != RideStage.completed) ...[
            const SizedBox(height: WayvSpace.md),
            const VoiceCommandCard(),
          ],
          if (store.isDriver && pickupStops.isNotEmpty) ...[
            const SectionHeader('Pickup itinerary'),
            WayvCard(
              child: Column(
                children: [
                  for (var i = 0; i < pickupStops.length; i++) ...[
                    if (i > 0) const Divider(),
                    MetricRow(
                      label:
                          'Stop ${i + 1} · ${plan.riders[pickupStops[i].riderId]?.name ?? 'Rider'}',
                      detail: pickupStops[i].walkMeters > 0
                          ? 'Rider walks ${pickupStops[i].walkMeters.round()} m to meeting point'
                          : 'Door-to-door pickup',
                      value: hhmm(
                        plan.etaFor(pickupStops[i].riderId, StopKind.pickup) ??
                            plan.offer.departure,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
          const SectionHeader('In this car'),
          WayvCard(
            padding: const EdgeInsets.symmetric(
              horizontal: WayvSpace.md,
              vertical: WayvSpace.xs,
            ),
            child: Column(
              children: [
                _PersonRow(
                  person: driver,
                  role: 'Driver · ${driver.vehicle}',
                  trailing: 'Leaves ${hhmm(plan.offer.departure)}',
                ),
                for (final m in g.members) ...[
                  const Divider(),
                  _PersonRow(
                    person: store.personFor(m.rider.userId),
                    role: store.noShowUserIds.contains(m.rider.userId)
                        ? 'Marked no-show'
                        : (m.rider.userId == store.me.id
                              ? 'You'
                              : 'Rider · ${percent(m.rider.reliability)} reliable'),
                    trailing:
                        'Pickup ${hhmm(plan.etaFor(m.rider.id, StopKind.pickup)!)}',
                    highlight: m.rider.userId == store.me.id,
                    noShow: store.noShowUserIds.contains(m.rider.userId),
                    onReportNoShow:
                        m.rider.userId != store.me.id &&
                            !store.noShowUserIds.contains(m.rider.userId) &&
                            (store.stage == RideStage.approaching ||
                                store.stage == RideStage.started)
                        ? () => store.reportNoShow(m.rider.userId)
                        : null,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: WayvSpace.xs),
          Row(
            children: [
              const Icon(
                Icons.shield_rounded,
                size: 14,
                color: WayvColors.limeInk,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  '${g.standby.length} standby riders and backup drivers are pre-computed for this ride.',
                  style: WayvText.caption,
                ),
              ),
            ],
          ),
          if (store.fare != null) ...[
            SectionHeader(
              'Fare split',
              actionLabel: store.stage != RideStage.completed
                  ? 'Tolls & parking'
                  : null,
              onAction: store.stage != RideStage.completed
                  ? () => _editCosts(context, store)
                  : null,
            ),
            FareSplitCard(fare: store.fare!, meId: store.me.id),
          ],
          const SectionHeader('Group chat'),
          _RideChatCard(store: store),
          const SectionHeader('Safety'),
          Row(
            children: [
              Expanded(
                child: WayvButton(
                  label: 'Share trip',
                  icon: Icons.share_location_rounded,
                  variant: WayvButtonVariant.secondary,
                  compact: true,
                  onPressed: () async {
                    await Clipboard.setData(
                      const ClipboardData(text: 'https://wayv.demo/trip/4821'),
                    );
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Live trip link copied (demo link)'),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: WayvSpace.xs),
              Expanded(
                child: WayvButton(
                  label: 'SOS',
                  icon: Icons.sos_rounded,
                  variant: WayvButtonVariant.danger,
                  compact: true,
                  onPressed: () async => _sos(context),
                ),
              ),
            ],
          ),
          const SectionHeader('Demo controls'),
          WayvCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Drive the story on stage. Each step runs the real engine.',
                  style: WayvText.caption,
                ),
                const SizedBox(height: WayvSpace.sm),
                if (store.judgeUrl != null) ...[
                  WayvButton(
                    label: 'Show judges QR',
                    icon: Icons.qr_code_2_rounded,
                    compact: true,
                    onPressed: () async => Navigator.of(
                      context,
                    ).push(fadeRoute(const JudgeQrScreen())),
                  ),
                  const SizedBox(height: WayvSpace.xs),
                ],
                if (store.stage != RideStage.completed)
                  WayvButton(
                    label: switch (store.stage) {
                      RideStage.confirmed => 'Confirm attendance',
                      RideStage.committed => 'Driver approaching',
                      RideStage.approaching => 'Start ride',
                      RideStage.started => 'Complete ride',
                      RideStage.completed => '',
                    },
                    icon: Icons.skip_next_rounded,
                    variant: WayvButtonVariant.secondary,
                    compact: true,
                    onPressed: () async {
                      store.advance();
                      if (store.stage == RideStage.completed &&
                          context.mounted) {
                        Navigator.of(
                          context,
                        ).push(fadeRoute(const RideCompleteScreen()));
                      }
                    },
                  ),
                if (store.stage.index < RideStage.started.index) ...[
                  const SizedBox(height: WayvSpace.xs),
                  WayvButton(
                    label: 'Trigger T−30 pre-ride reminder',
                    icon: Icons.alarm_on_rounded,
                    variant: WayvButtonVariant.secondary,
                    compact: true,
                    onPressed: () async {
                      await store.triggerPreRideReminder();
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'T−30 pre-ride reminder sent via Serverpod FutureCall',
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: WayvSpace.xs),
                  if (!store.isDriver)
                    WayvButton(
                      label: 'Simulate ${driver.firstName} cancels',
                      icon: Icons.person_off_rounded,
                      variant: WayvButtonVariant.danger,
                      compact: true,
                      onPressed: () async {
                        await store.simulateDriverCancels();
                        if (context.mounted) {
                          Navigator.of(
                            context,
                          ).push(fadeRoute(const BackupScreen()));
                        }
                      },
                    ),
                  if (g.members.any((m) => m.rider.userId != store.me.id)) ...[
                    const SizedBox(height: WayvSpace.xs),
                    WayvButton(
                      label: 'Simulate a co-rider cancels',
                      icon: Icons.group_remove_rounded,
                      variant: WayvButtonVariant.ghost,
                      compact: true,
                      onPressed: () async {
                        await store.simulateRiderCancels();
                        if (context.mounted) {
                          Navigator.of(
                            context,
                          ).push(fadeRoute(const BackupScreen()));
                        }
                      },
                    ),
                  ],
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _editCosts(BuildContext context, AppStore store) {
    var tolls = store.tripTolls;
    var parking = store.tripParking;
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => SafeArea(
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
                Text('Tolls & parking', style: WayvText.heading),
                const SizedBox(height: 4),
                Text(
                  'Split proportionally by distance in car across everyone, including the driver.',
                  style: WayvText.caption,
                ),
                const SizedBox(height: WayvSpace.md),
                Row(
                  children: [
                    Expanded(child: Text('Tolls', style: WayvText.bodyStrong)),
                    Text('₹${tolls.round()}', style: WayvText.numberM),
                  ],
                ),
                Slider(
                  value: tolls,
                  min: 0,
                  max: 200,
                  divisions: 20,
                  onChanged: (v) => setSheetState(() => tolls = v),
                ),
                Row(
                  children: [
                    Expanded(
                      child: Text('Parking', style: WayvText.bodyStrong),
                    ),
                    Text('₹${parking.round()}', style: WayvText.numberM),
                  ],
                ),
                Slider(
                  value: parking,
                  min: 0,
                  max: 200,
                  divisions: 20,
                  onChanged: (v) => setSheetState(() => parking = v),
                ),
                const SizedBox(height: WayvSpace.md),
                WayvButton(
                  label: 'Update fare split',
                  onPressed: () async {
                    store.updateTripCosts(tolls: tolls, parking: parking);
                    Navigator.of(ctx).pop();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _sos(BuildContext context) {
    final store = StoreScope.read(context);
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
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
              Text('Emergency', style: WayvText.title),
              const SizedBox(height: WayvSpace.xs),
              Text(
                'Share your live Hyderabad ride details with ${store.emergencyContactName} (${store.emergencyContactPhone}) or call 112.',
                style: WayvText.secondary,
              ),
              const SizedBox(height: WayvSpace.lg),
              WayvButton(
                label: 'SMS ${store.emergencyContactName} live trip',
                icon: Icons.sms_rounded,
                variant: WayvButtonVariant.danger,
                onPressed: () async {
                  final body = Uri.encodeComponent(
                    'SOS from Wayv: Riding with ${store.driverPerson.name} (${store.driverPerson.plate ?? 'car'}). '
                    'Live link: https://wayv.demo/trip/${store.rideCode}',
                  );
                  final uri = Uri.parse(
                    'sms:${store.emergencyContactPhone}?body=$body',
                  );
                  try {
                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                  } catch (_) {}
                  if (ctx.mounted) Navigator.of(ctx).pop();
                },
              ),
              const SizedBox(height: WayvSpace.xs),
              WayvButton(
                label: 'Call 112 Emergency',
                icon: Icons.call_rounded,
                variant: WayvButtonVariant.secondary,
                onPressed: () async {
                  try {
                    await launchUrl(
                      Uri.parse('tel:112'),
                      mode: LaunchMode.externalApplication,
                    );
                  } catch (_) {}
                  if (ctx.mounted) Navigator.of(ctx).pop();
                },
              ),
              const SizedBox(height: WayvSpace.xs),
              WayvButton(
                label: 'Cancel',
                variant: WayvButtonVariant.ghost,
                onPressed: () async => Navigator.of(ctx).pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Shows the backup story when the ride is cancelled from somewhere else,
/// e.g. a judge pressing "Driver cancels" on their own phone.
class _RemoteBackupListener extends StatefulWidget {
  final AppStore store;
  final Widget child;
  const _RemoteBackupListener({required this.store, required this.child});

  @override
  State<_RemoteBackupListener> createState() => _RemoteBackupListenerState();
}

class _RemoteBackupListenerState extends State<_RemoteBackupListener> {
  @override
  void initState() {
    super.initState();
    widget.store.addListener(_check);
  }

  @override
  void didUpdateWidget(_RemoteBackupListener old) {
    super.didUpdateWidget(old);
    if (old.store != widget.store) {
      old.store.removeListener(_check);
      widget.store.addListener(_check);
    }
  }

  @override
  void dispose() {
    widget.store.removeListener(_check);
    super.dispose();
  }

  void _check() {
    if (!mounted || !(ModalRoute.of(context)?.isCurrent ?? false)) return;
    if (widget.store.lastBackup != null && widget.store.consumeBackupReveal()) {
      Navigator.of(context).push(fadeRoute(const BackupScreen()));
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

class _StatusTimeline extends StatelessWidget {
  final RideStage stage;
  const _StatusTimeline({required this.stage});

  @override
  Widget build(BuildContext context) {
    const labels = ['Confirmed', 'Committed', 'On the way', 'Started', 'Done'];
    return WayvCard(
      padding: const EdgeInsets.fromLTRB(
        WayvSpace.md,
        WayvSpace.md,
        WayvSpace.md,
        WayvSpace.sm,
      ),
      child: Row(
        children: [
          for (var i = 0; i < labels.length; i++) ...[
            Expanded(
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 3,
                          color: i == 0
                              ? Colors.transparent
                              : (i <= stage.index
                                    ? WayvColors.ink
                                    : WayvColors.border),
                        ),
                      ),
                      AnimatedContainer(
                        duration: WayvMotion.of(context, WayvMotion.medium),
                        width: i == stage.index ? 16 : 10,
                        height: i == stage.index ? 16 : 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: i <= stage.index
                              ? WayvColors.cyan
                              : WayvColors.card,
                          border: Border.all(color: WayvColors.ink, width: 2.5),
                          boxShadow: i == stage.index
                              ? WayvShadows.accentGlow
                              : null,
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 3,
                          color: i == labels.length - 1
                              ? Colors.transparent
                              : (i < stage.index
                                    ? WayvColors.ink
                                    : WayvColors.border),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    labels[i],
                    style: WayvText.caption.copyWith(
                      fontSize: 10.5,
                      color: i == stage.index
                          ? WayvColors.textPrimary
                          : WayvColors.textMuted,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.fade,
                    softWrap: false,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _PersonRow extends StatelessWidget {
  final Person person;
  final String role;
  final String trailing;
  final bool highlight;
  final bool noShow;
  final VoidCallback? onReportNoShow;
  const _PersonRow({
    required this.person,
    required this.role,
    required this.trailing,
    this.highlight = false,
    this.noShow = false,
    this.onReportNoShow,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: WayvSpace.sm),
      child: Row(
        children: [
          Avatar(person, size: 38, ring: highlight),
          const SizedBox(width: WayvSpace.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  person.name,
                  style: WayvText.bodyStrong,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  role,
                  style: WayvText.caption.copyWith(
                    color: noShow ? WayvColors.danger : null,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          if (noShow)
            const WayvPill('No-show', tone: PillTone.danger)
          else if (onReportNoShow != null)
            WayvButton(
              label: 'No-show',
              compact: true,
              expand: false,
              variant: WayvButtonVariant.ghost,
              onPressed: () async => onReportNoShow!(),
            )
          else
            Text(
              trailing,
              style: WayvText.numberS.copyWith(color: WayvColors.textSecondary),
            ),
        ],
      ),
    );
  }
}

/// Everyone's share, traced to the cost.
class FareSplitCard extends StatelessWidget {
  final FareBreakdown fare;
  final String meId;
  const FareSplitCard({super.key, required this.fare, required this.meId});

  @override
  Widget build(BuildContext context) {
    return WayvCard(
      child: Column(
        children: [
          MetricRow(
            label: 'Trip cost',
            detail:
                '${fare.totalKm.toStringAsFixed(1)} km · ${fare.litres.toStringAsFixed(2)} l fuel${fare.tollRupees > 0 ? ' + ₹${fare.tollRupees} tolls' : ''} + ₹${fare.parkingRupees} parking',
            value: '₹${fare.totalRupees}',
          ),
          const Divider(),
          for (final s in fare.shares)
            MetricRow(
              label: s.personId == meId
                  ? 'You${s.isDriver ? ' (driver)' : ''}'
                  : '${s.name.split(' ').first}${s.isDriver ? ' (driver)' : ''}',
              detail:
                  '${s.inCarKm.toStringAsFixed(1)} km in car${s.detourRupees > 0 ? ' · ₹${s.detourRupees} detour' : ''}',
              value: '₹${s.totalRupees}',
              emphasize: s.personId == meId,
              valueColor: s.personId == meId ? WayvColors.cyanInk : null,
            ),
          const SizedBox(height: WayvSpace.xs),
          Text(
            'Shares add up to the trip cost exactly. Riders pay the fuel for detours they cause.',
            style: WayvText.caption,
          ),
        ],
      ),
    );
  }
}

/// What the engine did when a partner dropped out.
class BackupScreen extends StatefulWidget {
  const BackupScreen({super.key});
  @override
  State<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends State<BackupScreen> {
  bool _shown = false;
  Timer? _t;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _t ??= Timer(
      WayvMotion.reduced(context)
          ? Duration.zero
          : const Duration(milliseconds: 1100),
      () {
        if (mounted) {
          HapticFeedback.mediumImpact();
          setState(() => _shown = true);
        }
      },
    );
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final b = store.lastBackup!;
    final recovered = b.driverCancelled ? b.newMatch != null : true;
    return PageScaffold(
      title: 'Backup matching',
      bottom: WayvButton(
        label: recovered ? 'Back to my ride' : 'Keep searching',
        onPressed: () async => Navigator.of(context).pop(),
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          WayvSpace.page,
          WayvSpace.md,
          WayvSpace.page,
          WayvSpace.xl,
        ),
        children: [
          WayvCard(
            child: Row(
              children: [
                ToyFigure(
                  look: ToyLook.fromSeed(b.cancelledName),
                  pose: ToyPose.sad,
                  height: 72,
                ),
                const SizedBox(width: WayvSpace.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${b.cancelledName} cancelled',
                        style: WayvText.bodyStrong,
                      ),
                      Text(
                        b.driverCancelled
                            ? 'Driver dropped out before pickup'
                            : 'A co-rider dropped out',
                        style: WayvText.caption,
                      ),
                    ],
                  ),
                ),
                b.live
                    ? const WayvPill(
                        'Live',
                        icon: Icons.bolt_rounded,
                        tone: PillTone.cyan,
                      )
                    : const WayvPill('Simulated', tone: PillTone.warning),
              ],
            ),
          ),
          const SizedBox(height: WayvSpace.md),
          AnimatedSwitcher(
            duration: WayvMotion.of(context, WayvMotion.slow),
            child: !_shown
                ? Column(
                    key: const ValueKey('searching'),
                    children: [
                      const SizedBox(height: WayvSpace.xl),
                      CharacterSays.person(
                        store.me,
                        'Checking standby riders and nearby drivers...',
                        pose: ToyPose.think,
                      ),
                    ],
                  )
                : Column(
                    key: const ValueKey('found'),
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (recovered)
                        SizedBox(
                          height: 130,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              ToyFigure(
                                look: Avatar.lookFor(store.me),
                                pose: ToyPose.cheer,
                                height: 118,
                              ),
                              const Spacer(),
                              const ComicBurst(
                                'SAVED!',
                                color: WayvColors.lime,
                                size: 118,
                              ),
                              const Spacer(),
                              if (b.newMatch != null)
                                ToyFigure(
                                  look: ToyLook.fromSeed(
                                    b.newMatch!.offer.name,
                                  ),
                                  pose: ToyPose.wave,
                                  height: 118,
                                  flip: true,
                                ),
                            ],
                          ),
                        ),
                      Row(
                        children: [
                          Icon(
                            recovered
                                ? Icons.check_circle_rounded
                                : Icons.hourglass_top_rounded,
                            color: recovered
                                ? WayvColors.lime
                                : WayvColors.warning,
                          ),
                          const SizedBox(width: WayvSpace.xs),
                          Expanded(
                            child: Text(
                              recovered
                                  ? (b.searchTime == Duration.zero
                                        ? 'Covered instantly'
                                        : 'Covered in ${b.searchTime.inMilliseconds} ms')
                                  : 'No backup yet. We\'ll keep looking and notify you.',
                              style: WayvText.heading,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: WayvSpace.md),
                      if (b.driverCancelled && b.newMatch != null) ...[
                        Text('Your new driver', style: WayvText.overline),
                        const SizedBox(height: WayvSpace.xs),
                        _NewDriverCard(match: b.newMatch!),
                      ],
                      if (!b.driverCancelled) ...[
                        WayvCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                b.joinedNames.isEmpty
                                    ? 'Your ride goes ahead'
                                    : '${b.joinedNames.join(', ')} joined from standby',
                                style: WayvText.bodyStrong,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'The route was rebuilt without them and the fare split updated.',
                                style: WayvText.caption,
                              ),
                            ],
                          ),
                        ),
                        if (store.fare != null) ...[
                          const SectionHeader('Updated fare split'),
                          FareSplitCard(fare: store.fare!, meId: store.me.id),
                        ],
                      ],
                      const SizedBox(height: WayvSpace.md),
                      WayvCard(
                        child: Row(
                          children: [
                            const Icon(
                              Icons.info_outline_rounded,
                              size: 18,
                              color: WayvColors.textSecondary,
                            ),
                            const SizedBox(width: WayvSpace.sm),
                            Expanded(
                              child: Text(
                                '${b.cancelledName.split(' ').first}\'s late cancellation is recorded on their reliability score.',
                                style: WayvText.caption,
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
    );
  }
}

class _NewDriverCard extends StatelessWidget {
  final MatchResult match;
  const _NewDriverCard({required this.match});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final p = store.personFor(match.offer.userId);
    return WayvCard(
      highlighted: true,
      child: Column(
        children: [
          Row(
            children: [
              Avatar(p, size: 48),
              const SizedBox(width: WayvSpace.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(p.name, style: WayvText.heading),
                    Text(
                      '${p.vehicle} · ${percent(match.offer.reliability)} reliable',
                      style: WayvText.caption,
                    ),
                  ],
                ),
              ),
              ScoreRing(
                value: match.score,
                label: 'match',
                size: 60,
                stroke: 5,
              ),
            ],
          ),
          const SizedBox(height: WayvSpace.md),
          Row(
            children: [
              Expanded(
                child: MetricRow(
                  label: 'Pickup',
                  value: hhmm(match.pickupEta!),
                ),
              ),
              const SizedBox(width: WayvSpace.md),
              Expanded(
                child: MetricRow(
                  label: 'Detour',
                  value: '+${minutes(match.addedDetour)}',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Celebration after the ride: savings, points, streak, rating, pay.
class RideCompleteScreen extends StatefulWidget {
  const RideCompleteScreen({super.key});
  @override
  State<RideCompleteScreen> createState() => _RideCompleteScreenState();
}

class _RideCompleteScreenState extends State<RideCompleteScreen> {
  int _stars = 0;

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final share = store.myShare;
    final pending = store.payments
        .where((p) => p.status == PaymentStatus.pending)
        .toList();
    return PageScaffold(
      showBack: false,
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (pending.isNotEmpty) ...[
            WayvButton(
              label:
                  'Pay ₹${pending.first.amount} to ${pending.first.payee.firstName} via UPI',
              icon: Icons.account_balance_wallet_rounded,
              onPressed: () async => showPaySheet(context, pending.first),
            ),
            const SizedBox(height: WayvSpace.xs),
          ],
          WayvButton(
            label: 'Done',
            variant: WayvButtonVariant.secondary,
            onPressed: () async {
              store.resetRide();
              Navigator.of(context).popUntil((r) => r.isFirst);
            },
          ),
        ],
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          WayvSpace.page,
          WayvSpace.xl,
          WayvSpace.page,
          WayvSpace.xl,
        ),
        children: [
          SizedBox(
            height: 190,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                const Positioned.fill(
                  child: DoodleField([
                    (
                      DoodleKind.star,
                      Alignment(-0.95, -0.9),
                      WayvColors.lime,
                      30.0,
                    ),
                    (
                      DoodleKind.heart,
                      Alignment(0.95, -0.2),
                      WayvColors.pink,
                      26.0,
                    ),
                    (
                      DoodleKind.spark,
                      Alignment(-0.2, -1),
                      WayvColors.ink,
                      28.0,
                    ),
                    (
                      DoodleKind.plus,
                      Alignment(0.6, 0.9),
                      WayvColors.cyan,
                      20.0,
                    ),
                  ]),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (store.group != null)
                        ToyFigure(
                          look: Avatar.lookFor(store.driverPerson),
                          pose: ToyPose.wave,
                          height: 112,
                        ),
                      ToyFigure(
                        look: Avatar.lookFor(store.me),
                        pose: ToyPose.cheer,
                        height: 140,
                      ),
                      if (store.group != null &&
                          store.group!.members.length > 1)
                        ToyFigure(
                          look: ToyLook.fromSeed(
                            store.group!.members
                                .firstWhere(
                                  (m) => m.rider.userId != store.me.id,
                                  orElse: () => store.group!.members.first,
                                )
                                .rider
                                .name,
                          ),
                          pose: ToyPose.cheer,
                          height: 112,
                          flip: true,
                        ),
                    ],
                  ),
                ),
                const Positioned(
                  top: -6,
                  right: 0,
                  child: ComicBurst(
                    'YOU MADE IT!',
                    color: WayvColors.lime,
                    size: 112,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: WayvSpace.lg),
          Center(
            child: ComicTitle(
              'You\'ve arrived!',
              fill: WayvColors.cyan,
              align: TextAlign.center,
              style: WayvText.displayL,
            ),
          ),
          const SizedBox(height: WayvSpace.xs),
          Text(
            '${store.streakDays}-day streak. Keep it going tomorrow.',
            style: WayvText.secondary,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: WayvSpace.xl),
          Row(
            children: [
              Expanded(
                child: _Big(
                  value: store.lastRidePoints,
                  label: 'points earned',
                  prefix: '+',
                ),
              ),
              const SizedBox(width: WayvSpace.sm),
              Expanded(
                child: _Big(
                  value: share?.totalRupees ?? 0,
                  label: 'your share',
                  prefix: '₹',
                ),
              ),
            ],
          ),
          const SizedBox(height: WayvSpace.sm),
          Row(
            children: [
              Expanded(
                child: StatTile(
                  icon: Icons.eco_rounded,
                  tint: WayvColors.lime,
                  value:
                      '${((share?.inCarKm ?? 0) * kgCo2PerCarKm).toStringAsFixed(1)} kg',
                  label: 'CO₂ avoided (est.)',
                ),
              ),
              const SizedBox(width: WayvSpace.sm),
              Expanded(
                child: StatTile(
                  icon: Icons.route_rounded,
                  value: '${(share?.inCarKm ?? 0).toStringAsFixed(1)} km',
                  label: 'shared',
                ),
              ),
            ],
          ),
          const SectionHeader('Rate your ride'),
          WayvCard(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                for (var i = 1; i <= 5; i++)
                  IconButton(
                    tooltip: '$i stars',
                    onPressed: () {
                      HapticFeedback.selectionClick();
                      setState(() => _stars = i);
                      store.rate(i);
                    },
                    icon: AnimatedScale(
                      scale: i <= _stars ? 1.15 : 1,
                      duration: WayvMotion.fast,
                      child: Icon(
                        i <= _stars
                            ? Icons.star_rounded
                            : Icons.star_outline_rounded,
                        size: 34,
                        color: i <= _stars
                            ? WayvColors.warning
                            : WayvColors.textMuted,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: WayvSpace.xs),
          Text(
            co2Method,
            style: WayvText.caption.copyWith(color: WayvColors.textMuted),
          ),
        ],
      ),
    );
  }
}

class _Big extends StatelessWidget {
  final int value;
  final String label;
  final String prefix;
  const _Big({required this.value, required this.label, required this.prefix});

  @override
  Widget build(BuildContext context) => WayvCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RollingNumber(
          value: value,
          format: (v) => '$prefix${RollingNumber.groupIndian(v.round())}',
          style: WayvText.numberL.copyWith(color: WayvColors.cyanInk),
        ),
        const SizedBox(height: 2),
        Text(label, style: WayvText.caption),
      ],
    ),
  );
}

class _DriverCodeVerifyCard extends StatefulWidget {
  final AppStore store;
  const _DriverCodeVerifyCard({required this.store});

  @override
  State<_DriverCodeVerifyCard> createState() => _DriverCodeVerifyCardState();
}

class _DriverCodeVerifyCardState extends State<_DriverCodeVerifyCard> {
  final _code = TextEditingController();
  String? _err;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  void _verify() {
    if (_code.text.trim() != widget.store.rideCode) {
      setState(() => _err = 'Ask rider for code ${widget.store.rideCode}');
      return;
    }
    HapticFeedback.mediumImpact();
    widget.store.advance();
  }

  @override
  Widget build(BuildContext context) {
    return WayvCard(
      highlighted: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Verify rider code to start', style: WayvText.heading),
          const SizedBox(height: WayvSpace.xs),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _code,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(4),
                  ],
                  style: WayvText.numberL.copyWith(letterSpacing: 8),
                  decoration: InputDecoration(
                    hintText: widget.store.rideCode,
                    labelText: '4-digit ride code',
                  ),
                ),
              ),
              const SizedBox(width: WayvSpace.sm),
              WayvButton(
                label: 'Start',
                compact: true,
                expand: false,
                onPressed: () async => _verify(),
              ),
            ],
          ),
          if (_err != null) ...[
            const SizedBox(height: WayvSpace.xs),
            Text(
              _err!,
              style: WayvText.caption.copyWith(color: WayvColors.danger),
            ),
          ],
        ],
      ),
    );
  }
}

class _RideChatCard extends StatefulWidget {
  final AppStore store;
  const _RideChatCard({required this.store});

  @override
  State<_RideChatCard> createState() => _RideChatCardState();
}

class _RideChatCardState extends State<_RideChatCard> {
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _send([String? preset]) {
    final text = (preset ?? _ctrl.text).trim();
    if (text.isEmpty) return;
    widget.store.sendChatMessage(text);
    if (preset == null) _ctrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    final msgs = widget.store.rideChat;
    return WayvCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final m in msgs.reversed.take(4).toList().reversed)
            Padding(
              padding: const EdgeInsets.only(bottom: WayvSpace.xs),
              child: Align(
                alignment: m.isMe
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: m.isMe ? WayvColors.cyanSoft : WayvColors.cardRaised,
                    borderRadius: WayvRadius.mdAll,
                    border: Border.all(color: WayvColors.ink, width: 1.5),
                  ),
                  child: Column(
                    crossAxisAlignment: m.isMe
                        ? CrossAxisAlignment.end
                        : CrossAxisAlignment.start,
                    children: [
                      Text(
                        m.isMe ? 'You' : m.senderName.split(' ').first,
                        style: WayvText.caption.copyWith(fontSize: 11),
                      ),
                      Text(m.text, style: WayvText.body.copyWith(fontSize: 14)),
                    ],
                  ),
                ),
              ),
            ),
          const SizedBox(height: WayvSpace.xs),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final chip in const [
                'At Cyber Towers gate',
                '2 min away',
                'Waiting near main gate',
              ])
                ActionChip(
                  label: Text(
                    chip,
                    style: WayvText.caption.copyWith(fontSize: 11.5),
                  ),
                  backgroundColor: WayvColors.limeSoft,
                  side: const BorderSide(color: WayvColors.ink, width: 1.5),
                  onPressed: () => _send(chip),
                ),
            ],
          ),
          const SizedBox(height: WayvSpace.sm),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _ctrl,
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => _send(),
                  decoration: const InputDecoration(
                    hintText: 'Message your ride group...',
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: WayvSpace.xs),
              IconButtonFlat(
                icon: Icons.send_rounded,
                label: 'Send message',
                onTap: _send,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
