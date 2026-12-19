// Renders every main screen to a PNG for visual review:
//   flutter test test/screens_test.dart --update-goldens
// Images land in test/goldens/screens/.
@Tags(['golden'])
library;

import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wayv/app/app.dart';
import 'package:wayv/app/data/seed.dart';
import 'package:wayv/app/data/store.dart';
import 'package:wayv/app/screens/commute_setup.dart';
import 'package:wayv/app/screens/matches.dart';
import 'package:wayv/app/screens/matching.dart';
import 'package:wayv/app/screens/onboarding.dart';
import 'package:wayv/app/screens/profile.dart';
import 'package:wayv/app/screens/ride.dart';
import 'package:wayv/app/screens/shell.dart';
import 'package:wayv_theme/wayv_theme.dart';

Future<void> _fonts() async {
  Future<void> load(String family, String path) async {
    final f = File(path);
    if (!f.existsSync()) return;
    final loader = FontLoader(family)
      ..addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
    await loader.load();
  }

  final theme = Directory('../packages/wayv_theme/fonts').existsSync()
      ? '../packages/wayv_theme/fonts'
      : '../../packages/wayv_theme/fonts';
  await load('packages/wayv_theme/SpaceGrotesk', '$theme/SpaceGrotesk.ttf');
  await load('packages/wayv_theme/Inter', '$theme/Inter.ttf');
  await load('packages/wayv_theme/Bangers', '$theme/Bangers.ttf');
  final comic = FontLoader('packages/wayv_theme/ComicNeue');
  for (final f in ['ComicNeue-Regular.ttf', 'ComicNeue-Bold.ttf']) {
    comic.addFont(
      Future.value(ByteData.sublistView(File('$theme/$f').readAsBytesSync())),
    );
  }
  await comic.load();
  final root = Platform.environment['FLUTTER_ROOT'];
  if (root != null) {
    await load(
      'MaterialIcons',
      '$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
    );
  }
}

/// Stands in for search times that the app measures with a real stopwatch.
const _pinnedSearch = Duration(milliseconds: 42);

/// Looping cartoon animations never settle, so pump a fixed time instead.
Future<void> _settle(WidgetTester t, [int ms = 1800]) async {
  for (var i = 0; i < ms ~/ 100; i++) {
    await t.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _phone(WidgetTester t) async {
  t.view.physicalSize = const Size(390 * 2, 844 * 2);
  t.view.devicePixelRatio = 2;
  t.view.padding = const FakeViewPadding(top: 47 * 2, bottom: 34 * 2);
  addTearDown(t.view.reset);
}

Future<void> _shot(WidgetTester t, String name) async {
  await expectLater(
    find.byType(MaterialApp),
    matchesGoldenFile('goldens/screens/$name.png'),
  );
}

AppStore _store({Person persona = personaRohit}) {
  final s = AppStore(persona: persona);
  s.signIn();
  s.verifyCommunity('rohit@northfield.edu.in');
  s.finishOnboarding();
  return s;
}

void main() {
  setUpAll(_fonts);

  testWidgets('01 splash', (t) async {
    await _phone(t);
    await t.pumpWidget(const RoutiqApp());
    await _settle(t, 1800);
    await _shot(t, '01_splash');
    await t.pump(const Duration(seconds: 1));
    await t.pump(const Duration(seconds: 1));
  });

  testWidgets('02 onboarding', (t) async {
    await _phone(t);
    await t.pumpWidget(const RoutiqApp(home: OnboardingScreen()));
    await _settle(t);
    await _shot(t, '02_onboarding');
    await t.tap(find.text('NEXT'));
    await _settle(t);
    await _shot(t, '02b_onboarding');
  });

  testWidgets('03 sign in', (t) async {
    await _phone(t);
    await t.pumpWidget(
      RoutiqApp(home: const SignInScreen(), store: AppStore()),
    );
    await _settle(t);
    await _shot(t, '03_sign_in');
  });

  testWidgets('04 verify', (t) async {
    await _phone(t);
    await t.pumpWidget(
      RoutiqApp(home: const VerifyCommunityScreen(), store: AppStore()),
    );
    await _settle(t);
    await _shot(t, '04_verify');
  });

  testWidgets('05 commute setup', (t) async {
    await _phone(t);
    await t.pumpWidget(
      RoutiqApp(
        home: const CommuteSetupScreen(firstRun: true),
        store: _store(),
      ),
    );
    await _settle(t);
    await _shot(t, '05_commute');
  });

  testWidgets('06 home + explore + wallet + profile', (t) async {
    await _phone(t);
    final s = _store();
    await t.pumpWidget(RoutiqApp(home: const AppShell(), store: s));
    await _settle(t);
    await _shot(t, '06_home');
    shellKey.currentState!.select(1);
    await _settle(t);
    await _shot(t, '07_explore');
    shellKey.currentState!.select(3);
    await _settle(t);
    await _shot(t, '14_wallet');
    shellKey.currentState!.select(4);
    await _settle(t);
    await _shot(t, '15_profile');
  });

  testWidgets('08 matching animation', (t) async {
    await _phone(t);
    final s = _store();
    await t.pumpWidget(RoutiqApp(home: const MatchingScreen(), store: s));
    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 300)),
    );
    await t.pump();
    // The search time on screen is measured live; pin it for a stable image.
    s.lastSearch = _pinnedSearch;
    await t.pump(const Duration(milliseconds: 1500));
    await _shot(t, '08a_matching_mid');
    s.lastSearch = _pinnedSearch;
    await t.pump(const Duration(milliseconds: 1400));
    await t.pump(const Duration(milliseconds: 600));
    await _settle(t);
    await _shot(t, '08b_matching_reveal');
  });

  testWidgets('09 results + 10 detail', (t) async {
    await _phone(t);
    final s = _store();
    await t.runAsync(s.findMatches);
    await t.pumpWidget(RoutiqApp(home: const MatchResultsScreen(), store: s));
    await _settle(t);
    await _shot(t, '09_results');
    s.select(s.feasibleMatches.first);
    await t.pumpWidget(RoutiqApp(home: const MatchDetailScreen(), store: s));
    await _settle(t);
    await _shot(t, '10_detail');
  });

  testWidgets('11 ride, 12 backup, 13 complete', (t) async {
    await _phone(t);
    final s = _store();
    await t.runAsync(() async {
      await s.findMatches();
      await s.confirm(s.feasibleMatches.first);
    });
    await t.pumpWidget(
      RoutiqApp(home: const AppShell(initialTab: 2), store: s),
    );
    await _settle(t);
    await _shot(t, '11_ride');
    await t.runAsync(s.simulateDriverCancels);
    final b = s.lastBackup!;
    s.lastBackup = BackupOutcome(
      cancelledName: b.cancelledName,
      driverCancelled: b.driverCancelled,
      newMatch: b.newMatch,
      joinedNames: b.joinedNames,
      searchTime: _pinnedSearch,
      live: b.live,
    );
    await t.pumpWidget(RoutiqApp(home: const BackupScreen(), store: s));
    await t.pump(const Duration(milliseconds: 1200));
    await _settle(t);
    await _shot(t, '12_backup');
    for (var i = 0; i < 4; i++) {
      s.advance();
    }
    await t.pumpWidget(RoutiqApp(home: const RideCompleteScreen(), store: s));
    await _settle(t);
    await _shot(t, '13_complete');
  });

  testWidgets('16 reliability, 17 rewards, 18 leaderboard, 19 community', (
    t,
  ) async {
    await _phone(t);
    final s = _store();
    await t.pumpWidget(RoutiqApp(home: const ReliabilityScreen(), store: s));
    await _settle(t);
    await _shot(t, '16_reliability');
    await t.pumpWidget(RoutiqApp(home: const RewardsScreen(), store: s));
    await _settle(t);
    await _shot(t, '17_rewards');
    await t.pumpWidget(const SizedBox());
    await t.pumpWidget(
      RoutiqApp(home: const RewardsScreen(initialTab: 1), store: s),
    );
    await _settle(t);
    await _shot(t, '18_leaderboard');
    await t.pumpWidget(RoutiqApp(home: const CommunityScreen(), store: s));
    await _settle(t);
    await _shot(t, '19_community');
  });

  testWidgets('20 driver persona ride', (t) async {
    await _phone(t);
    final s = _store(persona: personaAsha);
    await t.runAsync(s.formMyGroup);
    await t.pumpWidget(
      RoutiqApp(home: const AppShell(initialTab: 2), store: s),
    );
    await _settle(t);
    await _shot(t, '20_driver_ride');
  });

  testWidgets('21 comic panel transition', (t) async {
    await _phone(t);
    final s = _store();
    await t.pumpWidget(RoutiqApp(home: const AppShell(), store: s));
    await _settle(t, 600);
    final nav = t.state<NavigatorState>(find.byType(Navigator).first);
    nav.push(comicRoute<void>(const RewardsScreen()));
    await t.pump();
    await t.pump(const Duration(milliseconds: 230));
    await _shot(t, '21_transition');
    await _settle(t, 800);
  });
}
