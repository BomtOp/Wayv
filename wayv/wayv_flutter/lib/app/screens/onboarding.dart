import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wayv_client/wayv_client.dart' as api;
import 'package:wayv_theme/wayv_theme.dart';

import '../../client.dart';
import '../data/seed.dart';
import '../data/store.dart';
import '../widgets/cast.dart';
import '../widgets/common.dart';
import '../widgets/route_canvas.dart';
import 'commute_setup.dart';
import 'shell.dart';

/// Cinematic splash: the mark draws itself, then the wordmark rises.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1700),
  );
  Timer? _next;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_c.status == AnimationStatus.dismissed) {
      if (WayvMotion.reduced(context)) {
        _c.value = 1;
      } else {
        _c.forward();
      }
      _next = Timer(const Duration(milliseconds: 2100), _go);
    }
  }

  void _go() {
    if (!mounted) return;
    Navigator.of(context).pushReplacement(fadeRoute(const OnboardingScreen()));
  }

  @override
  void dispose() {
    _next?.cancel();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: _go,
        child: ComicPaper(
          color: WayvColors.lime,
          dots: const Color(0x33FF9330),
          focus: Alignment.center,
          child: Stack(
            children: [
              const Positioned.fill(
                child: DoodleField([
                  (
                    DoodleKind.star,
                    Alignment(-0.8, -0.75),
                    WayvColors.card,
                    34.0,
                  ),
                  (
                    DoodleKind.spark,
                    Alignment(0.78, -0.62),
                    WayvColors.ink,
                    34.0,
                  ),
                  (
                    DoodleKind.bolt,
                    Alignment(0.82, 0.12),
                    WayvColors.pink,
                    36.0,
                  ),
                  (
                    DoodleKind.swirl,
                    Alignment(-0.82, 0.18),
                    WayvColors.ink,
                    34.0,
                  ),
                  (
                    DoodleKind.heart,
                    Alignment(-0.6, -0.42),
                    WayvColors.pink,
                    26.0,
                  ),
                ]),
              ),
              Center(
                child: AnimatedBuilder(
                  animation: _c,
                  builder: (context, _) {
                    final t = Curves.easeOutCubic.transform(_c.value);
                    final word = WayvMotion.bouncy.transform(
                      ((_c.value - 0.4) / 0.6).clamp(0, 1),
                    );
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 220,
                          height: 220,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              if (t > 0.2)
                                const ComicBurst(
                                  '',
                                  color: WayvColors.card,
                                  size: 210,
                                ),
                              BrandMark(size: 110, progress: t),
                            ],
                          ),
                        ),
                        const SizedBox(height: WayvSpace.sm),
                        Transform.scale(
                          scale: 0.6 + 0.4 * word,
                          child: Opacity(
                            opacity: word.clamp(0, 1),
                            child: Column(
                              children: [
                                ComicTitle(
                                  kAppName,
                                  fill: WayvColors.cyan,
                                  style: WayvText.displayL.copyWith(
                                    fontSize: 64,
                                    letterSpacing: 4,
                                  ),
                                ),
                                const SizedBox(height: WayvSpace.xs),
                                Transform.rotate(
                                  angle: -0.03,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: WayvColors.card,
                                      border: Border.all(
                                        color: WayvColors.ink,
                                        width: 2,
                                      ),
                                      boxShadow: WayvShadows.small,
                                    ),
                                    child: Text(
                                      kTagline.toUpperCase(),
                                      style: WayvText.overline.copyWith(
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: MediaQuery.paddingOf(context).bottom + 40,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ToyFigure(
                      look: lookPriya,
                      pose: ToyPose.cheer,
                      height: 108,
                    ),
                    ToyFigure(look: lookAsha, pose: ToyPose.wave, height: 120),
                    ToyFigure(
                      look: lookRohit,
                      pose: ToyPose.cheer,
                      height: 108,
                      flip: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Slide {
  final String title;
  final String body;
  final int scene;
  const _Slide(this.title, this.body, this.scene);
}

const _slides = [
  _Slide(
    'Set your commute once',
    'Tell us where and when. We find people already going your way, every day.',
    0,
  ),
  _Slide(
    'Rides form themselves',
    'No searching or haggling. Routes that overlap merge into one shared ride, with the maths shown.',
    1,
  ),
  _Slide(
    'A ride you can count on',
    'If someone drops out, a backup is lined up before you notice. Costs split fairly to the rupee.',
    2,
  ),
];

/// Three parallax slides, then sign-in.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pc = PageController();
  double _page = 0;

  @override
  void initState() {
    super.initState();
    _pc.addListener(() => setState(() => _page = _pc.page ?? 0));
  }

  @override
  void dispose() {
    _pc.dispose();
    super.dispose();
  }

  Future<void> _next() async {
    if (_page.round() < _slides.length - 1) {
      await _pc.nextPage(
        duration: WayvMotion.of(context, WayvMotion.slow),
        curve: WayvMotion.emphasized,
      );
    } else {
      Navigator.of(context).pushReplacement(fadeRoute(const SignInScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final last = _page.round() == _slides.length - 1;
    return PageScaffold(
      showBack: false,
      actions: [
        if (!last)
          TextButton(
            onPressed: () => Navigator.of(
              context,
            ).pushReplacement(fadeRoute(const SignInScreen())),
            child: Text(
              'Skip',
              style: WayvText.bodyStrong.copyWith(
                color: WayvColors.textSecondary,
              ),
            ),
          ),
      ],
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < _slides.length; i++)
                AnimatedContainer(
                  duration: WayvMotion.medium,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: (_page - i).abs() < 0.5 ? 30 : 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: (_page - i).abs() < 0.5
                        ? WayvColors.cyan
                        : WayvColors.card,
                    borderRadius: WayvRadius.pillAll,
                    border: Border.all(color: WayvColors.ink, width: 2),
                  ),
                ),
            ],
          ),
          const SizedBox(height: WayvSpace.lg),
          WayvButton(label: last ? 'Get started' : 'Next', onPressed: _next),
        ],
      ),
      child: PageView.builder(
        controller: _pc,
        itemCount: _slides.length,
        itemBuilder: (context, i) {
          final offset = _page - i;
          final s = _slides[i];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: WayvSpace.page),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Transform.translate(
                    offset: Offset(
                      offset * -80,
                      0,
                    ), // parallax: art moves slower than text
                    child: _SlideArt(
                      scene: s.scene,
                      visible: (1 - offset.abs()).clamp(0, 1).toDouble(),
                    ),
                  ),
                ),
                const SizedBox(height: WayvSpace.xl),
                Opacity(
                  opacity: (1 - offset.abs() * 1.5).clamp(0, 1).toDouble(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.title, style: WayvText.displayM),
                      const SizedBox(height: WayvSpace.sm),
                      Text(
                        s.body,
                        style: WayvText.bodyL.copyWith(
                          color: WayvColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: WayvSpace.xl),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _SlideArt extends StatelessWidget {
  final int scene;
  final double visible;
  const _SlideArt({required this.scene, required this.visible});

  @override
  Widget build(BuildContext context) {
    final jubilee = placeById('jubilee').point,
        madhapur = placeById('madhapur').point,
        banjara = placeById('banjara').point;
    final kondapur = placeById('kondapur').point,
        gachibowli = placeById('gachibowli').point;
    final layers = switch (scene) {
      0 => [
        RouteLayer(
          [jubilee, madhapur, campus.point],
          color: WayvColors.lime,
          progress: visible,
          dashed: true,
          width: 3,
        ),
      ],
      1 => [
        RouteLayer(
          [banjara, jubilee],
          color: WayvColors.cyan.withValues(alpha: 0.7),
          progress: visible,
        ),
        RouteLayer(
          [jubilee, madhapur],
          color: WayvColors.lime.withValues(alpha: 0.8),
          progress: visible,
        ),
        RouteLayer(
          [kondapur, gachibowli],
          color: WayvColors.purple,
          progress: visible,
        ),
        RouteLayer(
          [jubilee, madhapur, campus.point],
          color: WayvColors.cyan,
          width: 5,
          glow: true,
          progress: (visible * 1.4 - 0.4).clamp(0, 1),
        ),
      ],
      _ => [
        RouteLayer(
          [banjara, jubilee, campus.point],
          color: WayvColors.danger.withValues(alpha: 0.5),
          dashed: true,
          width: 3,
        ),
        RouteLayer(
          [placeById('begumpet').point, jubilee, campus.point],
          color: WayvColors.cyan,
          width: 5,
          glow: true,
          progress: visible,
        ),
      ],
    };
    return Container(
      margin: const EdgeInsets.only(top: WayvSpace.md),
      decoration: BoxDecoration(
        color: WayvColors.surface,
        borderRadius: WayvRadius.xlAll,
        border: Border.all(color: WayvColors.ink, width: WayvStroke.regular),
        boxShadow: WayvShadows.floating,
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned.fill(
            child: RouteCanvas(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 120),
              layers: layers,
              showPlaceLabels: false,
              markers: [
                MapMarker(
                  campus.point,
                  color: WayvColors.cyan,
                  icon: Icons.school_rounded,
                  size: 13,
                ),
                if (scene >= 1)
                  MapMarker(jubilee, color: WayvColors.lime, size: 7),
                if (scene == 1)
                  MapMarker(madhapur, color: WayvColors.purple, size: 7),
                if (scene == 1)
                  MapMarker(banjara, color: WayvColors.cyan, size: 7),
                if (scene == 0)
                  MapMarker(
                    jubilee,
                    color: WayvColors.lime,
                    size: 9,
                    label: 'Home',
                  ),
              ],
            ),
          ),
          const Positioned.fill(
            child: DoodleField([
              (DoodleKind.star, Alignment(0.85, -0.85), WayvColors.lime, 28.0),
              (DoodleKind.spark, Alignment(-0.85, -0.85), WayvColors.ink, 24.0),
            ]),
          ),
          Positioned(
            left: 12,
            right: 12,
            bottom: 10,
            child: switch (scene) {
              0 => CharacterSays(
                look: lookRohit,
                text: 'Mon to Fri, 8 AM. Done!',
                height: 112,
              ),
              1 => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ToyCar(riders: [lookAsha, lookRohit, lookPriya], width: 190),
                ],
              ),
              _ => Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Opacity(
                    opacity: 0.55,
                    child: ToyFigure(
                      look: lookKabir.copyWith(shirt: WayvColors.textMuted),
                      pose: ToyPose.sad,
                      height: 92,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Padding(
                    padding: EdgeInsets.only(bottom: 36),
                    child: ComicBurst(
                      'BACKUP!',
                      color: WayvColors.lime,
                      size: 104,
                    ),
                  ),
                  const Spacer(),
                  ToyFigure(
                    look: lookAsha,
                    pose: ToyPose.cheer,
                    height: 112,
                    flip: true,
                  ),
                ],
              ),
            },
          ),
        ],
      ),
    );
  }
}

/// Phone + OTP sign-in. OTP is simulated and says so; demo personas let
/// three phones play driver, rider and backup rider.
class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});
  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _phone = TextEditingController(text: '98450 12345');
  final _email = TextEditingController(text: 'rohit@northfield.edu.in');
  final _otp = TextEditingController();
  bool _useServerpodEmail = false;
  api.UuidValue? _otpRequestId;
  bool _sent = false;
  String? _error;

  @override
  void dispose() {
    _phone.dispose();
    _email.dispose();
    _otp.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (_useServerpodEmail) {
      final email = _email.text.trim();
      if (!email.contains('@')) {
        setState(() => _error = 'Enter a valid email address');
        return;
      }
      final c = maybeClient;
      if (c == null) {
        setState(
          () => _error = 'Serverpod client not connected. Use Demo Phone mode.',
        );
        return;
      }
      try {
        final reqId = await c.emailIdp.startOtpLogin(email: email);
        setState(() {
          _otpRequestId = reqId;
          _sent = true;
          _error = null;
        });
      } catch (e) {
        setState(() => _error = 'Could not start Email OTP: $e');
      }
      return;
    }

    final digits = _phone.text.replaceAll(RegExp(r'\D'), '');
    if (digits.length != 10) {
      setState(() => _error = 'Enter a 10-digit mobile number');
      return;
    }
    await Future<void>.delayed(const Duration(milliseconds: 500));
    setState(() {
      _sent = true;
      _error = null;
    });
  }

  Future<void> _verify() async {
    if (_useServerpodEmail) {
      final c = maybeClient;
      final reqId = _otpRequestId;
      if (c == null || reqId == null) {
        setState(() => _error = 'Request an OTP code first.');
        return;
      }
      try {
        final res = await c.emailIdp.verifyOtpLoginCode(
          otpLoginRequestId: reqId,
          verificationCode: _otp.text.trim(),
        );
        if (res.accountExists) {
          await c.emailIdp.finishOtpLogin(otpLoginToken: res.token);
        } else {
          await c.emailIdp.finishOtpRegistration(otpLoginToken: res.token);
        }
        if (!mounted) return;
        StoreScope.read(context).signIn();
        Navigator.of(
          context,
        ).pushReplacement(fadeRoute(const VerifyCommunityScreen()));
      } catch (e) {
        setState(() => _error = 'Invalid or expired code ($e)');
      }
      return;
    }

    if (_otp.text.trim() != '482100') {
      setState(() => _error = 'That code doesn\'t match. Demo code is 482100.');
      return;
    }
    await Future<void>.delayed(const Duration(milliseconds: 400));
    if (!mounted) return;
    StoreScope.read(context).signIn();
    Navigator.of(
      context,
    ).pushReplacement(fadeRoute(const VerifyCommunityScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    return PageScaffold(
      showBack: false,
      bottom: WayvButton(
        label: _sent ? 'Verify and continue' : 'Send code',
        onPressed: _sent ? _verify : _send,
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          WayvSpace.page,
          WayvSpace.xl,
          WayvSpace.page,
          WayvSpace.xl,
        ),
        children: [
          AnimatedSwitcher(
            duration: WayvMotion.of(context, WayvMotion.medium),
            transitionBuilder: (c, a) => ScaleTransition(
              scale: CurvedAnimation(parent: a, curve: WayvMotion.bouncy),
              child: c,
            ),
            child: CharacterSays.person(
              store.me,
              _sent
                  ? 'Check your messages!'
                  : 'Hi, I\'m ${store.me.firstName}. Ready to ride?',
              key: ValueKey('${store.me.id}$_sent'),
              pose: _sent ? ToyPose.think : ToyPose.wave,
            ),
          ),
          const SizedBox(height: WayvSpace.lg),
          Text(
            _sent
                ? 'Enter the code'
                : (_useServerpodEmail
                      ? 'Sign in with Email OTP'
                      : 'Sign in with your phone'),
            style: WayvText.displayM,
          ),
          const SizedBox(height: WayvSpace.xs),
          Text(
            _sent
                ? (_useServerpodEmail
                      ? 'Sent to ${_email.text}. Check Serverpod logs for the dev OTP.'
                      : 'Sent to +91 ${_phone.text}.')
                : 'Use instant Demo Phone OTP or live Serverpod Email OTP auth.',
            style: WayvText.secondary,
          ),
          const SizedBox(height: WayvSpace.md),
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(value: false, label: Text('Phone')),
              ButtonSegment(value: true, label: Text('Email OTP')),
            ],
            selected: {_useServerpodEmail},
            showSelectedIcon: false,
            onSelectionChanged: (s) => setState(() {
              _useServerpodEmail = s.first;
              _sent = false;
              _error = null;
              _otp.clear();
            }),
          ),
          const SizedBox(height: WayvSpace.lg),
          if (!_sent && !_useServerpodEmail)
            TextField(
              controller: _phone,
              keyboardType: TextInputType.phone,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9 ]')),
                LengthLimitingTextInputFormatter(11),
              ],
              style: WayvText.numberM,
              decoration: const InputDecoration(
                prefixText: '+91  ',
                labelText: 'Mobile number',
              ),
            )
          else if (!_sent && _useServerpodEmail)
            TextField(
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'Email address'),
            )
          else
            TextField(
              controller: _otp,
              autofocus: true,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(8),
              ],
              style: WayvText.numberL.copyWith(letterSpacing: 8),
              decoration: InputDecoration(
                labelText: _useServerpodEmail
                    ? 'Email verification code'
                    : '6-digit code',
              ),
            ),
          if (_error != null) ...[
            const SizedBox(height: WayvSpace.xs),
            Text(
              _error!,
              style: WayvText.caption.copyWith(color: WayvColors.danger),
            ),
          ],
          if (_sent && !_useServerpodEmail) ...[
            const SizedBox(height: WayvSpace.sm),
            const Wrap(children: [DemoTag('Simulated SMS · code 482100')]),
          ],
          const SectionHeader('Demo persona'),
          Text(
            'Pick who this phone plays in the demo.',
            style: WayvText.secondary,
          ),
          const SizedBox(height: WayvSpace.sm),
          for (final p in personas) ...[
            WayvCard(
              highlighted: store.me.id == p.id,
              onTap: () => store.choosePersona(p),
              child: Row(
                children: [
                  Avatar(p, size: 40),
                  const SizedBox(width: WayvSpace.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(p.name, style: WayvText.bodyStrong),
                        Text(
                          p.vehicle != null
                              ? 'Driver · ${p.vehicle}'
                              : 'Rider · ${p.headline}',
                          style: WayvText.caption,
                        ),
                      ],
                    ),
                  ),
                  AnimatedOpacity(
                    duration: WayvMotion.fast,
                    opacity: store.me.id == p.id ? 1 : 0,
                    child: const Icon(
                      Icons.check_circle_rounded,
                      color: WayvColors.cyanInk,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: WayvSpace.xs),
          ],
        ],
      ),
    );
  }
}

/// College or company email check, so matching starts inside a trusted
/// community. Verification is simulated and labelled.
class VerifyCommunityScreen extends StatefulWidget {
  const VerifyCommunityScreen({super.key});
  @override
  State<VerifyCommunityScreen> createState() => _VerifyCommunityScreenState();
}

class _VerifyCommunityScreenState extends State<VerifyCommunityScreen> {
  final TextEditingController _email = TextEditingController();
  bool _initialized = false;
  String? _error;
  bool _done = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _initialized = true;
      final me = StoreScope.read(context).me;
      _email.text = '${me.firstName.toLowerCase()}@northfield.edu.in';
    }
  }

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    final e = _email.text.trim().toLowerCase();
    if (!RegExp(
      r'^[^@\s]+@(northfield\.edu\.in|northfieldlabs\.com)$',
    ).hasMatch(e)) {
      setState(
        () => _error =
            'Use your @northfield.edu.in or @northfieldlabs.com address',
      );
      return;
    }
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    StoreScope.read(context).verifyCommunity(e);
    unawaited(HapticFeedback.mediumImpact());
    setState(() => _done = true);
  }

  void _continue() {
    final store = StoreScope.read(context);
    store.finishOnboarding();
    Navigator.of(context).pushAndRemoveUntil(
      fadeRoute(
        store.isDriver
            ? const AppShell()
            : const CommuteSetupScreen(firstRun: true),
      ),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      showBack: false,
      bottom: _done
          ? WayvButton(label: 'Continue', onPressed: () async => _continue())
          : WayvButton(label: 'Verify', onPressed: _verify),
      child: AnimatedSwitcher(
        duration: WayvMotion.of(context, WayvMotion.medium),
        child: _done
            ? Center(
                key: const ValueKey('done'),
                child: Padding(
                  padding: const EdgeInsets.all(WayvSpace.xl),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 200,
                        child: Stack(
                          clipBehavior: Clip.none,
                          alignment: Alignment.bottomCenter,
                          children: [
                            const Positioned(
                              top: 0,
                              right: 10,
                              child: ComicBurst('YOU\'RE IN!', size: 116),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                ToyFigure(
                                  look: lookPriya,
                                  pose: ToyPose.wave,
                                  height: 104,
                                ),
                                ToyFigure(
                                  look: Avatar.lookFor(
                                    StoreScope.of(context).me,
                                  ),
                                  pose: ToyPose.cheer,
                                  height: 132,
                                ),
                                ToyFigure(
                                  look: lookAsha,
                                  pose: ToyPose.wave,
                                  height: 104,
                                  flip: true,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: WayvSpace.lg),
                      Text(
                        'Welcome to Northfield',
                        style: WayvText.displayM,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: WayvSpace.xs),
                      Text(
                        '412 verified commuters from your campus are on $kAppName. You\'ll be matched with them first.',
                        style: WayvText.secondary,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              )
            : ListView(
                key: const ValueKey('form'),
                padding: const EdgeInsets.fromLTRB(
                  WayvSpace.page,
                  WayvSpace.xl,
                  WayvSpace.page,
                  WayvSpace.xl,
                ),
                children: [
                  CharacterSays.person(
                    StoreScope.of(context).me,
                    'Which campus are you from?',
                    pose: ToyPose.think,
                  ),
                  const SizedBox(height: WayvSpace.lg),
                  Text('Join your campus', style: WayvText.displayM),
                  const SizedBox(height: WayvSpace.xs),
                  Text(
                    'Verified communities are why strangers become ride partners. Use your college or company email.',
                    style: WayvText.secondary,
                  ),
                  const SizedBox(height: WayvSpace.xl),
                  TextField(
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'College or work email',
                    ),
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: WayvSpace.xs),
                    Text(
                      _error!,
                      style: WayvText.caption.copyWith(
                        color: WayvColors.danger,
                      ),
                    ),
                  ],
                  const SizedBox(height: WayvSpace.sm),
                  const Row(children: [DemoTag('Simulated verification')]),
                  const SizedBox(height: WayvSpace.xl),
                  WayvCard(
                    child: Column(
                      children: [
                        _perk(
                          Icons.shield_moon_rounded,
                          'Only verified members see your route',
                        ),
                        _perk(
                          Icons.female_rounded,
                          'Women-only matching available',
                        ),
                        _perk(
                          Icons.share_location_rounded,
                          'Live trip sharing and SOS on every ride',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _perk(IconData i, String t) => Padding(
    padding: const EdgeInsets.symmetric(vertical: WayvSpace.xs),
    child: Row(
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: WayvColors.lime,
            shape: BoxShape.circle,
            border: Border.all(color: WayvColors.ink, width: 2),
          ),
          child: Icon(i, size: 16, color: WayvColors.ink),
        ),
        const SizedBox(width: WayvSpace.sm),
        Expanded(child: Text(t, style: WayvText.body)),
      ],
    ),
  );
}
