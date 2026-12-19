import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wayv_theme/wayv_theme.dart';

import '../data/seed.dart';
import '../data/store.dart';
import '../widgets/common.dart';

/// Builds a UPI Intent link addressed to the driver's own UPI ID. The
/// rider's UPI app moves the money; the app never holds it.
Uri upiIntent(Payment p) => Uri(
  scheme: 'upi',
  host: 'pay',
  queryParameters: {
    'pa': p.payee.upiId ?? '',
    'pn': p.payee.name,
    'am': p.amount.toStringAsFixed(2),
    'cu': 'INR',
    'tn': 'Wayv ride share ${p.id}',
  },
);

Future<void> showPaySheet(BuildContext context, Payment p) async {
  final store = StoreScope.read(context);
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (ctx) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          WayvSpace.page,
          0,
          WayvSpace.page,
          WayvSpace.lg,
        ),
        child: _PaySheet(payment: p, store: store),
      ),
    ),
  );
}

class _PaySheet extends StatefulWidget {
  final Payment payment;
  final AppStore store;
  const _PaySheet({required this.payment, required this.store});
  @override
  State<_PaySheet> createState() => _PaySheetState();
}

class _PaySheetState extends State<_PaySheet> {
  bool _opened = false;
  String? _note;

  Future<void> _open() async {
    bool ok = false;
    try {
      ok = await launchUrl(
        upiIntent(widget.payment),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      ok = false;
    }
    if (!mounted) return;
    setState(() {
      _opened = true;
      _note = ok
          ? null
          : 'No UPI app opened on this device. You can still pay ${widget.payment.payee.upiId} manually.';
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.payment;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Avatar(p.payee, size: 44),
            const SizedBox(width: WayvSpace.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Pay ${p.payee.firstName}', style: WayvText.heading),
                  Text(p.payee.upiId ?? '', style: WayvText.caption),
                ],
              ),
            ),
            Text('₹${p.amount}', style: WayvText.numberL),
          ],
        ),
        const SizedBox(height: WayvSpace.md),
        WayvCard(
          child: Row(
            children: [
              const Icon(
                Icons.lock_rounded,
                size: 18,
                color: WayvColors.limeInk,
              ),
              const SizedBox(width: WayvSpace.sm),
              Expanded(
                child: Text(
                  'Opens your UPI app with the amount filled in. Money goes straight to ${p.payee.firstName}; $kAppName never holds it.',
                  style: WayvText.caption,
                ),
              ),
            ],
          ),
        ),
        if (_note != null) ...[
          const SizedBox(height: WayvSpace.sm),
          Text(
            _note!,
            style: WayvText.caption.copyWith(color: WayvColors.warning),
          ),
        ],
        const SizedBox(height: WayvSpace.lg),
        if (!_opened)
          WayvButton(
            label: 'Open UPI app',
            icon: Icons.open_in_new_rounded,
            onPressed: _open,
          )
        else ...[
          Text('Did the payment go through?', style: WayvText.bodyStrong),
          const SizedBox(height: WayvSpace.sm),
          Row(
            children: [
              Expanded(
                child: WayvButton(
                  label: 'Yes, mark paid',
                  compact: true,
                  onPressed: () async {
                    widget.store.markPaid(p);
                    Navigator.of(context).pop();
                  },
                ),
              ),
              const SizedBox(width: WayvSpace.xs),
              Expanded(
                child: WayvButton(
                  label: 'It failed',
                  compact: true,
                  variant: WayvButtonVariant.secondary,
                  onPressed: () async {
                    widget.store.markFailed(p);
                    Navigator.of(context).pop();
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: WayvSpace.xs),
          Text(
            'Status is what you confirm, so it shows as "marked paid", not bank-verified.',
            style: WayvText.caption,
          ),
        ],
      ],
    );
  }
}

/// Wallet tab: savings, payments to settle, history and disputes.
class WalletTab extends StatelessWidget {
  const WalletTab({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final pending = store.payments
        .where(
          (p) =>
              p.status == PaymentStatus.pending ||
              p.status == PaymentStatus.failed,
        )
        .toList();
    final history = store.payments.where((p) => !pending.contains(p)).toList();
    return ListView(
      padding: EdgeInsets.fromLTRB(
        WayvSpace.page,
        MediaQuery.paddingOf(context).top + WayvSpace.lg,
        WayvSpace.page,
        wayvTabBarHeight + WayvSpace.xl,
      ),
      children: [
        Text('WALLET', style: WayvText.displayM),
        const SizedBox(height: WayvSpace.md),
        Container(
          padding: const EdgeInsets.all(WayvSpace.lg),
          decoration: BoxDecoration(
            borderRadius: WayvRadius.lgAll,
            gradient: const LinearGradient(
              colors: [WayvColors.lime, WayvColors.lime],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(
              color: WayvColors.ink,
              width: WayvStroke.regular,
            ),
            boxShadow: WayvShadows.card,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('SAVED BY SHARING', style: WayvText.overline),
                    const SizedBox(height: WayvSpace.xs),
                    RollingNumber(
                      value: store.savedRupees,
                      format: RollingNumber.rupees,
                      style: WayvText.numberXL,
                    ),
                    const SizedBox(height: WayvSpace.xs),
                    Text(
                      'vs driving alone and paying for parking · ${store.sharedKm.round()} km shared',
                      style: WayvText.caption.copyWith(color: WayvColors.ink),
                    ),
                  ],
                ),
              ),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  ToyFigure(
                    look: Avatar.lookFor(store.me),
                    pose: ToyPose.cheer,
                    height: 104,
                    flip: true,
                  ),
                  const Positioned(
                    top: -8,
                    left: -10,
                    child: Doodle(DoodleKind.spark, size: 24),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SectionHeader('To settle'),
        if (pending.isEmpty)
          WayvCard(
            child: Row(
              children: [
                const Icon(
                  Icons.check_circle_rounded,
                  color: WayvColors.limeInk,
                ),
                const SizedBox(width: WayvSpace.sm),
                Text('All settled', style: WayvText.bodyStrong),
              ],
            ),
          ),
        for (final p in pending) ...[
          _PaymentTile(p: p, action: true),
          const SizedBox(height: WayvSpace.xs),
        ],
        const SectionHeader('History'),
        WayvCard(
          padding: const EdgeInsets.symmetric(
            horizontal: WayvSpace.md,
            vertical: WayvSpace.xxs,
          ),
          child: Column(
            children: [
              for (var i = 0; i < history.length; i++) ...[
                if (i > 0) const Divider(),
                _PaymentTile(p: history[i], flat: true),
              ],
            ],
          ),
        ),
        const SizedBox(height: WayvSpace.sm),
        Text(
          'Payments are made in your own UPI app. Statuses are what you or the driver confirmed.',
          style: WayvText.caption,
        ),
      ],
    );
  }
}

class _PaymentTile extends StatelessWidget {
  final Payment p;
  final bool action;
  final bool flat;
  const _PaymentTile({required this.p, this.action = false, this.flat = false});

  @override
  Widget build(BuildContext context) {
    final (label, tone) = switch (p.status) {
      PaymentStatus.pending => ('Pending', PillTone.warning),
      PaymentStatus.paid => ('Marked paid', PillTone.lime),
      PaymentStatus.failed => ('Failed', PillTone.danger),
      PaymentStatus.disputed => ('Under review', PillTone.warning),
      PaymentStatus.refunded => ('Adjusted · ride cancelled', PillTone.neutral),
    };
    final row = Padding(
      padding: EdgeInsets.symmetric(vertical: flat ? WayvSpace.sm : 0),
      child: Row(
        children: [
          Avatar(p.payee, size: 38),
          const SizedBox(width: WayvSpace.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${p.payee.firstName} · ${p.rideLabel}',
                  style: WayvText.bodyStrong,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                WayvPill(label, tone: tone),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('₹${p.amount}', style: WayvText.numberM),
              const SizedBox(height: 2),
              Text('${p.at.day} Dec', style: WayvText.caption),
            ],
          ),
        ],
      ),
    );
    if (flat) {
      return InkWell(onTap: () => _details(context), child: row);
    }
    return WayvCard(
      highlighted: action,
      onTap: () => _details(context),
      child: Column(
        children: [
          row,
          if (action) ...[
            const SizedBox(height: WayvSpace.md),
            WayvButton(
              label: 'Pay via UPI',
              compact: true,
              onPressed: () async => showPaySheet(context, p),
            ),
          ],
        ],
      ),
    );
  }

  void _details(BuildContext context) {
    final store = StoreScope.read(context);
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            WayvSpace.page,
            0,
            WayvSpace.page,
            WayvSpace.lg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('₹${p.amount} to ${p.payee.name}', style: WayvText.heading),
              const SizedBox(height: 4),
              Text(p.rideLabel, style: WayvText.caption),
              if (p.disputeReason != null) ...[
                const SizedBox(height: WayvSpace.sm),
                Text(
                  'Your concern: ${p.disputeReason}',
                  style: WayvText.secondary,
                ),
              ],
              if (p.adjustmentNote != null) ...[
                const SizedBox(height: WayvSpace.xs),
                Text(
                  'Resolution: ${p.adjustmentNote}',
                  style: WayvText.caption,
                ),
              ],
              const SizedBox(height: WayvSpace.lg),
              if (p.status == PaymentStatus.disputed ||
                  p.status == PaymentStatus.failed) ...[
                WayvButton(
                  label: 'Issue refund / adjust fare',
                  icon: Icons.currency_rupee_rounded,
                  onPressed: () async {
                    store.refundOrAdjust(
                      p,
                      note: 'Refund processed after fare review',
                    );
                    Navigator.of(ctx).pop();
                  },
                ),
                const SizedBox(height: WayvSpace.xs),
              ],
              if (p.status != PaymentStatus.disputed &&
                  p.status != PaymentStatus.refunded)
                WayvButton(
                  label: 'Raise a fare concern',
                  icon: Icons.flag_rounded,
                  variant: WayvButtonVariant.secondary,
                  onPressed: () async {
                    Navigator.of(ctx).pop();
                    await _dispute(context, store);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _dispute(BuildContext context, AppStore store) async {
    const reasons = [
      'Charged for a detour I didn\'t take',
      'Ride was cancelled',
      'Paid twice',
      'Other',
    ];
    await showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            WayvSpace.page,
            0,
            WayvSpace.page,
            WayvSpace.lg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('What went wrong?', style: WayvText.heading),
              const SizedBox(height: WayvSpace.sm),
              for (final r in reasons)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(r, style: WayvText.body),
                  trailing: const Icon(
                    Icons.chevron_right_rounded,
                    color: WayvColors.textMuted,
                  ),
                  onTap: () {
                    store.dispute(p, r);
                    Navigator.of(ctx).pop();
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}
