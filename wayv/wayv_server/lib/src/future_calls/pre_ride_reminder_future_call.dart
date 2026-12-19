import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Scheduled pre-ride reminder & uncommitted-rider check (PS-3).
/// Runs automatically at T-30 min (or on demand during demo).
class PreRideReminderFutureCall extends FutureCall {
  Future<void> checkCommitment(Session session, int rideGroupId) async {
    final group = await RideGroupRecord.db.findById(session, rideGroupId);
    if (group == null ||
        group.stage == 'completed' ||
        group.stage == 'cancelled' ||
        group.stage == 'started') {
      return;
    }

    final members = await RideMemberRecord.db.find(
      session,
      where: (t) => t.rideGroupId.equals(rideGroupId),
    );
    for (final m in members) {
      if (m.committed) continue;
      await AppNotificationRecord.db.insertRow(
        session,
        AppNotificationRecord(
          userKey: m.riderUserKey,
          iconKey: 'alarm',
          title: 'Pre-ride check: confirm your seat',
          body:
              'Your ride leaves soon. Confirm attendance now so standby riders are not promoted.',
        ),
      );
    }
    await AppNotificationRecord.db.insertRow(
      session,
      AppNotificationRecord(
        userKey: group.driverUserKey,
        iconKey: 'alarm',
        title: 'Pre-ride check sent to your car',
        body:
            '${members.where((m) => m.committed).length}/${members.length} riders confirmed for pickup.',
      ),
    );
  }
}
