import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/demo_seed_service.dart';
import '../services/ride_lock.dart';
import 'ride_endpoint.dart';

/// Public, sign-in-free view for judges who scan the QR code on stage.
///
/// Scoped to the seeded demo ride only: every call checks that the ride
/// involves one of the demo personas, and the only write a judge can make is
/// "driver cancels", which runs the real backup-matching flow.
class JudgeEndpoint extends Endpoint {
  static const demoUserKeys = {'u_rohit', 'u_asha', 'u_priya', 'u_kabir'};

  /// Live ride state, pushed on every change (same stream the phones use).
  Stream<RideStateDto> watch(Session session, int rideGroupId) async* {
    await _requireDemoRide(session, rideGroupId);
    yield* RideEndpoint().watchRide(session, rideGroupId);
  }

  /// One-off read, also used to follow a rider onto their backup ride.
  Future<RideStateDto> current(Session session, int rideGroupId) async {
    final group = await _requireDemoRide(session, rideGroupId);
    final followed = await _followIfCancelled(session, group);
    return followed ?? _state(session, group);
  }

  /// The big red button: the driver drops out and Wayv re-homes the demo
  /// rider onto the best backup driver. Idempotent when several judges tap.
  Future<BackupOutcomeDto> driverCancels(
    Session session,
    int rideGroupId,
  ) async {
    final group = await _requireDemoRide(session, rideGroupId);
    final driver = await CommuterProfile.db.findFirstRow(
      session,
      where: (t) => t.userKey.equals(group.driverUserKey),
    );
    if (group.stage == 'cancelled' || group.stage == 'completed') {
      final followed = await _followIfCancelled(session, group);
      return BackupOutcomeDto(
        cancelledName: driver?.name ?? 'Driver',
        driverCancelled: true,
        searchMs: 0,
        joinedNames: const [],
        newRide: followed,
        newDriverName: followed?.driver.name,
      );
    }
    final rider = await _demoRider(session, rideGroupId);
    if (rider == null) {
      throw ArgumentError('This ride has no riders to re-home.');
    }
    return RideEndpoint().cancelDriver(session, rideGroupId, rider);
  }

  /// Clears every ride, its chat, payments and reliability events, and puts
  /// the demo personas' commutes back, so a demo starts from a clean slate. On a local development or test server it
  /// needs nothing; anywhere else [code] must match the `demoResetCode` password,
  /// and if that password isn't set the reset is switched off.
  Future<int> resetDemo(Session session, String code) => RideLock.run(() async {
    final mode = session.serverpod.runMode;
    if (mode != 'development' && mode != 'test') {
      final expected = session.serverpod.getPassword('demoResetCode')?.trim();
      if (expected == null || expected.isEmpty || code.trim() != expected) {
        throw ArgumentError('Demo reset is not allowed.');
      }
    }
    await DemoSeedService.ensureSeeded(session);
    final rides = await RideGroupRecord.db.count(session);
    await RideChatMessage.db.deleteWhere(
      session,
      where: (t) => Constant.bool(true),
    );
    await PaymentRecord.db.deleteWhere(
      session,
      where: (t) => t.rideGroupId.notEquals(null),
    );
    await ReliabilityEventRecord.db.deleteWhere(
      session,
      where: (t) => t.rideGroupId.notEquals(null),
    );
    await RideMemberRecord.db.deleteWhere(
      session,
      where: (t) => Constant.bool(true),
    );
    await RideGroupRecord.db.deleteWhere(
      session,
      where: (t) => Constant.bool(true),
    );
    await DemoSeedService.restoreDemoCommutes(session);
    return rides;
  });

  Future<RideGroupRecord> _requireDemoRide(
    Session session,
    int rideGroupId,
  ) async {
    final group = await RideGroupRecord.db.findById(session, rideGroupId);
    if (group == null) throw ArgumentError('Demo ride not found');
    if (demoUserKeys.contains(group.driverUserKey)) return group;
    final demoMember = await RideMemberRecord.db.findFirstRow(
      session,
      where: (t) =>
          t.rideGroupId.equals(rideGroupId) &
          t.riderUserKey.inSet(demoUserKeys),
    );
    if (demoMember == null) {
      throw ArgumentError('Only the live demo ride can be viewed here');
    }
    return group;
  }

  /// The demo persona riding in this car (else the first rider).
  Future<String?> _demoRider(Session session, int rideGroupId) async {
    final members = await RideMemberRecord.db.find(
      session,
      where: (t) => t.rideGroupId.equals(rideGroupId),
      orderBy: (t) => t.pickupEta,
    );
    if (members.isEmpty) return null;
    return members
            .where((m) => demoUserKeys.contains(m.riderUserKey))
            .firstOrNull
            ?.riderUserKey ??
        members.first.riderUserKey;
  }

  Future<RideStateDto?> _followIfCancelled(
    Session session,
    RideGroupRecord group,
  ) async {
    if (group.stage != 'cancelled') return null;
    final rider = await _demoRider(session, group.id!);
    if (rider == null) return null;
    return RideEndpoint().getActiveRide(session, rider);
  }

  Future<RideStateDto> _state(Session session, RideGroupRecord g) async {
    final driver = await CommuterProfile.db.findFirstRow(
      session,
      where: (t) => t.userKey.equals(g.driverUserKey),
    );
    final members = await RideMemberRecord.db.find(
      session,
      where: (t) => t.rideGroupId.equals(g.id!),
      orderBy: (t) => t.pickupEta,
    );
    return RideStateDto(
      group: g,
      driver:
          driver ??
          CommuterProfile(
            userKey: g.driverUserKey,
            name: 'Driver',
            initials: 'DR',
            headline: 'Driver',
            referralCode: 'WAYV-DRV',
          ),
      members: members,
    );
  }
}
