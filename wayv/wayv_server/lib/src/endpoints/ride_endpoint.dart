import 'package:serverpod/serverpod.dart';
import 'package:wayv_matching/wayv_matching.dart';

import '../future_calls/pre_ride_reminder_future_call.dart';
import '../generated/protocol.dart';
import '../services/demo_seed_service.dart';
import '../services/matching_adapter.dart';
import '../services/ride_lock.dart';

/// Ride lifecycle, live updates, cost-share recalculation, no-show reporting,
/// in-ride group chat, and automated backup matching (PS-1, PS-2, PS-3, PS-5).
class RideEndpoint extends Endpoint {
  static String _channel(int rideGroupId) => 'ride-group-$rideGroupId';
  static String _chatChannel(int rideGroupId) => 'ride-chat-$rideGroupId';
  static const _closedStages = {'completed', 'cancelled'};

  Future<RideStateDto?> getActiveRide(
    Session session,
    String userKey,
  ) async {
    await DemoSeedService.ensureSeeded(session);
    final asDriver = await RideGroupRecord.db.findFirstRow(
      session,
      where: (t) =>
          t.driverUserKey.equals(userKey) &
          t.stage.notEquals('completed') &
          t.stage.notEquals('cancelled'),
      orderBy: (t) => t.createdAt.desc(),
    );
    if (asDriver != null) return _buildRideState(session, asDriver);

    final membership = await RideMemberRecord.db.find(
      session,
      where: (t) => t.riderUserKey.equals(userKey),
      orderBy: (t) => t.id.desc(),
      limit: 10,
    );
    for (final m in membership) {
      final group = await RideGroupRecord.db.findById(session, m.rideGroupId);
      if (group != null &&
          group.stage != 'completed' &&
          group.stage != 'cancelled') {
        return _buildRideState(session, group);
      }
    }
    return null;
  }

  /// Real-time Serverpod stream pushing every ride update to all participants.
  Stream<RideStateDto> watchRide(Session session, int rideGroupId) async* {
    final current = await RideGroupRecord.db.findById(session, rideGroupId);
    if (current != null) {
      yield await _buildRideState(session, current);
    }
    final updates = session.messages.createStream<RideStateDto>(
      _channel(rideGroupId),
    );
    await for (final state in updates) {
      yield state;
    }
  }

  /// Lists persisted in-ride chat messages for [rideGroupId].
  Future<List<RideChatMessage>> listRideMessages(
    Session session,
    int rideGroupId,
  ) async {
    return RideChatMessage.db.find(
      session,
      where: (t) => t.rideGroupId.equals(rideGroupId),
      orderBy: (t) => t.createdAt,
      limit: 60,
    );
  }

  /// Sends a real-time chat message to everyone in [rideGroupId].
  Future<RideChatMessage> sendRideMessage(
    Session session,
    int rideGroupId,
    String senderUserKey,
    String text,
  ) async {
    final cleaned = text.trim();
    if (cleaned.isEmpty) throw ArgumentError('Message cannot be empty');
    final profile = await CommuterProfile.db.findFirstRow(
      session,
      where: (t) => t.userKey.equals(senderUserKey),
    );
    final msg = await RideChatMessage.db.insertRow(
      session,
      RideChatMessage(
        rideGroupId: rideGroupId,
        senderUserKey: senderUserKey,
        senderName: profile?.name ?? 'Commuter',
        text: cleaned,
      ),
    );
    await session.messages.postMessage(_chatChannel(rideGroupId), msg);
    return msg;
  }

  /// Real-time Serverpod stream for in-ride group chat messages.
  Stream<RideChatMessage> watchRideChat(
    Session session,
    int rideGroupId,
  ) async* {
    final history = await listRideMessages(session, rideGroupId);
    for (final m in history) {
      yield m;
    }
    final live = session.messages.createStream<RideChatMessage>(
      _chatChannel(rideGroupId),
    );
    await for (final msg in live) {
      yield msg;
    }
  }

  /// Triggers the pre-ride T-30 commitment check immediately (or via FutureCall).
  Future<int> triggerPreRideReminder(Session session, int rideGroupId) async {
    await PreRideReminderFutureCall().checkCommitment(session, rideGroupId);
    final uncommitted = await RideMemberRecord.db.count(
      session,
      where: (t) =>
          t.rideGroupId.equals(rideGroupId) & t.committed.equals(false),
    );
    return uncommitted;
  }

  /// Rider confirms a driver match; server forms the full carpool group and
  /// computes exact cost-share fares.
  Future<RideStateDto> confirmRide(
    Session session,
    String userKey,
    String offerKey,
  ) => RideLock.run(() => _confirmRide(session, userKey, offerKey));

  Future<RideStateDto> _confirmRide(
    Session session,
    String userKey,
    String offerKey,
  ) async {
    await DemoSeedService.ensureSeeded(session);
    final offerRec = await DriverOfferRecord.db.findFirstRow(
      session,
      where: (t) => t.offerKey.equals(offerKey),
    );
    if (offerRec == null) {
      throw ArgumentError('Offer not found: $offerKey');
    }

    // One car per driver offer: a second confirm (a double tap, or a backup
    // landing on a driver who already has riders) joins the car that exists.
    final existing = await RideGroupRecord.db.findFirstRow(
      session,
      where: (t) =>
          t.offerKey.equals(offerKey) & t.stage.notInSet(_closedStages),
      orderBy: (t) => t.createdAt.desc(),
    );
    if (existing != null) {
      return _joinExistingRide(session, existing, offerRec, userKey);
    }

    final busy = await _ridersInActiveRides(session);
    final candidates = await _loadCandidateRiders(
      session,
      vehicle: offerRec.vehicle,
      excludeUserKey: offerRec.driverUserKey,
      priorityUserKey: userKey,
    );
    final driverRel = (await MatchingAdapter.reliabilityForUser(
      session,
      offerRec.driverUserKey,
    )).score;
    final offer = MatchingAdapter.toDriverOffer(
      offerRec,
      reliability: driverRel,
    );

    final engine = MatchingAdapter.createEngine();
    final meReq = candidates.firstWhere((r) => r.userId == userKey);
    final myMatch = await engine.evaluate(offer, meReq);
    if (!myMatch.feasible || myMatch.plan == null) {
      throw ArgumentError('Selected ride is no longer feasible');
    }
    final others = candidates
        .where((r) => r.userId != userKey && !busy.contains(r.userId))
        .take(35)
        .toList();
    final group = await engine.formGroup(
      offer,
      others,
      startFrom: myMatch.plan,
      keepMembers: [myMatch],
    );

    final state = await _persistRideGroup(session, offerRec, group);
    await AppNotificationRecord.db.insertRow(
      session,
      AppNotificationRecord(
        userKey: userKey,
        iconKey: 'check',
        title: 'Ride confirmed',
        body:
            '${offerRec.driverName.split(' ').first} is lined up. ${group.standby.length} standby riders ready.',
      ),
    );
    return state;
  }

  /// Driver forms a ride group automatically from matching riders.
  Future<RideStateDto> formDriverGroup(
    Session session,
    String driverUserKey,
  ) => RideLock.run(() => _formDriverGroup(session, driverUserKey));

  Future<RideStateDto> _formDriverGroup(
    Session session,
    String driverUserKey,
  ) async {
    await DemoSeedService.ensureSeeded(session);
    final offerRec = await DriverOfferRecord.db.findFirstRow(
      session,
      where: (t) =>
          t.driverUserKey.equals(driverUserKey) & t.active.equals(true),
    );
    if (offerRec == null) {
      throw ArgumentError('No active driver offer for $driverUserKey');
    }
    final candidates = await _loadCandidateRiders(
      session,
      vehicle: offerRec.vehicle,
      excludeUserKey: driverUserKey,
    );
    final driverRel = (await MatchingAdapter.reliabilityForUser(
      session,
      driverUserKey,
    )).score;
    final offer = MatchingAdapter.toDriverOffer(
      offerRec,
      reliability: driverRel,
    );
    final busy = await _ridersInActiveRides(session);
    final group = await MatchingAdapter.createEngine().formGroup(
      offer,
      candidates.where((c) => !busy.contains(c.userId)).take(40).toList(),
    );
    return _persistRideGroup(session, offerRec, group);
  }

  /// Updates tolls and parking on an active ride and recomputes every share (PS-2).
  Future<RideStateDto> updateTripCosts(
    Session session,
    int rideGroupId, {
    required double tolls,
    required double parking,
  }) => RideLock.run(
    () => _updateTripCosts(
      session,
      rideGroupId,
      tolls: tolls,
      parking: parking,
    ),
  );

  Future<RideStateDto> _updateTripCosts(
    Session session,
    int rideGroupId, {
    required double tolls,
    required double parking,
  }) async {
    final groupRec = await RideGroupRecord.db.findById(session, rideGroupId);
    if (groupRec == null) throw ArgumentError('Ride not found');
    final members = await RideMemberRecord.db.find(
      session,
      where: (t) => t.rideGroupId.equals(rideGroupId),
    );
    final offerRec = await DriverOfferRecord.db.findFirstRow(
      session,
      where: (t) => t.offerKey.equals(groupRec.offerKey),
    );
    final kmPerLitre = offerRec?.kmPerLitre ?? 16.0;
    final fuelCost =
        (groupRec.totalKm / kmPerLitre) * serverPetrolPricePerLitre;
    final total = fuelCost + tolls + parking;
    final totalRounded = total.round();
    final detourSum = members.fold<int>(0, (a, m) => a + m.detourRupees);
    final common = (total - detourSum).clamp(0.0, double.infinity);
    final weightSum =
        groupRec.totalKm + members.fold<double>(0.0, (a, m) => a + m.inCarKm);

    var riderTotal = 0;
    for (final m in members) {
      final shared = weightSum == 0
          ? 0
          : (common * m.inCarKm / weightSum).floor();
      final totalMember = shared + m.detourRupees;
      riderTotal += totalMember;
      await RideMemberRecord.db.updateRow(
        session,
        m.copyWith(sharedRupees: shared, totalRupees: totalMember),
      );
    }

    final updated = await RideGroupRecord.db.updateRow(
      session,
      groupRec.copyWith(
        tolls: tolls,
        parking: parking,
        fuelRupees: totalRounded - tolls.round() - parking.round(),
        totalRupees: totalRounded,
        driverShareRupees: totalRounded - riderTotal,
      ),
    );
    return _broadcastState(session, updated);
  }

  /// Pre-ride confirmation by a participant (PS-3).
  Future<RideStateDto> commitAttendance(
    Session session,
    int rideGroupId,
    String userKey,
  ) => RideLock.run(() => _commitAttendance(session, rideGroupId, userKey));

  Future<RideStateDto> _commitAttendance(
    Session session,
    int rideGroupId,
    String userKey,
  ) async {
    final groupRec = await RideGroupRecord.db.findById(session, rideGroupId);
    if (groupRec == null) throw ArgumentError('Ride not found');
    final member = await RideMemberRecord.db.findFirstRow(
      session,
      where: (t) =>
          t.rideGroupId.equals(rideGroupId) & t.riderUserKey.equals(userKey),
    );
    if (member != null) {
      await RideMemberRecord.db.updateRow(
        session,
        member.copyWith(committed: true),
      );
    }
    final nextStage = groupRec.stage == 'confirmed'
        ? 'committed'
        : groupRec.stage;
    final updated = await RideGroupRecord.db.updateRow(
      session,
      groupRec.copyWith(stage: nextStage),
    );
    return _broadcastState(session, updated);
  }

  /// Advances ride stage; on completion, updates streaks, points, CO2,
  /// savings, weekly challenges, reliability, payments, and referral rewards.
  Future<RideStateDto> advanceStage(Session session, int rideGroupId) =>
      RideLock.run(() => _advanceStage(session, rideGroupId));

  Future<RideStateDto> _advanceStage(Session session, int rideGroupId) async {
    final groupRec = await RideGroupRecord.db.findById(session, rideGroupId);
    if (groupRec == null) throw ArgumentError('Ride not found');
    const order = [
      'confirmed',
      'committed',
      'approaching',
      'started',
      'completed',
    ];
    final idx = order.indexOf(groupRec.stage);
    if (idx < 0 || idx >= order.length - 1) {
      return _buildRideState(session, groupRec);
    }
    final nextStage = order[idx + 1];
    final updated = await RideGroupRecord.db.updateRow(
      session,
      groupRec.copyWith(stage: nextStage),
    );

    if (nextStage == 'completed') {
      await _finalizeCompletedRide(session, updated);
    }
    return _broadcastState(session, updated);
  }

  /// Marks a participant as no-show and records the reliability penalty (PS-3).
  Future<RideStateDto> reportNoShow(
    Session session,
    int rideGroupId,
    String targetUserKey,
  ) => RideLock.run(() => _reportNoShow(session, rideGroupId, targetUserKey));

  Future<RideStateDto> _reportNoShow(
    Session session,
    int rideGroupId,
    String targetUserKey,
  ) async {
    final groupRec = await RideGroupRecord.db.findById(session, rideGroupId);
    if (groupRec == null) throw ArgumentError('Ride not found');
    final member = await RideMemberRecord.db.findFirstRow(
      session,
      where: (t) =>
          t.rideGroupId.equals(rideGroupId) &
          t.riderUserKey.equals(targetUserKey),
    );
    if (member != null) {
      await RideMemberRecord.db.updateRow(
        session,
        member.copyWith(noShow: true),
      );
    }
    await ReliabilityEventRecord.db.insertRow(
      session,
      ReliabilityEventRecord(
        userKey: targetUserKey,
        rideGroupId: rideGroupId,
        eventType: 'noShow',
        occurredAt: DateTime.now().toUtc(),
      ),
    );
    return _broadcastState(session, groupRec);
  }

  /// Submits a 1..5 star rating for the ride and updates the driver's average (PS-3).
  Future<void> rateRide(
    Session session,
    int rideGroupId,
    String raterUserKey,
    int stars,
  ) => RideLock.run(
    () => _rateRide(session, rideGroupId, raterUserKey, stars),
  );

  Future<void> _rateRide(
    Session session,
    int rideGroupId,
    String raterUserKey,
    int stars,
  ) async {
    final clamped = stars.clamp(1, 5);
    final groupRec = await RideGroupRecord.db.findById(session, rideGroupId);
    if (groupRec == null) return;
    final member = await RideMemberRecord.db.findFirstRow(
      session,
      where: (t) =>
          t.rideGroupId.equals(rideGroupId) &
          t.riderUserKey.equals(raterUserKey),
    );
    if (member != null && member.ratingGiven == null) {
      await RideMemberRecord.db.updateRow(
        session,
        member.copyWith(ratingGiven: clamped),
      );
      final driver = await CommuterProfile.db.findFirstRow(
        session,
        where: (t) => t.userKey.equals(groupRec.driverUserKey),
      );
      if (driver != null) {
        await CommuterProfile.db.updateRow(
          session,
          driver.copyWith(
            ratingSum: driver.ratingSum + clamped,
            ratingCount: driver.ratingCount + 1,
          ),
        );
      }
    }
  }

  /// Co-rider drops out: removes rider, fills seat from standby, updates fares (PS-1, PS-3).
  Future<BackupOutcomeDto> cancelRider(
    Session session,
    int rideGroupId,
    String cancelledRiderKey,
  ) =>
      RideLock.run(() => _cancelRider(session, rideGroupId, cancelledRiderKey));

  Future<BackupOutcomeDto> _cancelRider(
    Session session,
    int rideGroupId,
    String cancelledRiderKey,
  ) async {
    final sw = Stopwatch()..start();
    final groupRec = await RideGroupRecord.db.findById(session, rideGroupId);
    if (groupRec == null) throw ArgumentError('Ride not found');
    final members = await RideMemberRecord.db.find(
      session,
      where: (t) => t.rideGroupId.equals(rideGroupId),
    );
    final leaving = members
        .where((m) => m.riderUserKey == cancelledRiderKey)
        .firstOrNull;
    if (leaving == null || _closedStages.contains(groupRec.stage)) {
      // Already left, or the ride is over: nothing to change.
      final profile = await CommuterProfile.db.findFirstRow(
        session,
        where: (t) => t.userKey.equals(cancelledRiderKey),
      );
      return BackupOutcomeDto(
        cancelledName: leaving?.riderName ?? profile?.name ?? 'Rider',
        driverCancelled: false,
        searchMs: 0,
        joinedNames: const [],
        newRide: await _buildRideState(session, groupRec),
      );
    }

    await ReliabilityEventRecord.db.insertRow(
      session,
      ReliabilityEventRecord(
        userKey: cancelledRiderKey,
        rideGroupId: rideGroupId,
        eventType: 'cancelledLate',
        occurredAt: DateTime.now().toUtc(),
      ),
    );

    final offerRec = await DriverOfferRecord.db.findFirstRow(
      session,
      where: (t) => t.offerKey.equals(groupRec.offerKey),
    );
    if (offerRec == null) throw ArgumentError('Offer not found');

    final candidates = await _loadCandidateRiders(
      session,
      vehicle: offerRec.vehicle,
      excludeUserKey: offerRec.driverUserKey,
    );
    final remainingKeys = members
        .where((m) => m.riderUserKey != cancelledRiderKey)
        .map((m) => m.riderUserKey)
        .toSet();
    final driverRel = (await MatchingAdapter.reliabilityForUser(
      session,
      offerRec.driverUserKey,
    )).score;
    final offer = MatchingAdapter.toDriverOffer(
      offerRec,
      reliability: driverRel,
    );
    final engine = MatchingAdapter.createEngine();

    var plan = await engine.emptyPlan(offer);
    final kept = <MatchResult>[];
    for (final k in remainingKeys) {
      final req = candidates.where((c) => c.userId == k).firstOrNull;
      if (req == null) continue;
      final re = await engine.evaluate(offer, req, plan: plan);
      if (re.feasible && re.plan != null) {
        plan = re.plan!;
        kept.add(re);
      }
    }
    final busy = await _ridersInActiveRides(session);
    final pool = candidates
        .where(
          (c) =>
              c.userId != cancelledRiderKey &&
              !remainingKeys.contains(c.userId) &&
              !busy.contains(c.userId),
        )
        .take(30)
        .toList();
    final rebuilt = await engine.formGroup(
      offer,
      pool,
      startFrom: plan,
      keepMembers: kept,
    );

    final joined = rebuilt.members
        .where((m) => !remainingKeys.contains(m.rider.userId))
        .map((m) => m.rider.name)
        .toList();

    final newState = await _replaceMembersAndCosts(session, groupRec, rebuilt);
    return BackupOutcomeDto(
      cancelledName: leaving.riderName,
      driverCancelled: false,
      searchMs: sw.elapsedMilliseconds,
      joinedNames: joined,
      newRide: newState,
    );
  }

  /// Driver drops out: records late cancellation, refunds pending payments,
  /// and automatically re-homes [riderUserKey] onto the best backup driver (PS-1, PS-2, PS-3).
  ///
  /// Afterwards the cancelled ride is broadcast on its own channel, so every
  /// phone and judge screen still watching it learns at once and can follow
  /// the rider onto the backup ride.
  Future<BackupOutcomeDto> cancelDriver(
    Session session,
    int rideGroupId,
    String riderUserKey,
  ) => RideLock.run(() async {
    final groupRec = await RideGroupRecord.db.findById(session, rideGroupId);
    if (groupRec == null) throw ArgumentError('Ride not found');
    if (_closedStages.contains(groupRec.stage) ||
        !await _claimForCancel(session, rideGroupId)) {
      return _alreadyCancelled(session, groupRec, riderUserKey);
    }
    final outcome = await _cancelDriver(session, rideGroupId, riderUserKey);
    final cancelled = await RideGroupRecord.db.findById(session, rideGroupId);
    if (cancelled != null) await _broadcastState(session, cancelled);
    return outcome;
  });

  /// Marks the ride cancelled only if nobody else has, in one statement, so
  /// it holds even with more than one server instance.
  Future<bool> _claimForCancel(Session session, int rideGroupId) async {
    final changed = await session.db.unsafeExecute(
      "UPDATE ride_group_record SET stage = 'cancelled' "
      "WHERE id = $rideGroupId AND stage NOT IN ('completed', 'cancelled')",
    );
    return changed == 1;
  }

  /// A second cancel of the same ride: report the backup that the first
  /// cancel already arranged instead of arranging another.
  Future<BackupOutcomeDto> _alreadyCancelled(
    Session session,
    RideGroupRecord groupRec,
    String riderUserKey,
  ) async {
    final driver = await CommuterProfile.db.findFirstRow(
      session,
      where: (t) => t.userKey.equals(groupRec.driverUserKey),
    );
    final now = groupRec.stage == 'completed'
        ? null
        : await getActiveRide(session, riderUserKey);
    return BackupOutcomeDto(
      cancelledName: driver?.name ?? 'Driver',
      driverCancelled: true,
      searchMs: 0,
      joinedNames: const [],
      newRide: now,
      newDriverName: now?.driver.name,
    );
  }

  /// Riders already seated in a car that hasn't finished.
  Future<Set<String>> _ridersInActiveRides(
    Session session, {
    int? exceptRideGroupId,
  }) async {
    final active = await RideGroupRecord.db.find(
      session,
      where: (t) => t.stage.notInSet(_closedStages),
    );
    final ids = {
      for (final g in active)
        if (g.id != exceptRideGroupId) g.id!,
    };
    if (ids.isEmpty) return {};
    final members = await RideMemberRecord.db.find(
      session,
      where: (t) => t.rideGroupId.inSet(ids),
    );
    return {for (final m in members) m.riderUserKey};
  }

  /// Adds [userKey] to the car that already exists for this driver offer.
  Future<RideStateDto> _joinExistingRide(
    Session session,
    RideGroupRecord groupRec,
    DriverOfferRecord offerRec,
    String userKey,
  ) async {
    final members = await RideMemberRecord.db.find(
      session,
      where: (t) => t.rideGroupId.equals(groupRec.id!),
      orderBy: (t) => t.pickupEta,
    );
    if (members.any((m) => m.riderUserKey == userKey)) {
      return _buildRideState(session, groupRec);
    }
    final candidates = await _loadCandidateRiders(
      session,
      vehicle: offerRec.vehicle,
      excludeUserKey: offerRec.driverUserKey,
    );
    final byKey = {for (final c in candidates) c.userId: c};
    final me = byKey[userKey];
    if (me == null) throw ArgumentError('No commute saved for $userKey');
    final driverRel = (await MatchingAdapter.reliabilityForUser(
      session,
      offerRec.driverUserKey,
    )).score;
    final offer = MatchingAdapter.toDriverOffer(
      offerRec,
      reliability: driverRel,
    );
    final engine = MatchingAdapter.createEngine();
    var plan = await engine.emptyPlan(offer);
    final kept = <MatchResult>[];
    for (final m in members) {
      final req = byKey[m.riderUserKey];
      if (req == null) continue;
      final re = await engine.evaluate(offer, req, plan: plan);
      if (re.feasible && re.plan != null) {
        plan = re.plan!;
        kept.add(re);
      }
    }
    final mine = await engine.evaluate(offer, me, plan: plan);
    if (!mine.feasible || mine.plan == null) {
      throw ArgumentError('That car is full now. Pick another ride.');
    }
    kept.add(mine);
    final seated = {for (final k in kept) k.rider.userId};
    final busy = await _ridersInActiveRides(session);
    final pool = candidates
        .where((c) => !seated.contains(c.userId) && !busy.contains(c.userId))
        .take(30)
        .toList();
    final rebuilt = await engine.formGroup(
      offer,
      pool,
      startFrom: mine.plan,
      keepMembers: kept,
    );
    final state = await _replaceMembersAndCosts(session, groupRec, rebuilt);
    await AppNotificationRecord.db.insertRow(
      session,
      AppNotificationRecord(
        userKey: userKey,
        iconKey: 'check',
        title: 'Ride confirmed',
        body:
            '${offerRec.driverName.split(' ').first} is lined up. ${rebuilt.standby.length} standby riders ready.',
      ),
    );
    return state;
  }

  Future<BackupOutcomeDto> _cancelDriver(
    Session session,
    int rideGroupId,
    String riderUserKey,
  ) async {
    final sw = Stopwatch()..start();
    final groupRec = await RideGroupRecord.db.findById(session, rideGroupId);
    if (groupRec == null) throw ArgumentError('Ride not found');
    final driverProfile = await CommuterProfile.db.findFirstRow(
      session,
      where: (t) => t.userKey.equals(groupRec.driverUserKey),
    );

    await RideGroupRecord.db.updateRow(
      session,
      groupRec.copyWith(stage: 'cancelled'),
    );
    await ReliabilityEventRecord.db.insertRow(
      session,
      ReliabilityEventRecord(
        userKey: groupRec.driverUserKey,
        rideGroupId: rideGroupId,
        eventType: 'cancelledLate',
        occurredAt: DateTime.now().toUtc(),
      ),
    );

    // Mark any payments for this cancelled ride as refunded/adjusted (PS-2).
    final payments = await PaymentRecord.db.find(
      session,
      where: (t) => t.rideGroupId.equals(rideGroupId),
    );
    for (final p in payments) {
      await PaymentRecord.db.updateRow(
        session,
        p.copyWith(
          status: 'refunded',
          adjustmentNote: 'Driver cancelled before pickup',
        ),
      );
    }

    // Move every rider in the car to the best other driver, the rider who
    // asked first. Riders landing on the same driver share one car.
    final members = await RideMemberRecord.db.find(
      session,
      where: (t) => t.rideGroupId.equals(rideGroupId),
      orderBy: (t) => t.pickupEta,
    );
    final order = [
      riderUserKey,
      for (final m in members)
        if (m.riderUserKey != riderUserKey) m.riderUserKey,
    ];
    BackupOutcomeDto? mine;
    for (final key in order) {
      final moved = await _rehomeRider(
        session,
        groupRec,
        key,
        driverName: driverProfile?.name ?? 'Driver',
        stopwatch: sw,
      );
      if (mine == null) {
        mine = moved;
        // Tell every screen watching the old ride now, so the rider who
        // asked sees the backup at once; the rest move straight after.
        final cancelled = await RideGroupRecord.db.findById(
          session,
          rideGroupId,
        );
        if (cancelled != null) await _broadcastState(session, cancelled);
      }
    }
    return mine!;
  }

  /// Finds [riderUserKey] the best other driver and seats them there.
  Future<BackupOutcomeDto> _rehomeRider(
    Session session,
    RideGroupRecord groupRec,
    String riderUserKey, {
    required String driverName,
    required Stopwatch stopwatch,
  }) async {
    final otherOffers = await DriverOfferRecord.db.find(
      session,
      where: (t) =>
          t.active.equals(true) &
          t.driverUserKey.notEquals(groupRec.driverUserKey) &
          t.driverUserKey.notEquals(riderUserKey),
    );
    final riderProfile = await CommuterProfile.db.findFirstRow(
      session,
      where: (t) => t.userKey.equals(riderUserKey),
    );
    final pref = await CommutePreference.db.findFirstRow(
      session,
      where: (t) => t.userKey.equals(riderUserKey),
    );
    final none = BackupOutcomeDto(
      cancelledName: driverName,
      driverCancelled: true,
      searchMs: stopwatch.elapsedMilliseconds,
      joinedNames: const [],
    );
    if (riderProfile == null || pref == null) return none;

    final relMap = await MatchingAdapter.reliabilityMap(
      session,
      {riderUserKey, ...otherOffers.map((o) => o.driverUserKey)},
    );
    final req = MatchingAdapter.toRiderRequest(
      riderProfile,
      pref,
      reliability: relMap[riderUserKey] ?? 0.8,
    );
    final offers = [
      for (final o in otherOffers)
        MatchingAdapter.toDriverOffer(
          o,
          reliability: relMap[o.driverUserKey] ?? 0.8,
        ),
    ];

    final engine = MatchingAdapter.createEngine();
    final ranked = await engine.rankDriversForRider(req, offers);
    for (final best in ranked.where((r) => r.feasible)) {
      final RideStateDto newRide;
      try {
        newRide = await confirmRide(session, riderUserKey, best.offer.id);
      } on ArgumentError {
        continue; // that car filled up; try the next best driver
      }
      return BackupOutcomeDto(
        cancelledName: driverName,
        driverCancelled: true,
        searchMs: stopwatch.elapsedMilliseconds,
        joinedNames: const [],
        newRide: newRide,
        newDriverName: best.offer.name,
        newPickupEta: best.pickupEta,
        newMatchScore: best.score,
        newAddedDetourSec: best.addedDetour.inSeconds,
      );
    }
    return none;
  }

  Future<void> _finalizeCompletedRide(
    Session session,
    RideGroupRecord groupRec,
  ) async {
    final members = await RideMemberRecord.db.find(
      session,
      where: (t) => t.rideGroupId.equals(groupRec.id!),
    );
    final driver = await CommuterProfile.db.findFirstRow(
      session,
      where: (t) => t.userKey.equals(groupRec.driverUserKey),
    );
    final now = DateTime.now().toUtc();

    if (driver != null) {
      final nextStreak = driver.streakDays + 1;
      final pts = 50 + (nextStreak % 5 == 0 ? 100 : 0);
      await CommuterProfile.db.updateRow(
        session,
        driver.copyWith(
          ridesShared: driver.ridesShared + 1,
          streakDays: nextStreak,
          ridesThisWeek: driver.ridesThisWeek + 1,
          sharedKm: driver.sharedKm + groupRec.totalKm,
          points: driver.points + pts,
        ),
      );
      await ReliabilityEventRecord.db.insertRow(
        session,
        ReliabilityEventRecord(
          userKey: driver.userKey,
          rideGroupId: groupRec.id,
          eventType: 'onTime',
          occurredAt: now,
        ),
      );
    }

    for (final m in members) {
      if (m.noShow) continue;
      final rider = await CommuterProfile.db.findFirstRow(
        session,
        where: (t) => t.userKey.equals(m.riderUserKey),
      );
      if (rider == null) continue;
      final soloCost = m.inCarKm / 15 * serverPetrolPricePerLitre + 50;
      final saved = (soloCost - m.totalRupees)
          .clamp(0, double.infinity)
          .round();
      final nextStreak = rider.streakDays + 1;
      final pts = 50 + (nextStreak % 5 == 0 ? 100 : 0);

      await CommuterProfile.db.updateRow(
        session,
        rider.copyWith(
          ridesShared: rider.ridesShared + 1,
          streakDays: nextStreak,
          ridesThisWeek: rider.ridesThisWeek + 1,
          sharedKm: rider.sharedKm + m.inCarKm,
          savedRupees: rider.savedRupees + saved,
          points: rider.points + pts,
        ),
      );
      await ReliabilityEventRecord.db.insertRow(
        session,
        ReliabilityEventRecord(
          userKey: rider.userKey,
          rideGroupId: groupRec.id,
          eventType: 'onTime',
          occurredAt: now,
        ),
      );
      if (m.totalRupees > 0 && driver != null) {
        await PaymentRecord.db.insertRow(
          session,
          PaymentRecord(
            rideGroupId: groupRec.id,
            payerUserKey: rider.userKey,
            payeeUserKey: driver.userKey,
            payeeName: driver.name,
            payeeUpiId: driver.upiId,
            rideLabel: 'Shared commute → Northfield',
            amount: m.totalRupees,
            status: 'pending',
          ),
        );
      }

      // Completion-based referral reward (PS-4 & PS-5).
      final pendingReferral = await ReferralRecord.db.findFirstRow(
        session,
        where: (t) =>
            t.refereeUserKey.equals(rider.userKey) &
            t.completedFirstRide.equals(false),
      );
      if (pendingReferral != null) {
        await ReferralRecord.db.updateRow(
          session,
          pendingReferral.copyWith(
            completedFirstRide: true,
            pointsAwarded: 150,
          ),
        );
        final referrer = await CommuterProfile.db.findFirstRow(
          session,
          where: (t) => t.userKey.equals(pendingReferral.referrerUserKey),
        );
        if (referrer != null) {
          await CommuterProfile.db.updateRow(
            session,
            referrer.copyWith(points: referrer.points + 150),
          );
          await AppNotificationRecord.db.insertRow(
            session,
            AppNotificationRecord(
              userKey: referrer.userKey,
              iconKey: 'reward',
              title: '+150 referral points',
              body:
                  '${rider.name.split(' ').first} completed their first shared ride!',
            ),
          );
        }
      }
    }
  }

  Future<List<RiderRequest>> _loadCandidateRiders(
    Session session, {
    required String vehicle,
    required String excludeUserKey,
    String? priorityUserKey,
  }) async {
    final prefs = await CommutePreference.db.find(
      session,
      where: (t) =>
          t.vehicle.equals(vehicle) & t.userKey.notEquals(excludeUserKey),
    );
    final keys = prefs.map((p) => p.userKey).toSet();
    final profiles = {
      for (final p in await CommuterProfile.db.find(
        session,
        where: (t) => t.userKey.inSet(keys),
      ))
        p.userKey: p,
    };
    final relMap = await MatchingAdapter.reliabilityMap(session, keys);
    final list = <RiderRequest>[];
    for (final pref in prefs) {
      final profile = profiles[pref.userKey];
      if (profile == null) continue;
      list.add(
        MatchingAdapter.toRiderRequest(
          profile,
          pref,
          reliability: relMap[pref.userKey] ?? 0.8,
        ),
      );
    }
    if (priorityUserKey != null) {
      list.sort((a, b) {
        if (a.userId == priorityUserKey) return -1;
        if (b.userId == priorityUserKey) return 1;
        return 0;
      });
    }
    return list;
  }

  Future<RideStateDto> _persistRideGroup(
    Session session,
    DriverOfferRecord offerRec,
    RideGroup group,
  ) async {
    final fare = const FareCalculator().split(
      group,
      const TripCosts(
        fuelPricePerLitre: serverPetrolPricePerLitre,
        parking: 30,
      ),
    );
    final groupRec = await RideGroupRecord.db.insertRow(
      session,
      RideGroupRecord(
        offerKey: offerRec.offerKey,
        driverUserKey: offerRec.driverUserKey,
        stage: 'confirmed',
        rideCode: '4821',
        departureAt: offerRec.departureAt,
        originLat: offerRec.originLat,
        originLng: offerRec.originLng,
        destLat: offerRec.destLat,
        destLng: offerRec.destLng,
        tolls: 0,
        parking: 30,
        totalKm: fare.totalKm,
        litres: fare.litres,
        fuelRupees: fare.fuelRupees,
        totalRupees: fare.totalRupees,
        driverShareRupees: fare.driverShare.totalRupees,
        standbyCount: group.standby.length,
        recurringDaysCsv: offerRec.recurringDaysCsv,
        confirmDeadlineAt: DateTime.now().toUtc().add(
          const Duration(minutes: 30),
        ),
      ),
    );
    final shareByUser = {for (final s in fare.shares) s.personId: s};
    for (final m in group.members) {
      final share = shareByUser[m.rider.userId];
      await RideMemberRecord.db.insertRow(
        session,
        RideMemberRecord(
          rideGroupId: groupRec.id!,
          riderUserKey: m.rider.userId,
          riderName: m.rider.name,
          pickupLat: m.rider.pickup.lat,
          pickupLng: m.rider.pickup.lng,
          dropLat: m.rider.drop.lat,
          dropLng: m.rider.drop.lng,
          pickupEta:
              group.plan.etaFor(m.rider.id, StopKind.pickup) ??
              offerRec.departureAt,
          inCarKm: share?.inCarKm ?? 0,
          sharedRupees: share?.sharedRupees ?? 0,
          detourRupees: share?.detourRupees ?? 0,
          totalRupees: share?.totalRupees ?? 0,
        ),
      );
    }
    return _broadcastState(session, groupRec);
  }

  Future<RideStateDto> _replaceMembersAndCosts(
    Session session,
    RideGroupRecord groupRec,
    RideGroup rebuilt,
  ) async {
    await RideMemberRecord.db.deleteWhere(
      session,
      where: (t) => t.rideGroupId.equals(groupRec.id!),
    );
    final fare = const FareCalculator().split(
      rebuilt,
      TripCosts(
        fuelPricePerLitre: serverPetrolPricePerLitre,
        tolls: groupRec.tolls,
        parking: groupRec.parking,
      ),
    );
    final updated = await RideGroupRecord.db.updateRow(
      session,
      groupRec.copyWith(
        totalKm: fare.totalKm,
        litres: fare.litres,
        fuelRupees: fare.fuelRupees,
        totalRupees: fare.totalRupees,
        driverShareRupees: fare.driverShare.totalRupees,
        standbyCount: rebuilt.standby.length,
      ),
    );
    final shareByUser = {for (final s in fare.shares) s.personId: s};
    for (final m in rebuilt.members) {
      final share = shareByUser[m.rider.userId];
      await RideMemberRecord.db.insertRow(
        session,
        RideMemberRecord(
          rideGroupId: updated.id!,
          riderUserKey: m.rider.userId,
          riderName: m.rider.name,
          pickupLat: m.rider.pickup.lat,
          pickupLng: m.rider.pickup.lng,
          dropLat: m.rider.drop.lat,
          dropLng: m.rider.drop.lng,
          pickupEta:
              rebuilt.plan.etaFor(m.rider.id, StopKind.pickup) ??
              updated.departureAt,
          inCarKm: share?.inCarKm ?? 0,
          sharedRupees: share?.sharedRupees ?? 0,
          detourRupees: share?.detourRupees ?? 0,
          totalRupees: share?.totalRupees ?? 0,
        ),
      );
    }
    return _broadcastState(session, updated);
  }

  Future<RideStateDto> _buildRideState(
    Session session,
    RideGroupRecord group,
  ) async {
    final driver = await CommuterProfile.db.findFirstRow(
      session,
      where: (t) => t.userKey.equals(group.driverUserKey),
    );
    final members = await RideMemberRecord.db.find(
      session,
      where: (t) => t.rideGroupId.equals(group.id!),
      orderBy: (t) => t.pickupEta,
    );
    return RideStateDto(
      group: group,
      driver:
          driver ??
          CommuterProfile(
            userKey: group.driverUserKey,
            name: 'Driver',
            initials: 'DR',
            headline: 'Driver',
            referralCode: 'WAYV-DRV',
          ),
      members: members,
    );
  }

  Future<RideStateDto> _broadcastState(
    Session session,
    RideGroupRecord group,
  ) async {
    final state = await _buildRideState(session, group);
    await session.messages.postMessage(_channel(group.id!), state);
    return state;
  }
}
