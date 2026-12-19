import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wayv_theme/wayv_theme.dart';

Future<void> _loadFonts() async {
  Future<void> load(String family, String path) async {
    final bytes = File(path).readAsBytesSync();
    final loader = FontLoader(family)
      ..addFont(Future.value(ByteData.sublistView(bytes)));
    await loader.load();
  }

  await load('packages/wayv_theme/SpaceGrotesk', 'fonts/SpaceGrotesk.ttf');
  await load('packages/wayv_theme/Inter', 'fonts/Inter.ttf');
  // Material Icons ship with the SDK; find them from FLUTTER_ROOT.
  final root = Platform.environment['FLUTTER_ROOT'];
  final icons =
      '$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf';
  if (root != null && File(icons).existsSync()) {
    await load('MaterialIcons', icons);
  }
}

Widget _app(Widget child, {bool reduceMotion = false}) => MaterialApp(
  debugShowCheckedModeBanner: false,
  theme: buildWayvTheme(),
  home: MediaQuery(
    data: MediaQueryData(
      size: const Size(390, 844),
      disableAnimations: reduceMotion,
    ),
    child: Scaffold(body: child),
  ),
);

void main() {
  setUpAll(_loadFonts);

  test('Indian digit grouping', () {
    expect(RollingNumber.groupIndian(0), '0');
    expect(RollingNumber.groupIndian(999), '999');
    expect(RollingNumber.groupIndian(1000), '1,000');
    expect(RollingNumber.groupIndian(124500), '1,24,500');
    expect(RollingNumber.groupIndian(12345678), '1,23,45,678');
    expect(RollingNumber.rupees(48.4), '₹48');
  });

  testWidgets('button ignores taps while its request runs', (tester) async {
    var calls = 0;
    final done = Completer<void>();
    await tester.pumpWidget(
      _app(
        Center(
          child: WayvButton(
            label: 'Confirm ride',
            onPressed: () {
              calls++;
              return done.future;
            },
          ),
        ),
      ),
    );
    await tester.tap(find.byType(WayvButton));
    await tester.pump();
    await tester.tap(find.byType(WayvButton));
    await tester.pump();
    expect(calls, 1);
    done.complete();
    await tester.pumpAndSettle();
    await tester.tap(find.byType(WayvButton));
    await tester.pump();
    expect(calls, 2);
  });

  testWidgets('score ring lands on the exact engine value', (tester) async {
    await tester.pumpWidget(
      _app(const Center(child: ScoreRing(value: 0.874, label: 'Match'))),
    );
    await tester.pumpAndSettle();
    expect(find.text('87%'), findsOneWidget);
  });

  testWidgets('reduced motion jumps straight to the end state', (tester) async {
    await tester.pumpWidget(
      _app(
        const Center(child: ScoreRing(value: 0.92, label: 'Match')),
        reduceMotion: true,
      ),
    );
    await tester.pump();
    expect(find.text('92%'), findsOneWidget);
  });

  testWidgets('async view shows loading, then empty, then retry on error', (
    tester,
  ) async {
    var fail = true;
    await tester.pumpWidget(
      _app(
        WayvAsyncView<List<int>>(
          load: () async {
            await Future<void>.delayed(const Duration(milliseconds: 10));
            if (fail) throw Exception('offline');
            return <int>[];
          },
          isEmpty: (d) => d.isEmpty,
          empty: const WayvEmptyState(icon: Icons.route, title: 'No rides yet'),
          errorIcon: Icons.wifi_off,
          builder: (_, d) => Text('${d.length} rides'),
        ),
      ),
    );
    expect(find.byType(WayvSkeleton), findsWidgets);
    await tester.pump(const Duration(milliseconds: 20));
    await tester.pumpAndSettle();
    expect(find.text('Something went wrong'), findsOneWidget);
    fail = false;
    await tester.tap(find.text('TRY AGAIN'));
    await tester.pump(const Duration(milliseconds: 20));
    await tester.pumpAndSettle();
    expect(find.text('No rides yet'), findsOneWidget);
  });

  testWidgets('tab shell keeps tab state and switches tabs', (tester) async {
    await tester.pumpWidget(
      _app(
        WayvTabShell(
          tabs: [
            for (final l in ['Home', 'Explore', 'Rides', 'Wallet', 'Profile'])
              WayvTab(
                label: l,
                icon: Icons.circle_outlined,
                activeIcon: Icons.circle,
                builder: (_) => Center(child: Text('$l page')),
              ),
          ],
        ),
      ),
    );
    expect(find.text('Home page'), findsOneWidget);
    await tester.tap(find.text('Wallet'));
    await tester.pumpAndSettle();
    expect(find.text('Wallet page'), findsOneWidget);
  });

  testWidgets('long labels never overflow', (tester) async {
    await tester.pumpWidget(
      _app(
        const Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              WayvButton(
                label:
                    'Confirm this extremely long ride name that will not fit',
                onPressed: null,
              ),
              MetricRow(
                label: 'Fuel for 28.4 km at ₹102.90 per litre in a 15 km/l car',
                value: '₹1,94,800',
              ),
            ],
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('gallery golden', (tester) async {
    tester.view.physicalSize = const Size(390 * 2, 1400 * 2);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: buildWayvTheme(),
        home: const _Gallery(),
      ),
    );
    // The skeleton shimmers forever, so pump a fixed time instead of settling.
    await tester.pump(const Duration(seconds: 2));
    await expectLater(
      find.byType(_Gallery),
      matchesGoldenFile('goldens/gallery.png'),
    );
  }, tags: ['golden']);
}

class _Gallery extends StatelessWidget {
  const _Gallery();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: WayvColors.backgroundGradient,
        ),
        child: Stack(
          children: [
            ListView(
              padding: const EdgeInsets.fromLTRB(
                WayvSpace.page,
                56,
                WayvSpace.page,
                120,
              ),
              children: [
                Text('Good morning, Rohit', style: WayvText.secondary),
                const SizedBox(height: WayvSpace.xxs),
                Text('Your 8:10 ride\nis lined up', style: WayvText.displayM),
                const SizedBox(height: WayvSpace.md),
                const Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    WayvPill(
                      'Recurring Mon–Fri',
                      icon: Icons.repeat,
                      tone: PillTone.cyan,
                    ),
                    WayvPill(
                      'Verified campus',
                      icon: Icons.verified,
                      tone: PillTone.lime,
                    ),
                    WayvPill('Simulated', tone: PillTone.warning),
                  ],
                ),
                const SectionHeader(
                  'Best match',
                  actionLabel: 'See all',
                  onAction: _noop,
                ),
                WayvCard(
                  highlighted: true,
                  child: Row(
                    children: [
                      const ScoreRing(value: 0.87, label: 'Match'),
                      const SizedBox(width: WayvSpace.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Asha · Swift Dzire', style: WayvText.heading),
                            const SizedBox(height: WayvSpace.xxs),
                            Text(
                              'Pickup 08:14 · walk 180 m',
                              style: WayvText.secondary,
                            ),
                            const SizedBox(height: WayvSpace.sm),
                            RollingNumber(
                              value: 64,
                              format: RollingNumber.rupees,
                              style: WayvText.numberL,
                            ),
                            Text('your share', style: WayvText.caption),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: WayvSpace.sm),
                const WayvCard(
                  child: Column(
                    children: [
                      ScoreBar(
                        label: 'Route overlap',
                        value: 0.96,
                        valueText: '96%',
                      ),
                      ScoreBar(
                        label: 'Detour for driver',
                        value: 0.7,
                        valueText: '+3.0 min',
                      ),
                      ScoreBar(
                        label: 'Time fit',
                        value: 0.88,
                        valueText: '08:14',
                      ),
                      ScoreBar(
                        label: 'Driver reliability',
                        value: 0.95,
                        valueText: '95%',
                      ),
                    ],
                  ),
                ),
                const SectionHeader('Fare split'),
                const WayvCard(
                  child: Column(
                    children: [
                      MetricRow(
                        label: 'Fuel',
                        detail: '28.4 km · 1.9 l at ₹102.90',
                        value: '₹195',
                      ),
                      MetricRow(label: 'Toll + parking', value: '₹70'),
                      MetricRow(
                        label: 'Driver’s own share',
                        value: '₹101',
                        valueColor: WayvColors.textSecondary,
                      ),
                      MetricRow(
                        label: 'Priya',
                        detail: 'rides 26.1 km',
                        value: '₹100',
                        valueColor: WayvColors.textSecondary,
                      ),
                      Divider(),
                      MetricRow(
                        label: 'You pay Asha',
                        value: '₹64',
                        emphasize: true,
                        valueColor: WayvColors.cyan,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: WayvSpace.xl),
                WayvButton(
                  label: 'Confirm ride',
                  icon: Icons.check_rounded,
                  onPressed: () async {},
                ),
                const SizedBox(height: WayvSpace.sm),
                WayvButton(
                  label: 'Pay ₹64 via UPI',
                  variant: WayvButtonVariant.secondary,
                  onPressed: () async {},
                ),
                const SizedBox(height: WayvSpace.sm),
                WayvButton(
                  label: 'Simulate partner cancels',
                  variant: WayvButtonVariant.danger,
                  onPressed: () async {},
                ),
                const SizedBox(height: WayvSpace.xl),
                WayvSkeleton.card(),
                const SizedBox(
                  height: 220,
                  child: WayvEmptyState(
                    icon: Icons.route_outlined,
                    title: 'No rides yet',
                    message: 'Set your commute once and Wayv finds partners for you.',
                  ),
                ),
              ],
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 96,
              child: WayvTabShell(
                tabs: [
                  for (final (l, i) in [
                    ('Home', Icons.home_rounded),
                    ('Explore', Icons.explore_rounded),
                    ('Rides', Icons.directions_car_rounded),
                    ('Wallet', Icons.account_balance_wallet_rounded),
                    ('Profile', Icons.person_rounded),
                  ])
                    WayvTab(
                      label: l,
                      icon: i,
                      activeIcon: i,
                      builder: (_) => const SizedBox.shrink(),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void _noop() {}
