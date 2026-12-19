import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'tokens.dart';
import 'typography.dart';

/// The app's only ThemeData. Material widgets that slip through still match
/// the brief instead of showing stock component-library styling.
ThemeData buildWayvTheme() {
  const scheme = ColorScheme(
    brightness: Brightness.dark,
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
    outline: WayvColors.borderStrong,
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
    borderSide: const BorderSide(color: WayvColors.border),
  );

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: scheme,
    scaffoldBackgroundColor: WayvColors.background,
    canvasColor: WayvColors.background,
    fontFamily: 'Inter',
    textTheme: textTheme,
    splashFactory: NoSplash.splashFactory,
    highlightColor: Colors.transparent,
    dividerTheme: const DividerThemeData(color: WayvColors.border, thickness: 1, space: 1),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: WayvText.heading,
      iconTheme: const IconThemeData(color: WayvColors.textPrimary),
      systemOverlayStyle: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: WayvColors.background,
      ),
    ),
    iconTheme: const IconThemeData(color: WayvColors.textPrimary, size: 22),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: WayvColors.card,
      contentPadding: const EdgeInsets.symmetric(horizontal: WayvSpace.md, vertical: WayvSpace.md),
      hintStyle: WayvText.body.copyWith(color: WayvColors.textMuted),
      labelStyle: WayvText.secondary,
      border: inputBorder,
      enabledBorder: inputBorder,
      focusedBorder: inputBorder.copyWith(
          borderSide: const BorderSide(color: WayvColors.cyan, width: 1.5)),
      errorBorder: inputBorder.copyWith(borderSide: const BorderSide(color: WayvColors.danger)),
      focusedErrorBorder: inputBorder.copyWith(
          borderSide: const BorderSide(color: WayvColors.danger, width: 1.5)),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: WayvColors.surface,
      modalBackgroundColor: WayvColors.surface,
      showDragHandle: true,
      dragHandleColor: WayvColors.borderStrong,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(WayvRadius.xl)),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: WayvColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: WayvRadius.lgAll),
      titleTextStyle: WayvText.heading,
      contentTextStyle: WayvText.secondary,
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: WayvColors.cardRaised,
      contentTextStyle: WayvText.body,
      behavior: SnackBarBehavior.floating,
      shape: const RoundedRectangleBorder(borderRadius: WayvRadius.mdAll),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.selected) ? WayvColors.onAccent : WayvColors.textSecondary),
      trackColor: WidgetStateProperty.resolveWith((s) =>
          s.contains(WidgetState.selected) ? WayvColors.cyan : WayvColors.card),
      trackOutlineColor: WidgetStateProperty.all(WayvColors.border),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: WayvColors.cyan,
      linearTrackColor: WayvColors.card,
      circularTrackColor: Colors.transparent,
    ),
    pageTransitionsTheme: const PageTransitionsTheme(builders: {
      TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
    }),
  );
}
