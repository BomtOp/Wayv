import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/demo_seed_service.dart';

/// Cost-share payment tracking, disputes, refunds & fare adjustments (PS-2).
class WalletEndpoint extends Endpoint {
  Future<WalletDto> getWallet(Session session, String userKey) async {
    await DemoSeedService.ensureSeeded(session);
    final profile = await CommuterProfile.db.findFirstRow(
      session,
      where: (t) => t.userKey.equals(userKey),
    );
    final payments = await PaymentRecord.db.find(
      session,
      where: (t) => t.payerUserKey.equals(userKey),
      orderBy: (t) => t.createdAt.desc(),
      limit: 50,
    );
    return WalletDto(
      savedRupees: profile?.savedRupees ?? 0,
      sharedKm: profile?.sharedKm ?? 0,
      payments: payments,
    );
  }

  Future<PaymentRecord> markPaid(Session session, int paymentId) async {
    final p = await PaymentRecord.db.findById(session, paymentId);
    if (p == null) throw ArgumentError('Payment not found');
    final updated = await PaymentRecord.db.updateRow(
      session,
      p.copyWith(status: 'paid'),
    );
    await AppNotificationRecord.db.insertRow(
      session,
      AppNotificationRecord(
        userKey: p.payerUserKey,
        iconKey: 'payment',
        title: 'Marked paid',
        body:
            '₹${p.amount} to ${p.payeeName.split(' ').first}. Confirmed by you.',
      ),
    );
    return updated;
  }

  Future<PaymentRecord> markFailed(Session session, int paymentId) async {
    final p = await PaymentRecord.db.findById(session, paymentId);
    if (p == null) throw ArgumentError('Payment not found');
    return PaymentRecord.db.updateRow(session, p.copyWith(status: 'failed'));
  }

  Future<PaymentRecord> raiseDispute(
    Session session,
    int paymentId,
    String reason,
  ) async {
    final p = await PaymentRecord.db.findById(session, paymentId);
    if (p == null) throw ArgumentError('Payment not found');
    final updated = await PaymentRecord.db.updateRow(
      session,
      p.copyWith(status: 'disputed', disputeReason: reason),
    );
    await AppNotificationRecord.db.insertRow(
      session,
      AppNotificationRecord(
        userKey: p.payerUserKey,
        iconKey: 'flag',
        title: 'Fare concern raised',
        body:
            'Sent to ${p.payeeName.split(' ').first} with the full breakdown.',
      ),
    );
    return updated;
  }

  /// Processes a refund or fare adjustment for a disputed or cancelled ride (PS-2).
  Future<PaymentRecord> refundOrAdjust(
    Session session,
    int paymentId, {
    int? adjustedAmount,
    required String note,
  }) async {
    final p = await PaymentRecord.db.findById(session, paymentId);
    if (p == null) throw ArgumentError('Payment not found');
    final nextAmount = adjustedAmount ?? p.amount;
    final nextStatus = adjustedAmount == null || adjustedAmount == 0
        ? 'refunded'
        : 'paid';
    final updated = await PaymentRecord.db.updateRow(
      session,
      p.copyWith(
        amount: nextAmount,
        status: nextStatus,
        adjustmentNote: note,
      ),
    );
    await AppNotificationRecord.db.insertRow(
      session,
      AppNotificationRecord(
        userKey: p.payerUserKey,
        iconKey: 'refund',
        title: nextStatus == 'refunded' ? 'Fare refunded' : 'Fare adjusted',
        body: note,
      ),
    );
    return updated;
  }
}
