import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'components/transitions.dart';
import 'tokens.dart';
import 'typography.dart';

/// The app's only ThemeData. Material widgets that slip through still match
/// the brief instead of showing stock component-library styling.
ThemeData buildWayvTheme() {
  const scheme = ColorScheme(
    brightness: Brightness.light,
    primary: WayvColors.cyan,
    onPrimary: WayvColors.onAccent,
    secondary: WayvColors.lime,
    onSecondary: WayvColors.onAccent,
    error: WayvColors.danger,
    onError: WayvColors.onAccent,
    surface: WayvColors.surface,
    onSurface: WayvColors.textPrimary,
    onSurfaceVariant: WayvColors.textSecondary,
    surfaceContainerLowest: WayvColors.background,
    surfaceContainerLow: WayvColors.surface,
    surfaceContainer: WayvColors.card,
    surfaceContainerHigh: WayvColors.cardRaised,
    outline: WayvColors.ink,
    outlineVariant: WayvColors.border,
  );

  final textTheme = TextTheme(
    displayLarge: WayvText.displayL,
    displayMedium: WayvText.displayM,
    headlineSmall: WayvText.title,
    titleLarge: WayvText.title,
    titleMedium: WayvText.heading,
    bodyLarge: WayvText.bodyL,
    bodyMedium: WayvText.body,
    bodySmall: WayvText.secondary,
    labelLarge: WayvText.button,
    labelMedium: WayvText.caption,
    labelSmall: WayvText.overline,
  );

  final inputBorder = OutlineInputBorder(
    borderRadius: WayvRadius.mdAll,
    borderSide: const BorderSide(
      color: WayvColors.ink,
      width: WayvStroke.regular,
    ),
  );

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: scheme,
    scaffoldBackgroundColor: WayvColors.background,
    canvasColor: WayvColors.background,
    // Package fonts register as packages/<pkg>/<family>.
    fontFamily: 'packages/wayv_theme/ComicNeue',
    textTheme: textTheme,
    splashFactory: NoSplash.splashFactory,
    highlightColor: Colors.transparent,
    dividerTheme: const DividerThemeData(
      color: WayvColors.border,
      thickness: 1.5,
      space: 1.5,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: WayvText.heading,
      iconTheme: const IconThemeData(color: WayvColors.textPrimary),
      systemOverlayStyle: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: WayvColors.background,
      ),
    ),
    iconTheme: const IconThemeData(color: WayvColors.textPrimary, size: 22),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: WayvColors.card,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: WayvSpace.md,
        vertical: WayvSpace.md,
      ),
      hintStyle: WayvText.body.copyWith(color: WayvColors.textMuted),
      labelStyle: WayvText.secondary,
      border: inputBorder,
      enabledBorder: inputBorder,
      focusedBorder: inputBorder.copyWith(
        borderSide: const BorderSide(
          color: WayvColors.cyan,
          width: WayvStroke.bold,
        ),
      ),
      errorBorder: inputBorder.copyWith(
        borderSide: const BorderSide(
          color: WayvColors.danger,
          width: WayvStroke.regular,
        ),
      ),
      focusedErrorBorder: inputBorder.copyWith(
        borderSide: const BorderSide(
          color: WayvColors.danger,
          width: WayvStroke.bold,
        ),
      ),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: WayvColors.surface,
      modalBackgroundColor: WayvColors.surface,
      showDragHandle: true,
      dragHandleColor: WayvColors.ink,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: WayvColors.ink, width: WayvStroke.regular),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(WayvRadius.xl),
        ),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: WayvColors.surface,
      shape: const RoundedRectangleBorder(
        side: BorderSide(color: WayvColors.ink, width: WayvStroke.regular),
        borderRadius: WayvRadius.lgAll,
      ),
      titleTextStyle: WayvText.heading,
      contentTextStyle: WayvText.secondary,
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: WayvColors.lime,
      contentTextStyle: WayvText.bodyStrong,
      behavior: SnackBarBehavior.floating,
      shape: const RoundedRectangleBorder(
        side: BorderSide(color: WayvColors.ink, width: WayvStroke.regular),
        borderRadius: WayvRadius.mdAll,
      ),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected)
            ? WayvColors.card
            : WayvColors.textMuted,
      ),
      trackColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected)
            ? WayvColors.cyan
            : WayvColors.card,
      ),
      trackOutlineColor: WidgetStateProperty.all(WayvColors.ink),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: WayvColors.cyan,
      linearTrackColor: WayvColors.surface,
      circularTrackColor: Colors.transparent,
    ),
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: ComicPageTransitionsBuilder(),
        TargetPlatform.iOS: ComicPageTransitionsBuilder(),
        TargetPlatform.macOS: ComicPageTransitionsBuilder(),
        TargetPlatform.linux: ComicPageTransitionsBuilder(),
      },
    ),
  );
}
