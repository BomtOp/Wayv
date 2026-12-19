import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../tokens.dart';
import '../typography.dart';
import 'surfaces.dart';

class WayvTab {
  final String label;
  final IconData icon;
  final IconData activeIcon;
  final WidgetBuilder builder;

  const WayvTab({
    required this.label,
    required this.icon,
    required this.activeIcon,
    required this.builder,
  });
}

/// The five-destination shell from the brief (Home, Explore, Rides,
/// Wallet, Profile). Floating glass bar with a sliding indicator; each tab
/// keeps its state when you switch away.
class WayvTabShell extends StatefulWidget {
  final List<WayvTab> tabs;
  final int initialIndex;
  final ValueChanged<int>? onChanged;

  const WayvTabShell({
    super.key,
    required this.tabs,
    this.initialIndex = 0,
    this.onChanged,
  }) : assert(tabs.length >= 2 && tabs.length <= 5);

  @override
  State<WayvTabShell> createState() => WayvTabShellState();
}

class WayvTabShellState extends State<WayvTabShell> {
  late int _index = widget.initialIndex;
  late final List<Widget?> _built = List.filled(widget.tabs.length, null);

  int get index => _index;

  /// Switch tab from code, e.g. after confirming a ride jump to Rides.
  void select(int i) {
    if (i == _index) return;
    HapticFeedback.selectionClick();
    setState(() => _index = i);
    widget.onChanged?.call(i);
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    _built[_index] ??= Builder(builder: widget.tabs[_index].builder);

    return ColoredBox(
      color: WayvColors.background,
      child: Stack(
        children: [
          Positioned.fill(
            child: IndexedStack(
              index: _index,
              children: [
                for (var i = 0; i < widget.tabs.length; i++)
                  _built[i] ?? const SizedBox.shrink(),
              ],
            ),
          ),
          Positioned(
            left: WayvSpace.md,
            right: WayvSpace.md,
            bottom: bottomInset + WayvSpace.sm,
            child: _Bar(tabs: widget.tabs, index: _index, onTap: select),
          ),
        ],
      ),
    );
  }
}

/// Height the floating bar covers, so scrolling content can pad its bottom.
const double wayvTabBarHeight = 68 + WayvSpace.sm * 2;

class _Bar extends StatelessWidget {
  final List<WayvTab> tabs;
  final int index;
  final ValueChanged<int> onTap;

  const _Bar({required this.tabs, required this.index, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final duration = WayvMotion.of(context, WayvMotion.medium);
    return GlassPanel(
      padding: const EdgeInsets.all(6),
      borderRadius: WayvRadius.xlAll,
      child: SizedBox(
        height: 56,
        child: LayoutBuilder(
          builder: (context, c) {
            final w = c.maxWidth / tabs.length;
            return Stack(
              children: [
                AnimatedPositioned(
                  duration: duration,
                  curve: WayvMotion.emphasized,
                  left: w * index,
                  top: 0,
                  bottom: 0,
                  width: w,
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 3,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: WayvColors.lime,
                      borderRadius: WayvRadius.lgAll,
                      border: Border.all(
                        color: WayvColors.ink,
                        width: WayvStroke.regular,
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    for (var i = 0; i < tabs.length; i++)
                      Expanded(
                        child: Semantics(
                          selected: i == index,
                          button: true,
                          label: tabs[i].label,
                          excludeSemantics: true,
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () => onTap(i),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AnimatedScale(
                                  duration: duration,
                                  curve: WayvMotion.bouncy,
                                  scale: i == index ? 1.18 : 1,
                                  child: Icon(
                                    i == index
                                        ? tabs[i].activeIcon
                                        : tabs[i].icon,
                                    key: ValueKey(i == index),
                                    size: 22,
                                    color: i == index
                                        ? WayvColors.ink
                                        : WayvColors.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                AnimatedDefaultTextStyle(
                                  duration: duration,
                                  style: WayvText.caption.copyWith(
                                    fontSize: 11.5,
                                    color: i == index
                                        ? WayvColors.ink
                                        : WayvColors.textMuted,
                                  ),
                                  child: Text(
                                    tabs[i].label,
                                    maxLines: 1,
                                    overflow: TextOverflow.fade,
                                    softWrap: false,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
