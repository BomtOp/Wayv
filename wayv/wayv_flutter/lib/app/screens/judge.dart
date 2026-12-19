import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:wayv_client/wayv_client.dart' as api;
import 'package:wayv_theme/wayv_theme.dart';

import '../../client.dart';
import '../data/seed.dart';
import '../data/store.dart';
import '../widgets/common.dart';

/// Phone screen held up on stage: a big QR code judges scan to watch the
/// live ride on their own phones and press "Driver cancels" themselves.
class JudgeQrScreen extends StatelessWidget {
  const JudgeQrScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final url = store.judgeUrl;
    return PageScaffold(
      title: 'Show judges',
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          WayvSpace.page,
          WayvSpace.xs,
          WayvSpace.page,
          WayvSpace.xxl,
        ),
        children: [
          if (url == null)
            const WayvEmptyState(
              icon: Icons.qr_code_2_rounded,
              title: 'No live ride yet',
              message:
                  'Confirm a ride while connected to the Wayv server, then come back here.',
            )
          else ...[
            Text(
              'Scan to take control',
              style: WayvText.title,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: WayvSpace.xs),
            Text(
              'Judges see this ride live on their phones, no sign-in. '
              'They can make the driver cancel and watch Wayv find a backup.',
              style: WayvText.secondary,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: WayvSpace.lg),
            Center(
              child: Container(
                padding: const EdgeInsets.all(WayvSpace.md),
                decoration: BoxDecoration(
                  color: WayvColors.card,
                  borderRadius: WayvRadius.lgAll,
                  border: Border.all(
                    color: WayvColors.ink,
                    width: WayvStroke.bold,
                  ),
                  boxShadow: WayvShadows.card,
                ),
                child: LayoutBuilder(
                  builder: (context, c) {
                    final side =
                        (MediaQuery.sizeOf(context).width -
                                2 * WayvSpace.page -
                                40)
                            .clamp(180.0, 320.0);
                    return QrImageView(
                      data: url,
                      size: side,
                      backgroundColor: WayvColors.card,
                      eyeStyle: const QrEyeStyle(
                        eyeShape: QrEyeShape.square,
                        color: WayvColors.ink,
                      ),
                      dataModuleStyle: const QrDataModuleStyle(
                        dataModuleShape: QrDataModuleShape.square,
                        color: WayvColors.ink,
                      ),
                      semanticsLabel: 'QR code for the live judge view',
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: WayvSpace.lg),
            WayvCard(
              child: Row(
                children: [
                  Expanded(
                    child: SelectableText(
                      url,
                      style: WayvText.caption.copyWith(color: WayvColors.ink),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Copy link',
                    icon: const Icon(Icons.copy_rounded),
                    onPressed: () async {
                      await Clipboard.setData(ClipboardData(text: url));
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Judge link copied')),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: WayvSpace.sm),
            Row(
              children: [
                const Icon(
                  Icons.lock_rounded,
                  size: 14,
                  color: WayvColors.limeInk,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'The link only opens this demo ride. Nobody can see other commuters.',
                    style: WayvText.caption,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// Root widget when the web app is opened as `/?judge=<rideGroupId>`.
class JudgeApp extends StatelessWidget {
  final int rideGroupId;
  const JudgeApp({super.key, required this.rideGroupId});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '$kAppName live demo',
      debugShowCheckedModeBanner: false,
      theme: buildWayvTheme(),
      home: JudgeLiveScreen(rideGroupId: rideGroupId),
    );
  }
}

/// Live, sign-in-free view of the demo ride with one big red button.
class JudgeLiveScreen extends StatefulWidget {
  final int rideGroupId;

  /// Injected in tests; defaults to the global Serverpod client.
  final api.Client? client;
  const JudgeLiveScreen({super.key, required this.rideGroupId, this.client});

  @override
  State<JudgeLiveScreen> createState() => _JudgeLiveScreenState();
}

class _JudgeLiveScreenState extends State<JudgeLiveScreen> {
  late int _rideId = widget.rideGroupId;
  api.RideStateDto? _state;
  api.BackupOutcomeDto? _outcome;
  String? _error;
  bool _busy = false;
  StreamSubscription<api.RideStateDto>? _sub;
  Timer? _retry;

  api.Client? get _client => widget.client ?? maybeClient;

  @override
  void initState() {
    super.initState();
    unawaited(_loadNow());
    _subscribe();
  }

  /// A plain request answers in well under a second, while the live stream
  /// can take a while to connect on a judge's phone: show the ride at once.
  Future<void> _loadNow() async {
    final c = _client;
    if (c == null) return;
    try {
      final s = await c.judge.current(_rideId);
      if (!mounted || _state != null) return;
      if (s.group.id != null && s.group.id != _rideId) {
        _rideId = s.group.id!;
        _subscribe();
      }
      setState(() {
        _state = s;
        _error = null;
      });
    } catch (_) {
      if (mounted && _state == null) {
        setState(() => _error = 'This demo ride could not be found.');
      }
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    _retry?.cancel();
    super.dispose();
  }

  void _subscribe() {
    final c = _client;
    if (c == null) {
      setState(() => _error = 'Not connected to the Wayv server.');
      return;
    }
    _sub?.cancel();
    _sub = c.judge
        .watch(_rideId)
        .listen(
          (s) {
            if (s.group.stage == 'cancelled') {
              unawaited(_follow(cancelledName: s.driver.name));
              return;
            }
            setState(() {
              _state = s;
              _error = null;
            });
          },
          onError: (Object e) {
            setState(() => _error = 'Reconnecting to the live ride…');
            _retry?.cancel();
            _retry = Timer(const Duration(seconds: 3), _subscribe);
          },
        );
  }

  /// The ride was cancelled elsewhere (on stage): jump to the backup ride.
  Future<void> _follow({required String cancelledName}) async {
    final c = _client;
    if (c == null) return;
    try {
      final next = await c.judge.current(_rideId);
      if (!mounted) return;
      if (next.group.id != null && next.group.id != _rideId) {
        _rideId = next.group.id!;
        _outcome ??= api.BackupOutcomeDto(
          cancelledName: cancelledName,
          driverCancelled: true,
          searchMs: 0,
          joinedNames: const [],
          newRide: next,
          newDriverName: next.driver.name,
        );
        setState(() => _state = next);
        _subscribe();
      } else {
        setState(() => _state = next);
      }
    } catch (_) {}
  }

  Future<void> _driverCancels() async {
    final c = _client;
    if (c == null || _busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    unawaited(HapticFeedback.heavyImpact());
    try {
      final outcome = await c.judge.driverCancels(_rideId);
      if (!mounted) return;
      setState(() => _outcome = outcome);
      final next = outcome.newRide;
      if (next?.group.id != null && next!.group.id != _rideId) {
        _rideId = next.group.id!;
        setState(() => _state = next);
        _subscribe();
      }
    } catch (e) {
      if (mounted) {
        setState(() => _error = 'Could not cancel: the ride may have ended.');
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = _state;
    return Scaffold(
      backgroundColor: WayvColors.background,
      body: ComicPaper(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  WayvSpace.page,
                  WayvSpace.md,
                  WayvSpace.page,
                  WayvSpace.xxl,
                ),
                children: [
                  Row(
                    children: [
                      const BrandMark(size: 40),
                      const SizedBox(width: WayvSpace.sm),
                      Expanded(
                        child: Text(
                          kAppName.toUpperCase(),
                          style: WayvText.title,
                        ),
                      ),
                      const _LivePill(),
                    ],
                  ),
                  const SizedBox(height: WayvSpace.xs),
                  Text(
                    'You are watching the real demo ride. Every change on stage shows here instantly.',
                    style: WayvText.secondary,
                  ),
                  const SizedBox(height: WayvSpace.lg),
                  if (_error != null && s == null)
                    WayvErrorState(
                      icon: Icons.wifi_off_rounded,
                      title: 'Live ride unavailable',
                      message: _error,
                      onRetry: () async => _subscribe(),
                    )
                  else if (s == null)
                    const Padding(
                      padding: EdgeInsets.all(WayvSpace.xxl),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: WayvColors.cyanInk,
                        ),
                      ),
                    )
                  else ...[
                    if (_outcome != null) _OutcomeBanner(outcome: _outcome!),
                    _RideCard(state: s),
                    const SizedBox(height: WayvSpace.lg),
                    if (_error != null) ...[
                      Text(
                        _error!,
                        style: WayvText.caption.copyWith(
                          color: WayvColors.danger,
                        ),
                      ),
                      const SizedBox(height: WayvSpace.xs),
                    ],
                    WayvButton(
                      label: _busy ? 'Finding backup…' : 'Driver cancels',
                      icon: Icons.person_off_rounded,
                      variant: WayvButtonVariant.danger,
                      onPressed: _busy ? null : _driverCancels,
                    ),
                    const SizedBox(height: WayvSpace.xs),
                    Text(
                      'Press it. Wayv re-matches the rider to the best backup driver in milliseconds, '
                      'refunds pending payments and logs the late cancellation on the driver\'s reliability.',
                      style: WayvText.caption,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LivePill extends StatelessWidget {
  const _LivePill();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: WayvColors.danger,
        borderRadius: WayvRadius.pillAll,
        border: Border.all(color: WayvColors.ink, width: WayvStroke.regular),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.circle, size: 9, color: WayvColors.card),
          const SizedBox(width: 6),
          Text(
            'LIVE',
            style: WayvText.overline.copyWith(color: WayvColors.card),
          ),
        ],
      ),
    );
  }
}

class _OutcomeBanner extends StatelessWidget {
  final api.BackupOutcomeDto outcome;
  const _OutcomeBanner({required this.outcome});

  @override
  Widget build(BuildContext context) {
    final name = outcome.newDriverName?.split(' ').first;
    return Padding(
      padding: const EdgeInsets.only(bottom: WayvSpace.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ComicBurst(
            name == null ? 'Oops!' : 'Saved!',
            size: 92,
            color: name == null ? WayvColors.pink : WayvColors.lime,
          ),
          const SizedBox(width: WayvSpace.xs),
          Expanded(
            child: SpeechBubble(
              tail: BubbleTail.left,
              child: Text(
                name == null
                    ? '${outcome.cancelledName.split(' ').first} cancelled. No backup is free yet.'
                    : '${outcome.cancelledName.split(' ').first} cancelled. $name took over'
                          '${outcome.searchMs > 0 ? ' in ${outcome.searchMs} ms' : ''}'
                          '${outcome.newPickupEta == null ? '' : ', pickup ${hhmm(outcome.newPickupEta!)}'}.',
                style: WayvText.bodyStrong,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RideCard extends StatelessWidget {
  final api.RideStateDto state;
  const _RideCard({required this.state});

  static const _stages = [
    'confirmed',
    'committed',
    'approaching',
    'started',
    'completed',
  ];
  static const _labels = [
    'Booked',
    'Confirmed',
    'On the way',
    'Riding',
    'Done',
  ];

  @override
  Widget build(BuildContext context) {
    final g = state.group;
    final stageIdx = _stages.indexOf(g.stage).clamp(0, _stages.length - 1);
    return WayvCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _Initials(state.driver.initials, color: WayvColors.lime),
              const SizedBox(width: WayvSpace.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(state.driver.name, style: WayvText.heading),
                    Text(
                      'Driver · leaves ${hhmm(g.departureAt)} · code ${g.rideCode}',
                      style: WayvText.caption,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: WayvSpace.md),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (var i = 0; i < _labels.length; i++)
                WayvPill(
                  _labels[i],
                  icon: i < stageIdx
                      ? Icons.check_rounded
                      : (i == stageIdx
                            ? Icons.radio_button_checked_rounded
                            : null),
                  tone: i == stageIdx
                      ? PillTone.lime
                      : (i < stageIdx ? PillTone.cyan : PillTone.neutral),
                ),
            ],
          ),
          const SizedBox(height: WayvSpace.md),
          Text('Riders', style: WayvText.overline),
          const SizedBox(height: WayvSpace.xs),
          for (final m in state.members) ...[
            Row(
              children: [
                _Initials(
                  _initialsOf(m.riderName),
                  color: m.noShow ? WayvColors.dangerSoft : WayvColors.cyanSoft,
                ),
                const SizedBox(width: WayvSpace.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        m.riderName,
                        style: WayvText.bodyStrong,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        m.noShow
                            ? 'Marked no-show'
                            : 'Pickup ${hhmm(m.pickupEta)} · ${m.inCarKm.toStringAsFixed(1)} km',
                        style: WayvText.caption,
                      ),
                    ],
                  ),
                ),
                Text('₹${m.totalRupees}', style: WayvText.numberM),
              ],
            ),
            const SizedBox(height: WayvSpace.xs),
          ],
          const Divider(),
          MetricRow(label: 'Standby riders ready', value: '${g.standbyCount}'),
          MetricRow(
            label: 'Trip cost (fuel + tolls + parking)',
            value: '₹${g.totalRupees}',
          ),
          MetricRow(
            label: 'Driver pays',
            value: '₹${g.driverShareRupees}',
            emphasize: true,
          ),
        ],
      ),
    );
  }

  static String _initialsOf(String name) {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    return parts.take(2).map((p) => p[0].toUpperCase()).join();
  }
}

class _Initials extends StatelessWidget {
  final String text;
  final Color color;
  const _Initials(this.text, {required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: WayvColors.ink, width: WayvStroke.regular),
      ),
      child: Text(text, style: WayvText.bodyStrong.copyWith(fontSize: 14)),
    );
  }
}
