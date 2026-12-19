import 'package:flutter/widgets.dart';

import 'tokens.dart';

const _pkg = 'wayv_theme';

TextStyle _display(double size, FontWeight w, {double height = 1.15, double spacing = -0.5}) =>
    TextStyle(
      fontFamily: 'SpaceGrotesk',
      package: _pkg,
      fontSize: size,
      fontWeight: w,
      fontVariations: [FontVariation('wght', w.value.toDouble())],
      height: height,
      letterSpacing: spacing,
      color: WayvColors.textPrimary,
    );

TextStyle _body(double size, FontWeight w, {double height = 1.45, double spacing = 0, Color? color}) =>
    TextStyle(
      fontFamily: 'Inter',
      package: _pkg,
      fontSize: size,
      fontWeight: w,
      fontVariations: [FontVariation('wght', w.value.toDouble())],
      height: height,
      letterSpacing: spacing,
      color: color ?? WayvColors.textPrimary,
    );

/// Type scale from the brief: Space Grotesk for display, Inter for body,
/// tabular numerals for every number that changes or is compared.
/// Sizes stay restrained; only one display style per screen.
abstract final class WayvText {
  static final displayL = _display(40, FontWeight.w600, height: 1.05, spacing: -1.2);
  static final displayM = _display(32, FontWeight.w600, height: 1.1, spacing: -0.8);
  static final title = _display(24, FontWeight.w600, spacing: -0.4);
  static final heading = _display(19, FontWeight.w600, height: 1.25, spacing: -0.2);

  static final bodyL = _body(17, FontWeight.w400);
  static final body = _body(15, FontWeight.w400);
  static final bodyStrong = _body(15, FontWeight.w600);
  static final secondary = _body(14, FontWeight.w400, color: WayvColors.textSecondary);
  static final caption = _body(12, FontWeight.w500, height: 1.35, spacing: 0.1, color: WayvColors.textSecondary);

  /// Upper-case section labels.
  static final overline = _body(11, FontWeight.w600, height: 1.2, spacing: 1.2, color: WayvColors.textMuted);
  static final button = _body(16, FontWeight.w600, height: 1.2, spacing: 0.1);

  static const _tabular = [FontFeature.tabularFigures()];

  /// Large numbers: scores, rupees, minutes.
  static final numberXL = _display(48, FontWeight.w600, height: 1.0, spacing: -1.5)
      .copyWith(fontFeatures: _tabular);
  static final numberL = _display(28, FontWeight.w600, height: 1.05, spacing: -0.6)
      .copyWith(fontFeatures: _tabular);
  static final numberM = _body(17, FontWeight.w600, height: 1.2).copyWith(fontFeatures: _tabular);
  static final numberS = _body(13, FontWeight.w600, height: 1.2).copyWith(fontFeatures: _tabular);
}
