import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wayv/app/app.dart';
import 'package:wayv/app/data/store.dart';
import 'package:wayv/app/screens/commute_setup.dart';
import 'package:wayv/app/screens/matches.dart';
import 'package:wayv/app/screens/matching.dart';
import 'package:wayv/app/screens/onboarding.dart';
import 'package:wayv/app/screens/ride.dart';
import 'package:wayv/app/screens/shell.dart';

Future<void> _pumpFrames(WidgetTester tester, [int ms = 1200]) async {
  for (var i = 0; i < ms ~/ 100; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  testWidgets(
    'Full end-to-end flow: SignIn -> Verify -> Commute -> Match -> Ride -> Complete',
    (tester) async {
      tester.view.physicalSize = const Size(390 * 2, 844 * 2);
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);

      final store = AppStore();
      await tester.pumpWidget(
        RoutiqApp(home: const SignInScreen(), store: store),
      );
      await _pumpFrames(tester, 400);

      // 1. Demo Phone Sign-In
      await tester.tap(find.text('SEND CODE'));
      await _pumpFrames(tester, 700);
      await tester.enterText(find.byType(TextField), '482100');
      await tester.tap(find.text('VERIFY AND CONTINUE'));
      await _pumpFrames(tester, 1200);
      expect(find.byType(VerifyCommunityScreen), findsOneWidget);

      // 2. Email Verification
      await tester.tap(find.text('VERIFY'));
      await _pumpFrames(tester, 1200);
      expect(store.communityVerified, isTrue);
      expect(find.text('Welcome to Northfield'), findsOneWidget);

      await tester.tap(find.text('CONTINUE'));
      await _pumpFrames(tester, 1200);
      expect(find.byType(CommuteSetupScreen), findsOneWidget);

      // 3. Commute Setup -> Matching
      await tester.tap(find.text('FIND MY RIDE'));
      await _pumpFrames(tester, 1000);
      expect(find.byType(MatchingScreen), findsOneWidget);
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 200)),
      );
      await _pumpFrames(tester, 3200);
      expect(store.feasibleMatches, isNotEmpty);

      // 4. Match Results -> Detail -> Confirm Ride
      await tester.tap(find.textContaining('SEE ALL'));
      await _pumpFrames(tester, 1000);
      expect(find.byType(MatchResultsScreen), findsOneWidget);

      // Select first match and open detail
      store.select(store.feasibleMatches.first);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpWidget(
        RoutiqApp(home: const MatchDetailScreen(), store: store),
      );
      await _pumpFrames(tester, 600);
      expect(find.text('SCORE BREAKDOWN'), findsOneWidget);

      // Confirm ride
      await tester.runAsync(() => store.confirm(store.feasibleMatches.first));
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpWidget(
        RoutiqApp(home: const AppShell(initialTab: 2), store: store),
      );
      await _pumpFrames(tester, 800);
      expect(find.byType(RideBody), findsOneWidget);
      expect(store.hasRide, isTrue);

      // 5. Ride Chat & Tolls/Parking
      store.sendChatMessage('At Cyber Towers gate');
      await _pumpFrames(tester, 300);
      expect(
        store.rideChat.any((m) => m.text == 'At Cyber Towers gate'),
        isTrue,
      );

      store.updateTripCosts(tolls: 40, parking: 30);
      await _pumpFrames(tester, 300);
      expect(store.fare!.tollRupees, 40);

      // 6. Complete ride
      for (var i = 0; i < 4; i++) {
        store.advance();
      }
      expect(store.stage, RideStage.completed);
      expect(store.ridesThisWeek, 4);
    },
  );
}
