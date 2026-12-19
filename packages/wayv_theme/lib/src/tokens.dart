import 'package:flutter/widgets.dart';

/// Colour tokens from the master brief: midnight + electric cyan.
/// Screens use these names, never raw hex values.
abstract final class WayvColors {
  // Surfaces, darkest to lightest.
  static const background = Color(0xFF0B1018);
  static const surface = Color(0xFF111A27);
  static const card = Color(0xFF172333);
  static const cardRaised = Color(0xFF1C2A3D);

  // Accents.
  static const cyan = Color(0xFF52E5E0);
  static const lime = Color(0xFFB6F36B);

  // Text.
  static const textPrimary = Color(0xFFF4F7FA);
  static const textSecondary = Color(0xFF96A5B5);
  static const textMuted = Color(0xFF64748A);

  /// Text and icons drawn on a cyan or lime fill.
  static const onAccent = Color(0xFF071318);

  // Borders: subtle dark blue-grey.
  static const border = Color(0xFF223246);
  static const borderStrong = Color(0xFF2E425B);

  // Status. Kept muted so they don't compete with the accents.
  static const success = Color(0xFF6FE3A1);
  static const warning = Color(0xFFF2C46D);
  static const danger = Color(0xFFF2777A);

  /// Faint cyan wash for selected states and focus rings.
  static const cyanSoft = Color(0x1F52E5E0);
  static const limeSoft = Color(0x1FB6F36B);

  /// The one approved gradient: cyan to lime, for the signature moment and
  /// primary progress only.
  static const accentGradient = LinearGradient(
    colors: [cyan, lime],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  /// Depth gradient for full-screen backgrounds.
  static const backgroundGradient = LinearGradient(
    colors: [Color(0xFF0E1622), background],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}

/// 4-point spacing scale. Use only these values for padding and gaps.
abstract final class WayvSpace {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;

  /// Horizontal page margin.
  static const double page = 20;
}

/// One radius scale for every surface, so geometry stays consistent.
abstract final class WayvRadius {
  static const double sm = 10;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double pill = 999;

  static const BorderRadius smAll = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius mdAll = BorderRadius.all(Radius.circular(md));
  static const BorderRadius lgAll = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius xlAll = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius pillAll = BorderRadius.all(Radius.circular(pill));
}

/// Layered, low-contrast shadows. Dark UIs read depth from surface colour
/// first; shadows only separate floating layers.
abstract final class WayvShadows {
  static const List<BoxShadow> card = [
    BoxShadow(color: Color(0x66000000), blurRadius: 24, offset: Offset(0, 12)),
    BoxShadow(color: Color(0x33000000), blurRadius: 4, offset: Offset(0, 1)),
  ];
  static const List<BoxShadow> floating = [
    BoxShadow(color: Color(0x80000000), blurRadius: 40, offset: Offset(0, 20)),
    BoxShadow(color: Color(0x40000000), blurRadius: 8, offset: Offset(0, 2)),
  ];

  /// Soft cyan halo for the single focused element on a screen.
  static const List<BoxShadow> accentGlow = [
    BoxShadow(color: Color(0x3352E5E0), blurRadius: 24, spreadRadius: -4),
  ];
}

/// Motion standards. Every animation picks from these.
abstract final class WayvMotion {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration medium = Duration(milliseconds: 280);
  static const Duration slow = Duration(milliseconds: 450);

  /// Count-ups, score rings, progress.
  static const Duration reveal = Duration(milliseconds: 900);

  /// The route-convergence moment.
  static const Duration signature = Duration(milliseconds: 2400);

  static const Curve standard = Curves.easeOutCubic;
  static const Curve emphasized = Cubic(0.2, 0.0, 0.0, 1.0);
  static const Curve exit = Curves.easeInCubic;

  /// Scale a button drops to while pressed.
  static const double pressScale = 0.96;

  /// True when the user asked the OS to reduce motion. Animations must then
  /// jump to their end state.
  static bool reduced(BuildContext context) =>
      MediaQuery.maybeDisableAnimationsOf(context) ?? false;

  /// [d], or zero under reduced motion.
  static Duration of(BuildContext context, Duration d) =>
      reduced(context) ? Duration.zero : d;
}
