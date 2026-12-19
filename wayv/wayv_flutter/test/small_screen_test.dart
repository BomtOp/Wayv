// Lays out every main screen on a small Android phone (360x800 dp) and
// scrolls each one to the bottom. Any RenderFlex overflow or layout error
// fails the test, so text that is too long for small screens is caught.
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wayv/app/app.dart';
import 'package:wayv/app/data/seed.dart';
import 'package:wayv/app/data/store.dart';
import 'package:wayv/app/screens/commute_setup.dart';
import 'package:wayv/app/screens/judge.dart';
import 'package:wayv/app/screens/matches.dart';
import 'package:wayv/app/screens/onboarding.dart';
import 'package:wayv/app/screens/profile.dart';
import 'package:wayv/app/screens/ride.dart';
import 'package:wayv/app/screens/shell.dart';

/// Real fonts, so text widths match the device (the test font is wider).
Future<void> _fonts() async {
  const dir = '../../packages/wayv_theme/fonts';
  Future<void> load(String family, List<String> files) async {
    final loader = FontLoader(family);
    for (final f in files) {
      loader.addFont(
        Future.value(ByteData.sublistView(File('$dir/$f').readAsBytesSync())),
      );
    }
    await loader.load();
  }

  await load('packages/wayv_theme/Bangers', ['Bangers.ttf']);
  await load('packages/wayv_theme/ComicNeue', [
    'ComicNeue-Regular.ttf',
    'ComicNeue-Bold.ttf',
  ]);
  await load('packages/wayv_theme/Inter', ['Inter.ttf']);
  await load('packages/wayv_theme/SpaceGrotesk', ['SpaceGrotesk.ttf']);
  final root = Platform.environment['FLUTTER_ROOT'];
  if (root != null) {
    final icons = File(
      '$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
    );
    if (icons.existsSync()) {
      final loader = FontLoader('MaterialIcons')
        ..addFont(Future.value(ByteData.sublistView(icons.readAsBytesSync())));
      await loader.load();
    }
  }
}

Future<void> _smallPhone(WidgetTester t) async {
  t.view.physicalSize = const Size(360 * 2, 800 * 2);
  t.view.devicePixelRatio = 2;
  t.view.padding = const FakeViewPadding(top: 24 * 2, bottom: 16 * 2);
  addTearDown(t.view.reset);
}

/// Looping cartoon animations never settle, so pump a fixed time instead.
Future<void> _settle(WidgetTester t, [int ms = 1200]) async {
  for (var i = 0; i < ms ~/ 100; i++) {
    await t.pump(const Duration(milliseconds: 100));
  }
}

/// Scrolls the main vertical list to the end so every child gets laid out.
Future<void> _scrollThrough(WidgetTester t) async {
  final scrollables = find.byWidgetPredicate(
    (w) => w is Scrollable && (w.axisDirection == AxisDirection.down),
  );
  if (scrollables.evaluate().isEmpty) return;
  for (var i = 0; i < 14; i++) {
    await t.drag(scrollables.first, const Offset(0, -500), warnIfMissed: false);
    await t.pump(const Duration(milliseconds: 120));
  }
  await _settle(t, 400);
}

AppStore _store({Person persona = personaRohit}) {
  final s = AppStore(persona: persona);
  s.signIn();
  s.verifyCommunity('rohit@northfield.edu.in');
  s.finishOnboarding();
  return s;
}

Future<void> _check(WidgetTester t, Widget home, AppStore? store) async {
  await t.pumpWidget(RoutiqApp(home: home, store: store));
  await _settle(t);
  await _scrollThrough(t);
  expect(t.takeException(), isNull);
}

void main() {
  setUpAll(_fonts);

  testWidgets('onboarding, sign in, verify, commute at 360x800', (t) async {
    await _smallPhone(t);
    await _check(t, const OnboardingScreen(), null);
    await _check(t, const SignInScreen(), AppStore());
    await _check(t, const VerifyCommunityScreen(), AppStore());
    await _check(t, const CommuteSetupScreen(firstRun: true), _store());
  });

  testWidgets('all five tabs at 360x800', (t) async {
    await _smallPhone(t);
    final s = _store();
    await t.runAsync(() async {
      await s.findMatches();
      await s.confirm(s.feasibleMatches.first);
    });
    await t.pumpWidget(RoutiqApp(home: const AppShell(), store: s));
    await _settle(t);
    for (final tab in [0, 1, 2, 3, 4]) {
      shellKey.currentState!.select(tab);
      await _settle(t, 600);
      await _scrollThrough(t);
      expect(t.takeException(), isNull, reason: 'tab $tab');
    }
  });

  testWidgets('matches, ride, backup, complete at 360x800', (t) async {
    await _smallPhone(t);
    final s = _store();
    await t.runAsync(s.findMatches);
    await _check(t, const MatchResultsScreen(), s);
    s.select(s.feasibleMatches.first);
    await _check(t, const MatchDetailScreen(), s);
    await t.runAsync(() => s.confirm(s.feasibleMatches.first));
    await _check(t, const RideScreen(), s);
    await t.runAsync(s.simulateDriverCancels);
    await _check(t, const BackupScreen(), s);
    for (var i = 0; i < 4; i++) {
      s.advance();
    }
    await _check(t, const RideCompleteScreen(), s);
  });

  testWidgets('driver ride, rewards, community, judges at 360x800', (t) async {
    await _smallPhone(t);
    final asha = _store(persona: personaAsha);
    await t.runAsync(asha.formMyGroup);
    await _check(t, const RideScreen(), asha);
    final s = _store();
    await _check(t, const ReliabilityScreen(), s);
    await _check(t, const RewardsScreen(), s);
    await t.pumpWidget(const SizedBox());
    await _check(t, const RewardsScreen(initialTab: 1), s);
    await _check(t, const CommunityScreen(), s);
    await _check(t, const JudgeQrScreen(), s);
    await t.pumpWidget(const JudgeApp(rideGroupId: 1));
    await _settle(t);
    expect(find.text('Live ride unavailable'), findsOneWidget);
    expect(t.takeException(), isNull);
  });

  testWidgets('voice card typed fallback fits at 360x800', (t) async {
    await _smallPhone(t);
    final s = _store();
    await t.runAsync(() async {
      await s.findMatches();
      await s.confirm(s.feasibleMatches.first);
    });
    await t.pumpWidget(RoutiqApp(home: const RideScreen(), store: s));
    await _settle(t);
    expect(find.text('Talk to Wayv'), findsOneWidget);
    await t.ensureVisible(find.text('Noisy here? Type instead'));
    await t.drag(
      find.byType(Scrollable).first,
      const Offset(0, 250),
      warnIfMissed: false,
    );
    await t.pump();
    await t.tap(find.text('Noisy here? Type instead'));
    await _settle(t, 300);
    await t.enterText(find.byType(TextField), 'Where is my ride?');
    await t.testTextInput.receiveAction(TextInputAction.send);
    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await _settle(t, 300);
    // Offline in tests: the card explains it needs the server.
    expect(find.textContaining('need the Wayv server'), findsOneWidget);
    expect(t.takeException(), isNull);
  });
}
