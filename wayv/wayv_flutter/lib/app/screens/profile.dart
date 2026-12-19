import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wayv_matching/wayv_matching.dart';
import 'package:wayv_theme/wayv_theme.dart';

import '../data/seed.dart';
import '../data/store.dart';
import '../widgets/cast.dart';
import '../widgets/common.dart';
import 'commute_setup.dart';
import 'judge.dart';
import 'onboarding.dart';
import 'ride.dart';
import 'shell.dart';

/// Identity, trust, reliability, achievements, community and settings.
class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final me = store.me;
    final top = MediaQuery.paddingOf(context).top;
    return ListView(
      padding: EdgeInsets.fromLTRB(
        WayvSpace.page,
        top + WayvSpace.lg,
        WayvSpace.page,
        wayvTabBarHeight + WayvSpace.xl,
      ),
      children: [
        WayvCard(
          color: WayvColors.cyanSoft,
          padding: const EdgeInsets.fromLTRB(
            WayvSpace.sm,
            WayvSpace.sm,
            WayvSpace.md,
            WayvSpace.sm,
          ),
          child: Row(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  ToyFigure(
                    look: Avatar.lookFor(me),
                    pose: ToyPose.wave,
                    height: 128,
                  ),
                  const Positioned(
                    top: -4,
                    right: -6,
                    child: Doodle(
                      DoodleKind.star,
                      fill: WayvColors.lime,
                      size: 26,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: WayvSpace.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(me.name.toUpperCase(), style: WayvText.title),
                    Text(me.headline, style: WayvText.secondary),
                    const SizedBox(height: WayvSpace.xs),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        WayvPill(
                          store.communityVerified
                              ? store.communityName
                              : 'Not verified',
                          icon: Icons.verified_rounded,
                          tone: store.communityVerified
                              ? PillTone.lime
                              : PillTone.neutral,
                        ),
                        const WayvPill(
                          'Phone verified',
                          icon: Icons.phone_iphone_rounded,
                          tone: PillTone.cyan,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: WayvSpace.lg),
        WayvCard(
          onTap: () =>
              Navigator.of(context).push(fadeRoute(const ReliabilityScreen())),
          child: Row(
            children: [
              ScoreRing(
                value: store.reliability.score,
                label: 'Reliability',
                size: 92,
                stroke: 7,
              ),
              const SizedBox(width: WayvSpace.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Trusted commuter', style: WayvText.heading),
                    const SizedBox(height: 4),
                    Text(
                      '${store.reliability.ridesCounted} rides counted · ★ ${(me.ratingTenths / 10).toStringAsFixed(1)} rating',
                      style: WayvText.caption,
                    ),
                    const SizedBox(height: WayvSpace.xs),
                    Text(
                      'See how it\'s calculated',
                      style: WayvText.caption.copyWith(
                        color: WayvColors.cyanInk,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SectionHeader(
          'Achievements',
          actionLabel: 'All rewards',
          onAction: () =>
              Navigator.of(context).push(fadeRoute(const RewardsScreen())),
        ),
        SizedBox(
          height: 134,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: store.badges.length,
            separatorBuilder: (_, _) => const SizedBox(width: WayvSpace.xs),
            itemBuilder: (_, i) => SizedBox(
              width: 104,
              child: AchievementTile(badge: store.badges[i], compact: true),
            ),
          ),
        ),
        const SectionHeader('Community'),
        _NavRow(
          icon: Icons.groups_rounded,
          title: store.communityName,
          detail:
              '412 verified commuters · you\'re #${store.leaderboard.indexWhere((r) => r.isMe) + 1}',
          onTap: () =>
              Navigator.of(context).push(fadeRoute(const CommunityScreen())),
        ),
        _NavRow(
          icon: Icons.card_giftcard_rounded,
          title: 'Invite friends',
          detail:
              '${store.referralsJoined} joined · ${store.referralsRode} completed a ride',
          onTap: () =>
              Navigator.of(context).push(fadeRoute(const ReferralScreen())),
        ),
        _NavRow(
          icon: Icons.leaderboard_rounded,
          title: 'Leaderboard',
          detail: '${store.points} points',
          onTap: () => Navigator.of(
            context,
          ).push(fadeRoute(const RewardsScreen(initialTab: 1))),
        ),
        const SectionHeader('Settings'),
        _NavRow(
          icon: Icons.route_rounded,
          title: 'My commute',
          detail: '${store.commute.pickup.area} → ${store.commute.drop.area}',
          onTap: () =>
              Navigator.of(context).push(fadeRoute(const CommuteSetupScreen())),
        ),
        _NavRow(
          icon: Icons.contact_emergency_rounded,
          title: 'Emergency contact',
          detail:
              '${store.emergencyContactName} · ${store.emergencyContactPhone}',
          onTap: () => _editEmergencyContact(context, store),
        ),
        _NavRow(
          icon: Icons.location_on_rounded,
          title: 'Location sharing',
          detail: 'Only during active rides',
          onTap: () {},
        ),
        _NavRow(
          icon: Icons.qr_code_2_rounded,
          title: 'Show judges',
          detail: store.judgeUrl == null
              ? 'QR appears once you have a live ride'
              : 'QR code for the live judge view',
          onTap: () =>
              Navigator.of(context).push(fadeRoute(const JudgeQrScreen())),
        ),
        _NavRow(
          icon: Icons.play_circle_fill_rounded,
          title: 'Quick demo scenarios',
          detail: '1-tap Carpool, Backup, No-show & Refund flows',
          onTap: () => _showDemoScenarios(context, store),
        ),
        _NavRow(
          icon: Icons.swap_horiz_rounded,
          title: 'Switch demo persona',
          detail: 'Restart as driver or another rider',
          onTap: () {
            store.resetRide();
            Navigator.of(
              context,
            ).pushAndRemoveUntil(fadeRoute(const SignInScreen()), (_) => false);
          },
        ),
      ],
    );
  }

  void _editEmergencyContact(BuildContext context, AppStore store) {
    final name = TextEditingController(text: store.emergencyContactName);
    final phone = TextEditingController(text: store.emergencyContactPhone);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            WayvSpace.page,
            0,
            WayvSpace.page,
            WayvSpace.lg + MediaQuery.viewInsetsOf(ctx).bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Emergency contact', style: WayvText.heading),
              const SizedBox(height: WayvSpace.sm),
              TextField(
                controller: name,
                decoration: const InputDecoration(labelText: 'Name'),
              ),
              const SizedBox(height: WayvSpace.sm),
              TextField(
                controller: phone,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Phone number'),
              ),
              const SizedBox(height: WayvSpace.md),
              WayvButton(
                label: 'Save contact',
                icon: Icons.check_rounded,
                onPressed: () async {
                  store.updateEmergencyContact(name.text, phone.text);
                  Navigator.of(ctx).pop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDemoScenarios(BuildContext context, AppStore store) {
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
              Text('Quick demo scenarios', style: WayvText.heading),
              const SizedBox(height: 4),
              Text(
                'Run any PS-1 to PS-5 showcase in one tap.',
                style: WayvText.caption,
              ),
              const SizedBox(height: WayvSpace.md),
              WayvButton(
                label: '1. Instant Hyderabad carpool',
                icon: Icons.directions_car_rounded,
                compact: true,
                onPressed: () async {
                  Navigator.of(ctx).pop();
                  await store.findMatches();
                  if (store.feasibleMatches.isNotEmpty) {
                    await store.confirm(store.feasibleMatches.first);
                    shellKey.currentState?.select(2);
                  }
                },
              ),
              const SizedBox(height: WayvSpace.xs),
              WayvButton(
                label: '2. Driver cancels → Auto backup',
                icon: Icons.sync_rounded,
                variant: WayvButtonVariant.secondary,
                compact: true,
                onPressed: () async {
                  Navigator.of(ctx).pop();
                  if (!store.hasRide) {
                    await store.findMatches();
                    if (store.feasibleMatches.isNotEmpty) {
                      await store.confirm(store.feasibleMatches.first);
                    }
                  }
                  if (store.hasRide) {
                    await store.simulateDriverCancels();
                    if (context.mounted) {
                      Navigator.of(
                        context,
                      ).push(fadeRoute(const BackupScreen()));
                    }
                  }
                },
              ),
              const SizedBox(height: WayvSpace.xs),
              WayvButton(
                label: '3. Co-rider no-show penalty',
                icon: Icons.person_off_rounded,
                variant: WayvButtonVariant.secondary,
                compact: true,
                onPressed: () async {
                  Navigator.of(ctx).pop();
                  if (!store.hasRide) {
                    await store.findMatches();
                    if (store.feasibleMatches.isNotEmpty) {
                      await store.confirm(store.feasibleMatches.first);
                    }
                  }
                  if (store.hasRide) {
                    while (store.stage.index < RideStage.approaching.index) {
                      store.advance();
                    }
                    final other = store.group!.members
                        .where((m) => m.rider.userId != store.me.id)
                        .firstOrNull;
                    if (other != null) store.reportNoShow(other.rider.userId);
                    shellKey.currentState?.select(2);
                  }
                },
              ),
              const SizedBox(height: WayvSpace.xs),
              WayvButton(
                label: '4. Fare dispute → Refund flow',
                icon: Icons.currency_rupee_rounded,
                variant: WayvButtonVariant.secondary,
                compact: true,
                onPressed: () async {
                  Navigator.of(ctx).pop();
                  final p = Payment(
                    id: 'demo_dispute_${store.payments.length + 1}',
                    rideLabel: 'Jubilee Hills → HITEC City',
                    payee: personaAsha,
                    amount: 54,
                    at: DateTime.now(),
                  );
                  store.payments.insert(0, p);
                  store.dispute(p, 'Charged for a detour I didn\'t take');
                  shellKey.currentState?.select(3);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String detail;
  final VoidCallback onTap;
  const _NavRow({
    required this.icon,
    required this.title,
    required this.detail,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: WayvSpace.xs),
      child: WayvCard(
        onTap: onTap,
        padding: const EdgeInsets.symmetric(
          horizontal: WayvSpace.md,
          vertical: WayvSpace.sm + 2,
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: WayvColors.cardRaised,
                borderRadius: WayvRadius.smAll,
              ),
              child: Icon(icon, size: 19, color: WayvColors.cyanInk),
            ),
            const SizedBox(width: WayvSpace.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: WayvText.bodyStrong,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    detail,
                    style: WayvText.caption,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: WayvColors.textMuted,
            ),
          ],
        ),
      ),
    );
  }
}

/// The reliability score, its rules and every change, explained.
class ReliabilityScreen extends StatelessWidget {
  const ReliabilityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final r = store.reliability;
    final history = r.history.reversed.toList();
    return PageScaffold(
      title: 'Reliability',
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          WayvSpace.page,
          WayvSpace.xs,
          WayvSpace.page,
          WayvSpace.xxl,
        ),
        children: [
          Center(
            child: ScoreRing(
              value: r.score,
              label: 'Reliability',
              size: 150,
              stroke: 10,
            ),
          ),
          const SizedBox(height: WayvSpace.md),
          Text(
            'Average of your ride outcomes, starting from 5 neutral rides at 80% so one bad day doesn\'t sink you.',
            style: WayvText.secondary,
            textAlign: TextAlign.center,
          ),
          const SectionHeader('How outcomes count'),
          WayvCard(
            child: Column(
              children: [
                for (final t in ReliabilityEventType.values)
                  MetricRow(
                    label: t.label,
                    value: t == ReliabilityEventType.emergency
                        ? 'excused'
                        : percent(t.value),
                  ),
                const SizedBox(height: 4),
                Text(
                  'One emergency cancellation a month is excused. More count as late cancellations.',
                  style: WayvText.caption,
                ),
              ],
            ),
          ),
          const SectionHeader('History'),
          WayvCard(
            padding: const EdgeInsets.symmetric(
              horizontal: WayvSpace.md,
              vertical: WayvSpace.xxs,
            ),
            child: Column(
              children: [
                for (var i = 0; i < history.length; i++) ...[
                  if (i > 0) const Divider(),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: WayvSpace.sm),
                    child: Row(
                      children: [
                        Icon(
                          _icon(history[i].applied),
                          size: 18,
                          color: _tint(history[i].change),
                        ),
                        const SizedBox(width: WayvSpace.sm),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                history[i].explanation,
                                style: WayvText.body,
                              ),
                              Text(
                                '${history[i].event.at.day} ${_month(history[i].event.at.month)} · score ${percent(history[i].scoreAfter)}',
                                style: WayvText.caption,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: WayvSpace.xs),
          Text('History before today is demo data.', style: WayvText.caption),
        ],
      ),
    );
  }

  static IconData _icon(ReliabilityEventType t) => switch (t) {
    ReliabilityEventType.onTime => Icons.check_circle_rounded,
    ReliabilityEventType.late => Icons.schedule_rounded,
    ReliabilityEventType.cancelledEarly ||
    ReliabilityEventType.cancelledLate => Icons.event_busy_rounded,
    ReliabilityEventType.noShow => Icons.person_off_rounded,
    ReliabilityEventType.emergency => Icons.medical_services_rounded,
  };
  static Color _tint(double change) => change > 0
      ? WayvColors.lime
      : (change < 0 ? WayvColors.danger : WayvColors.textSecondary);
  static String _month(int m) => const [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ][m - 1];
}

class AchievementTile extends StatelessWidget {
  final Achievement badge;
  final bool compact;
  const AchievementTile({super.key, required this.badge, this.compact = false});

  @override
  Widget build(BuildContext context) {
    final on = badge.unlocked;
    return WayvCard(
      padding: const EdgeInsets.all(WayvSpace.sm),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Wobble(
            angle: on ? 0.06 : 0,
            child: SizedBox.square(
              dimension: 54,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox.square(
                    dimension: 54,
                    child: CircularProgressIndicator(
                      value: badge.progress,
                      strokeWidth: 5,
                      backgroundColor: WayvColors.surface,
                      color: on ? WayvColors.orange : WayvColors.cyan,
                    ),
                  ),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: on ? WayvColors.lime : WayvColors.cardRaised,
                      border: Border.all(
                        color: on ? WayvColors.ink : WayvColors.textMuted,
                        width: 2.5,
                      ),
                    ),
                    child: Icon(
                      badge.icon,
                      size: 20,
                      color: on ? WayvColors.ink : WayvColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: WayvSpace.xs),
          Text(
            badge.title,
            style: WayvText.caption.copyWith(
              color: on ? WayvColors.textPrimary : WayvColors.textSecondary,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          if (!compact) ...[
            const SizedBox(height: 2),
            Text(
              badge.detail,
              style: WayvText.caption.copyWith(
                fontSize: 11,
                color: WayvColors.textMuted,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
            ),
          ],
        ],
      ),
    );
  }
}

/// Points, streaks, badges, challenges, redemption and leaderboards.
class RewardsScreen extends StatefulWidget {
  final int initialTab;
  const RewardsScreen({super.key, this.initialTab = 0});
  @override
  State<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends State<RewardsScreen> {
  late int _tab = widget.initialTab;

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    return PageScaffold(
      title: 'Rewards',
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          WayvSpace.page,
          WayvSpace.xs,
          WayvSpace.page,
          WayvSpace.xxl,
        ),
        children: [
          Container(
            padding: const EdgeInsets.all(WayvSpace.lg),
            decoration: BoxDecoration(
              borderRadius: WayvRadius.lgAll,
              gradient: const LinearGradient(
                colors: [WayvColors.lime, WayvColors.lime],
              ),
              border: Border.all(
                color: WayvColors.ink,
                width: WayvStroke.regular,
              ),
              boxShadow: WayvShadows.card,
            ),
            child: Row(
              children: [
                ToyFigure(
                  look: Avatar.lookFor(store.me),
                  pose: ToyPose.cheer,
                  height: 96,
                ),
                const SizedBox(width: WayvSpace.xs),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('POINTS', style: WayvText.overline),
                      RollingNumber(
                        value: store.points,
                        format: (v) => RollingNumber.groupIndian(v.round()),
                        style: WayvText.numberXL,
                      ),
                      Text(
                        'Earned for completed rides, not sign-ups',
                        style: WayvText.caption,
                      ),
                    ],
                  ),
                ),
                ComicBurst(
                  '${store.streakDays} DAY\nSTREAK',
                  color: WayvColors.orange,
                  size: 96,
                  rotation: 0.1,
                ),
              ],
            ),
          ),
          const SizedBox(height: WayvSpace.md),
          SegmentedButton<int>(
            segments: const [
              ButtonSegment(value: 0, label: Text('Earn')),
              ButtonSegment(value: 1, label: Text('Leaderboard')),
              ButtonSegment(value: 2, label: Text('Redeem')),
            ],
            selected: {_tab},
            showSelectedIcon: false,
            onSelectionChanged: (s) => setState(() => _tab = s.first),
          ),
          const SizedBox(height: WayvSpace.md),
          AnimatedSwitcher(
            duration: WayvMotion.of(context, WayvMotion.medium),
            child: KeyedSubtree(
              key: ValueKey(_tab),
              child: switch (_tab) {
                0 => _earn(store),
                1 => _leaderboard(store),
                _ => _redeem(context, store),
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _earn(AppStore store) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text('CHALLENGES', style: WayvText.overline),
      const SizedBox(height: WayvSpace.xs),
      _challenge(
        'Daily',
        'Complete today\'s shared ride',
        '+50',
        store.hasRide && store.stage == RideStage.completed ? 1 : 0,
      ),
      _challenge(
        'Weekly',
        'Share 5 rides this week',
        '+200',
        store.ridesThisWeek / 5,
      ),
      _challenge(
        'Campus',
        'Northfield: 2,000 shared rides in December',
        '+500',
        0.72,
      ),
      const SizedBox(height: WayvSpace.md),
      Text('BADGES', style: WayvText.overline),
      const SizedBox(height: WayvSpace.xs),
      GridView.count(
        crossAxisCount: 3,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: WayvSpace.xs,
        crossAxisSpacing: WayvSpace.xs,
        childAspectRatio: 0.6,
        children: [for (final b in store.badges) AchievementTile(badge: b)],
      ),
      const SizedBox(height: WayvSpace.md),
      WayvCard(
        color: WayvColors.cyanSoft,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.eco_rounded, color: WayvColors.ink),
                const SizedBox(width: WayvSpace.xs),
                Expanded(
                  child: Text(
                    'Monthly Green Impact Certificate',
                    style: WayvText.heading,
                  ),
                ),
                if (store.hasStreakFreeze)
                  const WayvPill(
                    'Streak Freeze ON',
                    icon: Icons.ac_unit_rounded,
                    tone: PillTone.lime,
                  ),
              ],
            ),
            const SizedBox(height: WayvSpace.xs),
            MetricRow(
              label: 'Green kilometres',
              value: '${store.sharedKm.round()} km',
            ),
            MetricRow(
              label: 'CO₂ avoided (est.)',
              value: '${store.co2SavedKg.toStringAsFixed(1)} kg',
            ),
            MetricRow(
              label: 'Money saved',
              value: RollingNumber.rupees(store.savedRupees),
            ),
            const SizedBox(height: WayvSpace.sm),
            WayvButton(
              label: 'Copy impact summary',
              icon: Icons.share_rounded,
              compact: true,
              variant: WayvButtonVariant.secondary,
              onPressed: () async {
                final text =
                    'Wayv Hyderabad Impact (${store.me.name}): ${store.sharedKm.round()} km shared · '
                    '${store.co2SavedKg.toStringAsFixed(1)} kg CO₂ avoided · '
                    '${RollingNumber.rupees(store.savedRupees)} saved · ${store.streakDays}-day streak!';
                await Clipboard.setData(ClipboardData(text: text));
                if (!mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Green Impact summary copied to clipboard'),
                  ),
                );
              },
            ),
            const SizedBox(height: 6),
            Text(co2Method, style: WayvText.caption),
          ],
        ),
      ),
    ],
  );

  Widget _challenge(String tag, String title, String reward, double progress) =>
      Padding(
        padding: const EdgeInsets.only(bottom: WayvSpace.xs),
        child: WayvCard(
          child: Column(
            children: [
              Row(
                children: [
                  WayvPill(tag, tone: PillTone.cyan),
                  const SizedBox(width: WayvSpace.sm),
                  Expanded(child: Text(title, style: WayvText.bodyStrong)),
                  Text(
                    reward,
                    style: WayvText.numberS.copyWith(color: WayvColors.limeInk),
                  ),
                ],
              ),
              const SizedBox(height: WayvSpace.xs),
              ScoreBar(
                label: '',
                value: progress.clamp(0, 1),
                valueText: percent(progress.clamp(0, 1)),
              ),
            ],
          ),
        ),
      );

  Widget _leaderboard(AppStore store) {
    final rows = store.leaderboard;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('NORTHFIELD TECH CAMPUS · DECEMBER', style: WayvText.overline),
        const SizedBox(height: WayvSpace.xs),
        WayvCard(
          padding: const EdgeInsets.symmetric(
            horizontal: WayvSpace.md,
            vertical: WayvSpace.xxs,
          ),
          child: Column(
            children: [
              for (var i = 0; i < rows.length; i++) ...[
                if (i > 0) const Divider(),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: WayvSpace.sm),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 28,
                        child: Text(
                          '${i + 1}',
                          style: WayvText.numberM.copyWith(
                            color: i < 3
                                ? WayvColors.orange
                                : WayvColors.textSecondary,
                          ),
                        ),
                      ),
                      ToyAvatar(
                        look: ToyLook.fromSeed(rows[i].name),
                        size: 38,
                        ring: rows[i].isMe,
                      ),
                      const SizedBox(width: WayvSpace.sm),
                      Expanded(
                        child: Text(
                          rows[i].isMe ? '${rows[i].name} (you)' : rows[i].name,
                          style: rows[i].isMe
                              ? WayvText.bodyStrong.copyWith(
                                  color: WayvColors.cyanInk,
                                )
                              : WayvText.body,
                        ),
                      ),
                      Text(
                        RollingNumber.groupIndian(rows[i].points),
                        style: WayvText.numberS,
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: WayvSpace.md),
        Text('INTER-CAMPUS CHALLENGE · HYDERABAD', style: WayvText.overline),
        const SizedBox(height: WayvSpace.xs),
        WayvCard(
          child: Column(
            children: [
              for (final c in store.campusChallenges)
                ScoreBar(
                  label: '${c.communityName} · ${c.co2Kg.round()} kg CO₂',
                  value: (c.ridesCompleted / c.goal).clamp(0.0, 1.0),
                  valueText: '${c.ridesCompleted}/${c.goal}',
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _redeem(BuildContext context, AppStore store) => Column(
    children: [
      for (final (title, cost, icon) in const [
        ('Streak Freeze (protects 1 missed day)', 250, Icons.ac_unit_rounded),
        ('₹50 off your next 5 rides', 500, Icons.local_offer_rounded),
        ('Campus café coffee', 300, Icons.coffee_rounded),
        ('Plant a tree in your name', 1000, Icons.park_rounded),
      ])
        Padding(
          padding: const EdgeInsets.only(bottom: WayvSpace.xs),
          child: WayvCard(
            child: Row(
              children: [
                Icon(icon, color: WayvColors.cyanInk),
                const SizedBox(width: WayvSpace.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: WayvText.bodyStrong),
                      Text('$cost points', style: WayvText.caption),
                    ],
                  ),
                ),
                WayvButton(
                  label: 'Redeem',
                  compact: true,
                  expand: false,
                  variant: WayvButtonVariant.secondary,
                  onPressed: store.points >= cost
                      ? () async {
                          store.redeem(cost, title: title);
                          unawaited(HapticFeedback.mediumImpact());
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Redeemed: $title (demo, no real voucher)',
                              ),
                            ),
                          );
                        }
                      : null,
                ),
              ],
            ),
          ),
        ),
      if (store.redemptions.isNotEmpty) ...[
        const SectionHeader('Redeemed'),
        WayvCard(
          child: Column(
            children: [
              for (final r in store.redemptions)
                MetricRow(label: r.title, value: '-${r.pointsSpent} pts'),
            ],
          ),
        ),
      ],
      const SizedBox(height: WayvSpace.xs),
      Text('Rewards are demo items.', style: WayvText.caption),
    ],
  );
}

/// Campus community: announcements, ambassadors, challenge.
class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    return PageScaffold(
      title: store.communityName,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          WayvSpace.page,
          WayvSpace.xs,
          WayvSpace.page,
          WayvSpace.xxl,
        ),
        children: [
          SizedBox(
            height: 128,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final (i, n) in const [
                  'Asha Menon',
                  'Kabir Shah',
                  'Priya Raman',
                  'Meera Gupta',
                  'Arjun Reddy',
                ].indexed)
                  Expanded(
                    child: ToyFigure(
                      look: ToyLook.fromSeed(n),
                      pose: i.isEven ? ToyPose.cheer : ToyPose.wave,
                      height: i == 2 ? 124 : 104,
                      flip: i > 2,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: WayvSpace.sm),
          Row(
            children: [
              Expanded(
                child: StatTile(
                  icon: Icons.groups_rounded,
                  value: '412',
                  label: 'Members',
                ),
              ),
              const SizedBox(width: WayvSpace.xs),
              Expanded(
                child: StatTile(
                  icon: Icons.directions_car_rounded,
                  value: '1,442',
                  label: 'Rides in Dec',
                ),
              ),
              const SizedBox(width: WayvSpace.xs),
              Expanded(
                child: StatTile(
                  icon: Icons.eco_rounded,
                  tint: WayvColors.lime,
                  value: '2.1 t',
                  label: 'CO₂ avoided',
                ),
              ),
            ],
          ),
          SectionHeader(
            'Announcements',
            actionLabel: store.isAmbassador ? 'Post update' : null,
            onAction: store.isAmbassador
                ? () => _postAnnouncement(context, store)
                : null,
          ),
          for (final (t, b) in store.announcements)
            Padding(
              padding: const EdgeInsets.only(bottom: WayvSpace.xs),
              child: WayvCard(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.campaign_rounded,
                      color: WayvColors.cyanInk,
                    ),
                    const SizedBox(width: WayvSpace.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(t, style: WayvText.bodyStrong),
                          Text(b, style: WayvText.caption),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          const SectionHeader('Campus ambassadors'),
          WayvCard(
            child: Column(
              children: [
                for (final p in [personaAsha, personaKabir])
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: WayvSpace.xs),
                    child: Row(
                      children: [
                        Avatar(p, size: 36),
                        const SizedBox(width: WayvSpace.sm),
                        Expanded(
                          child: Text(p.name, style: WayvText.bodyStrong),
                        ),
                        const WayvPill(
                          'Ambassador',
                          icon: Icons.star_rounded,
                          tone: PillTone.lime,
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SectionHeader('Where demand is growing'),
          WayvCard(
            child: Column(
              children: [
                for (final e in store.areaDemand.entries)
                  ScoreBar(
                    label: e.key,
                    value: e.value,
                    valueText: '${(e.value * 60).round()} riders/day',
                  ),
                const SizedBox(height: 4),
                Text(
                  'Invite friends from low-density areas to unlock more matches there.',
                  style: WayvText.caption,
                ),
              ],
            ),
          ),
          const SizedBox(height: WayvSpace.xs),
          Text('Community figures are demo data.', style: WayvText.caption),
        ],
      ),
    );
  }

  void _postAnnouncement(BuildContext context, AppStore store) {
    final title = TextEditingController();
    final body = TextEditingController();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            WayvSpace.page,
            0,
            WayvSpace.page,
            WayvSpace.lg + MediaQuery.viewInsetsOf(ctx).bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Post campus announcement', style: WayvText.heading),
              const SizedBox(height: WayvSpace.sm),
              TextField(
                controller: title,
                decoration: const InputDecoration(labelText: 'Headline'),
              ),
              const SizedBox(height: WayvSpace.sm),
              TextField(
                controller: body,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Details for commuters',
                ),
              ),
              const SizedBox(height: WayvSpace.md),
              WayvButton(
                label: 'Publish to ${store.communityName}',
                icon: Icons.campaign_rounded,
                onPressed: () async {
                  if (title.text.trim().isEmpty || body.text.trim().isEmpty) {
                    return;
                  }
                  store.postAnnouncement(title.text, body.text);
                  Navigator.of(ctx).pop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ReferralScreen extends StatefulWidget {
  const ReferralScreen({super.key});

  @override
  State<ReferralScreen> createState() => _ReferralScreenState();
}

class _ReferralScreenState extends State<ReferralScreen> {
  final _code = TextEditingController();
  String? _status;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    return PageScaffold(
      title: 'Invite friends',
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          WayvSpace.page,
          WayvSpace.md,
          WayvSpace.page,
          WayvSpace.xxl,
        ),
        children: [
          CharacterSays.person(
            store.me,
            'Bring a friend. You both get points when they finish a ride!',
            pose: ToyPose.cheer,
          ),
          const SizedBox(height: WayvSpace.md),
          Text(
            'Earn 150 points when a friend completes their first shared ride.',
            style: WayvText.bodyL,
          ),
          const SizedBox(height: WayvSpace.lg),
          WayvCard(
            highlighted: true,
            child: Column(
              children: [
                Text('YOUR CODE', style: WayvText.overline),
                const SizedBox(height: WayvSpace.xs),
                Text(
                  store.referralCode,
                  style: WayvText.numberXL.copyWith(
                    color: WayvColors.cyanInk,
                    letterSpacing: 3,
                  ),
                ),
                const SizedBox(height: WayvSpace.md),
                WayvButton(
                  label: 'Copy invite link',
                  icon: Icons.link_rounded,
                  onPressed: () async {
                    await Clipboard.setData(
                      ClipboardData(
                        text: 'https://wayv.demo/join/${store.referralCode}',
                      ),
                    );
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Invite link copied (demo link)'),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SectionHeader('Have a friend\'s code?'),
          WayvCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (store.appliedReferralCode != null)
                  Text(
                    store.referralBonusClaimed
                        ? 'Code ${store.appliedReferralCode} redeemed (+150 pts awarded).'
                        : 'Code ${store.appliedReferralCode} applied — complete your next ride to unlock +150 pts.',
                    style: WayvText.bodyStrong,
                  )
                else ...[
                  TextField(
                    controller: _code,
                    textCapitalization: TextCapitalization.characters,
                    decoration: const InputDecoration(
                      labelText: 'Referral code (e.g. WAYV-AM19)',
                    ),
                  ),
                  if (_status != null) ...[
                    const SizedBox(height: WayvSpace.xs),
                    Text(
                      _status!,
                      style: WayvText.caption.copyWith(
                        color: WayvColors.danger,
                      ),
                    ),
                  ],
                  const SizedBox(height: WayvSpace.sm),
                  WayvButton(
                    label: 'Apply code',
                    compact: true,
                    variant: WayvButtonVariant.secondary,
                    onPressed: () async {
                      final ok = store.applyReferralCode(_code.text);
                      setState(
                        () => _status = ok
                            ? null
                            : 'Enter a valid friend\'s code.',
                      );
                    },
                  ),
                ],
              ],
            ),
          ),
          const SectionHeader('Your referrals'),
          WayvCard(
            child: Column(
              children: [
                MetricRow(label: 'Joined', value: '${store.referralsJoined}'),
                MetricRow(
                  label: 'Completed a ride',
                  value: '${store.referralsRode}',
                ),
                MetricRow(
                  label: 'Points earned',
                  value: '${store.referralsRode * 150}',
                  valueColor: WayvColors.lime,
                ),
                const SizedBox(height: 4),
                Text(
                  'Rewards are paid on completed rides, not sign-ups, so they reward real commuters.',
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

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});
  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  void deactivate() {
    StoreScope.read(context).markAllRead();
    super.deactivate();
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    return PageScaffold(
      title: 'Notifications',
      child: store.notices.isEmpty
          ? const WayvEmptyState(
              icon: Icons.notifications_none_rounded,
              title: 'All quiet',
              message: 'Match, ride and payment updates show up here.',
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(
                WayvSpace.page,
                WayvSpace.xs,
                WayvSpace.page,
                WayvSpace.xxl,
              ),
              itemCount: store.notices.length,
              separatorBuilder: (_, _) => const SizedBox(height: WayvSpace.xs),
              itemBuilder: (_, i) {
                final n = store.notices[i];
                return WayvCard(
                  highlighted: !n.read,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(n.icon, color: WayvColors.cyanInk, size: 20),
                      const SizedBox(width: WayvSpace.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(n.title, style: WayvText.bodyStrong),
                            Text(n.body, style: WayvText.caption),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
