import 'dart:ui' show ImageFilter;

import 'package:flutter/widgets.dart';

import '../tokens.dart';
import '../typography.dart';

/// Standard content surface. Tappable cards press down slightly.
class WayvCard extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  /// Cyan outline for the selected or recommended item.
  final bool highlighted;
  final bool raised;

  const WayvCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(WayvSpace.md),
    this.onTap,
    this.highlighted = false,
    this.raised = false,
  });

  @override
  State<WayvCard> createState() => _WayvCardState();
}

class _WayvCardState extends State<WayvCard> {
  bool _pressed = false;

  void _set(bool v) {
    if (widget.onTap != null && _pressed != v) setState(() => _pressed = v);
  }

  @override
  Widget build(BuildContext context) {
    final card = AnimatedContainer(
      duration: WayvMotion.of(context, WayvMotion.fast),
      curve: WayvMotion.standard,
      padding: widget.padding,
      decoration: BoxDecoration(
        color: _pressed
            ? WayvColors.cardRaised
            : (widget.raised ? WayvColors.cardRaised : WayvColors.card),
        borderRadius: WayvRadius.lgAll,
        border: Border.all(
          color: widget.highlighted ? WayvColors.cyan.withValues(alpha: 0.55) : WayvColors.border,
          width: widget.highlighted ? 1.2 : 1,
        ),
        boxShadow: widget.raised ? WayvShadows.card : null,
      ),
      child: widget.child,
    );
    if (widget.onTap == null) return card;
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => _set(true),
        onTapUp: (_) => _set(false),
        onTapCancel: () => _set(false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _pressed ? 0.985 : 1,
          duration: WayvMotion.of(context, WayvMotion.fast),
          curve: WayvMotion.standard,
          child: card,
        ),
      ),
    );
  }
}

/// Frosted panel for content floating over a map or imagery. Use at most
/// one or two per screen; the brief asks for subtle glass, not glass
/// everywhere.
class GlassPanel extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final BorderRadius borderRadius;

  const GlassPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(WayvSpace.md),
    this.borderRadius = WayvRadius.lgAll,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: WayvColors.surface.withValues(alpha: 0.72),
            borderRadius: borderRadius,
            border: Border.all(color: const Color(0x14FFFFFF)),
          ),
          child: child,
        ),
      ),
    );
  }
}

enum PillTone { neutral, cyan, lime, warning, danger }

/// Small status label: "Recurring", "Simulated", "Verified".
class WayvPill extends StatelessWidget {
  final String label;
  final IconData? icon;
  final PillTone tone;

  const WayvPill(this.label, {super.key, this.icon, this.tone = PillTone.neutral});

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = switch (tone) {
      PillTone.neutral => (WayvColors.cardRaised, WayvColors.textSecondary),
      PillTone.cyan => (WayvColors.cyanSoft, WayvColors.cyan),
      PillTone.lime => (WayvColors.limeSoft, WayvColors.lime),
      PillTone.warning => (const Color(0x1FF2C46D), WayvColors.warning),
      PillTone.danger => (const Color(0x1FF2777A), WayvColors.danger),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: bg, borderRadius: WayvRadius.pillAll),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        if (icon != null) ...[
          Icon(icon, size: 13, color: fg),
          const SizedBox(width: WayvSpace.xxs),
        ],
        Text(label, style: WayvText.caption.copyWith(color: fg)),
      ]),
    );
  }
}

/// Label on the left, tabular value on the right. Used in every breakdown.
class MetricRow extends StatelessWidget {
  final String label;
  final String value;
  final String? detail;
  final Color? valueColor;
  final bool emphasize;

  const MetricRow({
    super.key,
    required this.label,
    required this.value,
    this.detail,
    this.valueColor,
    this.emphasize = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: WayvSpace.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(label, style: emphasize ? WayvText.bodyStrong : WayvText.body),
              if (detail != null) ...[
                const SizedBox(height: 2),
                Text(detail!, style: WayvText.caption),
              ],
            ]),
          ),
          const SizedBox(width: WayvSpace.md),
          Text(
            value,
            style: (emphasize ? WayvText.numberM : WayvText.numberS.copyWith(fontSize: 15))
                .copyWith(color: valueColor ?? WayvColors.textPrimary),
          ),
        ],
      ),
    );
  }
}

/// Upper-case label above a group, with an optional action on the right.
class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  const SectionHeader(this.title, {super.key, this.actionLabel, this.onAction});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: WayvSpace.xl, bottom: WayvSpace.sm),
      child: Row(children: [
        Expanded(child: Text(title.toUpperCase(), style: WayvText.overline)),
        if (actionLabel != null && onAction != null)
          GestureDetector(
            onTap: onAction,
            child: Padding(
              padding: const EdgeInsets.all(WayvSpace.xxs),
              child: Text(actionLabel!, style: WayvText.caption.copyWith(color: WayvColors.cyan)),
            ),
          ),
      ]),
    );
  }
}
