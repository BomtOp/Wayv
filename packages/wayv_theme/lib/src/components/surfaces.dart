import 'package:flutter/widgets.dart';

import '../tokens.dart';
import '../typography.dart';

/// Comic panel: white, ink outline, hard offset shadow. Tappable panels
/// press into their shadow.
class WayvCard extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  /// Pop-colour shadow and tint for the selected or recommended item.
  final bool highlighted;
  final bool raised;

  /// Fill override, e.g. a yellow hero panel.
  final Color? color;

  const WayvCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(WayvSpace.md),
    this.onTap,
    this.highlighted = false,
    this.raised = false,
    this.color,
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
    final depth = widget.raised || widget.highlighted ? 5.0 : 4.0;
    final d = _pressed ? 1.0 : depth;
    final card = AnimatedContainer(
      duration: WayvMotion.of(context, WayvMotion.fast),
      curve: WayvMotion.standard,
      padding: widget.padding,
      transform: Matrix4.translationValues(depth - d, depth - d, 0),
      decoration: BoxDecoration(
        color:
            widget.color ??
            (widget.highlighted ? WayvColors.cyanSoft : WayvColors.card),
        borderRadius: WayvRadius.lgAll,
        border: Border.all(color: WayvColors.ink, width: WayvStroke.regular),
        boxShadow: [
          BoxShadow(
            color: widget.highlighted ? WayvColors.cyan : WayvColors.ink,
            offset: Offset(d, d),
          ),
        ],
      ),
      child: widget.child,
    );
    final framed = Padding(
      padding: EdgeInsets.only(right: depth, bottom: depth),
      child: card,
    );
    if (widget.onTap == null) return framed;
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => _set(true),
        onTapUp: (_) => _set(false),
        onTapCancel: () => _set(false),
        onTap: widget.onTap,
        child: framed,
      ),
    );
  }
}

/// Panel that floats over a map or scene: a speech-bubble style box.
/// No blur, so it costs nothing on mid-range phones.
class GlassPanel extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final BorderRadius borderRadius;
  final Color color;

  const GlassPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(WayvSpace.md),
    this.borderRadius = WayvRadius.lgAll,
    this.color = WayvColors.card,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      margin: const EdgeInsets.only(right: 4, bottom: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: borderRadius,
        border: Border.all(color: WayvColors.ink, width: WayvStroke.regular),
        boxShadow: WayvShadows.card,
      ),
      child: child,
    );
  }
}

enum PillTone { neutral, cyan, lime, warning, danger }

/// Small status sticker: "Recurring", "Simulated", "Verified".
class WayvPill extends StatelessWidget {
  final String label;
  final IconData? icon;
  final PillTone tone;

  const WayvPill(
    this.label, {
    super.key,
    this.icon,
    this.tone = PillTone.neutral,
  });

  @override
  Widget build(BuildContext context) {
    final bg = switch (tone) {
      PillTone.neutral => WayvColors.card,
      PillTone.cyan => WayvColors.cyanSoft,
      PillTone.lime => WayvColors.lime,
      PillTone.warning => WayvColors.warningSoft,
      PillTone.danger => WayvColors.dangerSoft,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: WayvRadius.pillAll,
        border: Border.all(color: WayvColors.ink, width: WayvStroke.thin),
        boxShadow: WayvShadows.small,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: WayvColors.ink),
            const SizedBox(width: WayvSpace.xxs),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: WayvText.caption.copyWith(color: WayvColors.ink),
            ),
          ),
        ],
      ),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: emphasize ? WayvText.bodyStrong : WayvText.body,
                ),
                if (detail != null) ...[
                  const SizedBox(height: 2),
                  Text(detail!, style: WayvText.caption),
                ],
              ],
            ),
          ),
          const SizedBox(width: WayvSpace.md),
          Text(
            value,
            style:
                (emphasize
                        ? WayvText.numberM
                        : WayvText.numberS.copyWith(fontSize: 15))
                    .copyWith(color: valueColor ?? WayvColors.textPrimary),
          ),
        ],
      ),
    );
  }
}

/// Comic caption box above a group, with an optional action on the right.
class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  const SectionHeader(this.title, {super.key, this.actionLabel, this.onAction});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: WayvSpace.xl, bottom: WayvSpace.sm),
      child: Row(
        children: [
          Transform.rotate(
            angle: -0.02,
            child: Container(
              padding: const EdgeInsets.fromLTRB(8, 3, 8, 2),
              decoration: BoxDecoration(
                color: WayvColors.lime,
                border: Border.all(
                  color: WayvColors.ink,
                  width: WayvStroke.thin,
                ),
                boxShadow: WayvShadows.small,
              ),
              child: Text(title.toUpperCase(), style: WayvText.overline),
            ),
          ),
          const Spacer(),
          if (actionLabel != null && onAction != null)
            GestureDetector(
              onTap: onAction,
              child: Padding(
                padding: const EdgeInsets.all(WayvSpace.xxs),
                child: Text(
                  actionLabel!,
                  style: WayvText.caption.copyWith(
                    color: WayvColors.ink,
                    decoration: TextDecoration.underline,
                    decorationColor: WayvColors.cyan,
                    decorationThickness: 2.5,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
