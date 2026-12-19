import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wayv_theme/wayv_theme.dart';

import 'data/seed.dart';
import 'data/store.dart';
import 'screens/onboarding.dart';

/// Root of the ROUTIQ app. main.dart only needs `runApp(RoutiqApp())`.
class RoutiqApp extends StatefulWidget {
  final Widget? home;
  final AppStore? store;
  const RoutiqApp({super.key, this.home, this.store});

  @override
  State<RoutiqApp> createState() => _RoutiqAppState();
}

class _RoutiqAppState extends State<RoutiqApp> {
  late final AppStore _store = widget.store ?? AppStore();

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: WayvColors.background,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StoreScope(
      store: _store,
      child: MaterialApp(
        title: kAppName,
        debugShowCheckedModeBanner: false,
        theme: buildWayvTheme().copyWith(
          segmentedButtonTheme: SegmentedButtonThemeData(
            style: ButtonStyle(
              textStyle: WidgetStatePropertyAll(
                WayvText.bodyStrong.copyWith(fontSize: 14),
              ),
              backgroundColor: WidgetStateProperty.resolveWith(
                (s) => s.contains(WidgetState.selected)
                    ? WayvColors.lime
                    : WayvColors.card,
              ),
              foregroundColor: const WidgetStatePropertyAll(WayvColors.ink),
              side: const WidgetStatePropertyAll(
                BorderSide(color: WayvColors.ink, width: WayvStroke.regular),
              ),
            ),
          ),
          sliderTheme: const SliderThemeData(
            activeTrackColor: WayvColors.cyan,
            inactiveTrackColor: WayvColors.surface,
            thumbColor: WayvColors.lime,
            overlayColor: WayvColors.cyanSoft,
          ),
        ),
        home: widget.home ?? const SplashScreen(),
      ),
    );
  }
}
