import 'package:flutter/widgets.dart';

import '../tokens.dart';
import '../typography.dart';
import 'button.dart';

/// Shimmering placeholder for content that is loading. Static under
/// reduced motion.
class WayvSkeleton extends StatefulWidget {
  final double? width;
  final double height;
  final BorderRadius borderRadius;

  const WayvSkeleton({
    super.key,
    this.width,
    this.height = 16,
    this.borderRadius = WayvRadius.smAll,
  });

  /// A card-shaped stack of lines, for list loading.
  static Widget card({Key? key}) => Container(
    key: key,
    padding: const EdgeInsets.all(WayvSpace.md),
    decoration: BoxDecoration(
      color: WayvColors.card,
      borderRadius: WayvRadius.lgAll,
      border: Border.all(color: WayvColors.ink, width: WayvStroke.regular),
    ),
    child: const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            WayvSkeleton(
              width: 44,
              height: 44,
              borderRadius: WayvRadius.pillAll,
            ),
            SizedBox(width: WayvSpace.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  WayvSkeleton(width: 140, height: 14),
                  SizedBox(height: WayvSpace.xs),
                  WayvSkeleton(width: 90, height: 12),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: WayvSpace.md),
        WayvSkeleton(height: 12),
        SizedBox(height: WayvSpace.xs),
        WayvSkeleton(width: 200, height: 12),
      ],
    ),
  );

  @override
  State<WayvSkeleton> createState() => _WayvSkeletonState();
}

class _WayvSkeletonState extends State<WayvSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (WayvMotion.reduced(context)) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Loading',
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final t = _c.value * 3 - 1; // sweep from -1 to 2
          return Container(
            width: widget.width,
            height: widget.height,
            decoration: BoxDecoration(
              borderRadius: widget.borderRadius,
              gradient: LinearGradient(
                begin: Alignment(t - 1, 0),
                end: Alignment(t + 1, 0),
                colors: const [
                  WayvColors.surface,
                  WayvColors.limeSoft,
                  WayvColors.surface,
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Shared layout for empty, error and success messages.
class _MessageState extends StatelessWidget {
  final IconData icon;
  final Color tint;
  final String title;
  final String? message;
  final String? actionLabel;
  final Future<void> Function()? onAction;

  const _MessageState({
    required this.icon,
    required this.tint,
    required this.title,
    this.message,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(WayvSpace.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: tint,
                shape: BoxShape.circle,
                border: Border.all(
                  color: WayvColors.ink,
                  width: WayvStroke.regular,
                ),
                boxShadow: WayvShadows.small,
              ),
              child: Icon(icon, color: WayvColors.ink, size: 28),
            ),
            const SizedBox(height: WayvSpace.lg),
            Text(title, style: WayvText.heading, textAlign: TextAlign.center),
            if (message != null) ...[
              const SizedBox(height: WayvSpace.xs),
              Text(
                message!,
                style: WayvText.secondary,
                textAlign: TextAlign.center,
              ),
            ],
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: WayvSpace.xl),
              WayvButton(
                label: actionLabel!,
                onPressed: onAction,
                expand: false,
                variant: WayvButtonVariant.secondary,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class WayvEmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? message;
  final String? actionLabel;
  final Future<void> Function()? onAction;

  const WayvEmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.message,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) => _MessageState(
    icon: icon,
    tint: WayvColors.textSecondary,
    title: title,
    message: message,
    actionLabel: actionLabel,
    onAction: onAction,
  );
}

class WayvErrorState extends StatelessWidget {
  final String title;
  final String? message;
  final Future<void> Function()? onRetry;
  final IconData icon;

  const WayvErrorState({
    super.key,
    this.title = 'Something went wrong',
    this.message,
    this.onRetry,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) => _MessageState(
    icon: icon,
    tint: WayvColors.danger,
    title: title,
    message: message,
    actionLabel: onRetry == null ? null : 'Try again',
    onAction: onRetry,
  );
}

class WayvSuccessState extends StatelessWidget {
  final String title;
  final String? message;
  final String? actionLabel;
  final Future<void> Function()? onAction;
  final IconData icon;

  const WayvSuccessState({
    super.key,
    required this.title,
    required this.icon,
    this.message,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) => _MessageState(
    icon: icon,
    tint: WayvColors.lime,
    title: title,
    message: message,
    actionLabel: actionLabel,
    onAction: onAction,
  );
}

/// Loads [future] and shows the matching state: skeleton while loading,
/// error with retry, empty, or the data. Every list screen uses this so no
/// screen ships without its loading, empty and error states.
class WayvAsyncView<T> extends StatefulWidget {
  final Future<T> Function() load;
  final Widget Function(BuildContext context, T data) builder;
  final bool Function(T data)? isEmpty;
  final Widget empty;
  final Widget? loading;
  final IconData errorIcon;

  const WayvAsyncView({
    super.key,
    required this.load,
    required this.builder,
    required this.empty,
    required this.errorIcon,
    this.isEmpty,
    this.loading,
  });

  @override
  State<WayvAsyncView<T>> createState() => _WayvAsyncViewState<T>();
}

class _WayvAsyncViewState<T> extends State<WayvAsyncView<T>> {
  late Future<T> _future = widget.load();

  Future<void> _retry() async {
    final next = widget.load();
    setState(() {
      _future = next;
    });
    await next.then((_) {}, onError: (_) {});
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: _future,
      builder: (context, snap) {
        final Widget child;
        if (snap.connectionState != ConnectionState.done) {
          child =
              widget.loading ??
              ListView(
                padding: const EdgeInsets.all(WayvSpace.page),
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  for (var i = 0; i < 3; i++) ...[
                    WayvSkeleton.card(),
                    const SizedBox(height: WayvSpace.sm),
                  ],
                ],
              );
        } else if (snap.hasError) {
          child = WayvErrorState(
            icon: widget.errorIcon,
            message: 'Check your connection and try again.',
            onRetry: _retry,
          );
        } else if (widget.isEmpty?.call(snap.data as T) ?? false) {
          child = widget.empty;
        } else {
          child = widget.builder(context, snap.data as T);
        }
        return AnimatedSwitcher(
          duration: WayvMotion.of(context, WayvMotion.medium),
          child: KeyedSubtree(
            key: ValueKey(snap.connectionState.name + snap.hasError.toString()),
            child: child,
          ),
        );
      },
    );
  }
}
