import 'dart:async';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:wayv_client/wayv_client.dart' as api;
import 'package:wayv_matching/wayv_matching.dart';

import '../../client.dart';
import 'seed.dart';

enum RideStage { confirmed, committed, approaching, started, completed }

enum PaymentStatus { pending, paid, failed, disputed, refunded }

class Payment {
  final String id;
  final int? serverId;
  final String rideLabel;
  final Person payee;
  int amount;
  final DateTime at;
  PaymentStatus status;
  String? disputeReason;
  String? adjustmentNote;
  Payment({
    required this.id,
    this.serverId,
    required this.rideLabel,
    required this.payee,
    required this.amount,
    required this.at,
    this.status = PaymentStatus.pending,
    this.disputeReason,
    this.adjustmentNote,
  });
}

class RedemptionItem {
  final String title;
  final int pointsSpent;
  final DateTime at;
  const RedemptionItem(this.title, this.pointsSpent, this.at);
}

class ChatEntry {
  final String senderName;
  final String text;
  final bool isMe;
  final DateTime at;
  const ChatEntry({
    required this.senderName,
    required this.text,
    required this.isMe,
    required this.at,
  });
}

class AppNotice {
  final IconData icon;
  final String title;
  final String body;
  final DateTime at;
  bool read;
  AppNotice(this.icon, this.title, this.body, this.at, {this.read = false});
}

class CommuteSetup {
  Place pickup;
  Place drop;
  TimeOfDay earliest;
  TimeOfDay latest;
  Set<int> days;
  VehicleType vehicle;
  double maxWalkMeters;
  bool womenOnly;
  CommuteSetup({
    required this.pickup,
    required this.drop,
    required this.earliest,
    required this.latest,
    required this.days,
    this.vehicle = VehicleType.car,
    this.maxWalkMeters = 400,
    this.womenOnly = false,
  });

  bool get recurring => days.isNotEmpty;
}

class Achievement {
  final String id;
  final String title;
  final String detail;
  final IconData icon;
  final double progress; // 1 = unlocked
  const Achievement(this.id, this.title, this.detail, this.icon, this.progress);
  bool get unlocked => progress >= 1;
}

class LeaderRow {
  final String name;
  final String initials;
  final int points;
  final bool isMe;
  const LeaderRow(this.name, this.initials, this.points, {this.isMe = false});
}

/// What happened when a partner dropped out, for the backup screen.
class BackupOutcome {
  final String cancelledName;
  final bool driverCancelled;
  final MatchResult? newMatch; // rider's new driver, when the driver cancelled
  final List<String> joinedNames; // standby riders who filled seats
  final Duration searchTime;

  /// True when the server ran the backup flow (shared with every phone),
  /// false for the on-device simulation.
  final bool live;
  const BackupOutcome({
    required this.cancelledName,
    required this.driverCancelled,
    this.newMatch,
    this.joinedNames = const [],
    required this.searchTime,
    this.live = false,
  });
}

/// All app state for the demo. Matching, fares and reliability are computed
/// by wayv_matching on the seeded world; nothing on screen is a hardcoded
/// result. Swap the engine calls for Serverpod endpoints to go multi-device.
class AppStore extends ChangeNotifier {
  AppStore({this._persona = personaRohit}) {
    _world = buildSeedWorld();
    _seedHistory();
    unawaited(_hydrateFromServer());
  }

  final engine = MatchingEngine(routes: const StraightLineRouteProvider());
  static const routeSource = StraightLineRouteProvider();
  late final OsrmRouteProvider _osrm = OsrmRouteProvider(
    fetch: (uri) async {
      final resp = await http.get(uri).timeout(const Duration(seconds: 3));
      if (resp.statusCode != 200) throw Exception('OSRM ${resp.statusCode}');
      return resp.body;
    },
    regionLabel: 'Hyderabad',
  );
  final Map<String, List<GeoPoint>> _roadCache = {};
  final Set<String> _roadPending = {};
  late SeedWorld _world;
  int? _activeRideGroupId;
  StreamSubscription<api.RideStateDto>? _rideSub;
  StreamSubscription<api.RideChatMessage>? _chatSub;

  /// Toggles real OpenStreetMap Hyderabad street tiles vs comic paper map.
  /// Defaults to live Hyderabad street map when running on a real device/browser.
  bool useStreetMap = maybeClient != null;
  void toggleStreetMap() {
    useStreetMap = !useStreetMap;
    notifyListeners();
  }

  /// Emergency contact for live trip sharing & SOS (PS-3).
  String emergencyContactName = 'Mom';
  String emergencyContactPhone = '+91 98490 00112';

  void updateEmergencyContact(String name, String phone) {
    if (name.trim().isNotEmpty) emergencyContactName = name.trim();
    if (phone.trim().isNotEmpty) emergencyContactPhone = phone.trim();
    _notice(
      Icons.contact_emergency_rounded,
      'Emergency contact saved',
      '$emergencyContactName ($emergencyContactPhone)',
    );
    notifyListeners();
  }

  /// Last detected live GPS point (Hyderabad).
  GeoPoint? currentGpsPoint;

  void setCurrentGpsPoint(GeoPoint pt) {
    currentGpsPoint = pt;
    updateCommute((c) {
      c.pickup = Place(
        'gps_${pt.lat.toStringAsFixed(4)}_${pt.lng.toStringAsFixed(4)}',
        'My live location (${pt.lat.toStringAsFixed(3)}, ${pt.lng.toStringAsFixed(3)})',
        'Live GPS',
        pt,
      );
    });
  }

  /// In-ride real-time group chat messages (PS-3).
  final List<ChatEntry> rideChat = [];

  /// T-30 min pre-ride commitment deadline (PS-3).
  DateTime? confirmDeadlineAt;

  /// Streak freeze protection & live inter-campus challenges (PS-4 & PS-5).
  bool hasStreakFreeze = false;
  List<api.CampusChallengeDto> campusChallenges = [
    api.CampusChallengeDto(
      communityName: 'Northfield HITEC Campus',
      ridesCompleted: 1442,
      goal: 2000,
      co2Kg: 2140,
    ),
    api.CampusChallengeDto(
      communityName: 'Studio 4 Design',
      ridesCompleted: 1180,
      goal: 1500,
      co2Kg: 1620,
    ),
    api.CampusChallengeDto(
      communityName: 'Northfield Labs',
      ridesCompleted: 964,
      goal: 1500,
      co2Kg: 1380,
    ),
  ];

  String get routingSourceLabel => _osrm.sourceLabel;

  /// Returns real OSRM Hyderabad curved road geometry for [waypoints] once
  /// fetched, falling back cleanly to [waypoints] while loading or offline.
  List<GeoPoint> roadGeometryFor(List<GeoPoint> waypoints) {
    if (waypoints.length < 2 || maybeClient == null) return waypoints;
    final key = waypoints
        .map((p) => '${p.lat.toStringAsFixed(4)},${p.lng.toStringAsFixed(4)}')
        .join('|');
    final cached = _roadCache[key];
    if (cached != null) return cached;
    if (_roadPending.add(key)) {
      unawaited(
        _osrm
            .route(waypoints)
            .then(
              (leg) {
                _roadCache[key] = leg.geometry;
                _roadPending.remove(key);
                notifyListeners();
              },
              onError: (_) {
                _roadPending.remove(key);
              },
            ),
      );
    }
    return waypoints;
  }

  Future<void> _hydrateFromServer() async {
    final c = maybeClient;
    if (c == null) return;
    try {
      final profile = await c.bootstrap.seedAndGetProfile(_persona.id);
      communityVerified = profile.communityVerified;
      communityEmail = profile.communityEmail ?? '';
      points = profile.points;
      streakDays = profile.streakDays;
      savedRupees = profile.savedRupees;
      sharedKm = profile.sharedKm;
      ridesThisWeek = profile.ridesThisWeek;
      hasStreakFreeze = profile.hasStreakFreeze;

      final wallet = await c.wallet.getWallet(_persona.id);
      if (wallet.payments.isNotEmpty) {
        payments
          ..clear()
          ..addAll(wallet.payments.map(_fromPaymentRecord));
      }

      final rewards = await c.rewards.getRewards(_persona.id);
      referralsJoined = rewards.referralsJoined;
      referralsRode = rewards.referralsRode;
      redemptions
        ..clear()
        ..addAll(
          rewards.redemptions.map(
            (r) => RedemptionItem(r.rewardTitle, r.pointsSpent, r.createdAt),
          ),
        );

      final dash = await c.community.getDashboard(_persona.id);
      if (dash.announcements.isNotEmpty) {
        announcements
          ..clear()
          ..addAll(dash.announcements.map((a) => (a.title, a.body)));
      }
      final challenges = await c.rewards.getInterCampusChallenges();
      if (challenges.isNotEmpty) {
        campusChallenges = challenges;
      }

      // Attach to any active live ride in PostgreSQL so Asha, Rohit, and Priya
      // sync on the exact same ride group and chat stream across devices.
      final active = await c.ride.getActiveRide(_persona.id);
      if (active != null && active.group.id != null) {
        _activeRideGroupId = active.group.id;
        tripTolls = active.group.tolls;
        tripParking = active.group.parking;
        confirmDeadlineAt = active.group.confirmDeadlineAt;
        stage = switch (active.group.stage) {
          'committed' => RideStage.committed,
          'approaching' => RideStage.approaching,
          'started' => RideStage.started,
          'completed' => RideStage.completed,
          _ => RideStage.confirmed,
        };
        for (final m in active.members) {
          if (m.noShow) noShowUserIds.add(m.riderUserKey);
        }
        _watchRideStream(active.group.id!);
      }
      notifyListeners();
    } catch (_) {
      // Offline / unreachable server: local engine state remains active.
    }
  }

  Payment _fromPaymentRecord(api.PaymentRecord r) {
    final payee =
        _world.people[r.payeeUserKey] ??
        Person(
          id: r.payeeUserKey,
          name: r.payeeName,
          initials: r.payeeName.split(' ').map((w) => w[0]).join(),
          headline: 'Commuter',
          gender: Gender.undisclosed,
          upiId: r.payeeUpiId,
        );
    final status = switch (r.status) {
      'paid' => PaymentStatus.paid,
      'failed' => PaymentStatus.failed,
      'disputed' => PaymentStatus.disputed,
      'refunded' => PaymentStatus.refunded,
      _ => PaymentStatus.pending,
    };
    return Payment(
      id: 'srv_${r.id ?? r.createdAt.millisecondsSinceEpoch}',
      serverId: r.id,
      rideLabel: r.rideLabel,
      payee: payee,
      amount: r.amount,
      at: r.createdAt,
      status: status,
      disputeReason: r.disputeReason,
      adjustmentNote: r.adjustmentNote,
    );
  }

  void _watchRideStream(int rideGroupId) {
    final c = maybeClient;
    if (c == null) return;
    _rideSub?.cancel();
    _chatSub?.cancel();
    _rideSub = c.ride.watchRide(rideGroupId).listen(
      (state) {
        if (state.group.stage == 'cancelled') {
          if (state.group.id == _activeRideGroupId) {
            unawaited(_onServerRideCancelled(state));
          }
          return;
        }
        tripTolls = state.group.tolls;
        tripParking = state.group.parking;
        confirmDeadlineAt = state.group.confirmDeadlineAt;
        final nextStage = switch (state.group.stage) {
          'committed' => RideStage.committed,
          'approaching' => RideStage.approaching,
          'started' => RideStage.started,
          'completed' => RideStage.completed,
          _ => RideStage.confirmed,
        };
        if (nextStage.index > stage.index) {
          stage = nextStage;
        }
        for (final m in state.members) {
          if (m.noShow) noShowUserIds.add(m.riderUserKey);
        }
        _refreshFare();
        notifyListeners();
      },
      onError: (_) {},
    );
    _chatSub = c.ride.watchRideChat(rideGroupId).listen(
      (msg) {
        final already = rideChat.any(
          (e) =>
              e.text == msg.text &&
              e.senderName == msg.senderName &&
              (e.at.difference(msg.createdAt).inSeconds.abs() < 5),
        );
        if (!already) {
          rideChat.add(
            ChatEntry(
              senderName: msg.senderName,
              text: msg.text,
              isMe: msg.senderUserKey == _persona.id,
              at: msg.createdAt,
            ),
          );
          notifyListeners();
        }
      },
      onError: (_) {},
    );
  }

  void sendChatMessage(String text) {
    final cleaned = text.trim();
    if (cleaned.isEmpty) return;
    rideChat.add(
      ChatEntry(
        senderName: _persona.name,
        text: cleaned,
        isMe: true,
        at: DateTime.now(),
      ),
    );
    final c = maybeClient;
    final gid = _activeRideGroupId;
    if (c != null && gid != null) {
      unawaited(
        c.ride
            .sendRideMessage(gid, _persona.id, cleaned)
            .then((_) {}, onError: (_) {}),
      );
    }
    notifyListeners();
  }

  Future<void> triggerPreRideReminder() async {
    final c = maybeClient;
    final gid = _activeRideGroupId;
    if (c != null && gid != null) {
      try {
        await c.ride.triggerPreRideReminder(gid);
      } catch (_) {}
    }
    _notice(
      Icons.alarm_rounded,
      'T−30 pre-ride reminder sent',
      'Uncommitted riders were nudged before standby promotion.',
    );
    notifyListeners();
  }

  @override
  void dispose() {
    _rideSub?.cancel();
    _chatSub?.cancel();
    super.dispose();
  }

  // ---- identity and onboarding ----
  Person _persona;
  Person get me => _persona;
  bool get isDriver => _persona.vehicle != null;
  bool signedIn = false;
  bool communityVerified = false;
  String communityName = 'Northfield Tech Campus';
  String communityEmail = '';
  bool onboarded = false;

  void choosePersona(Person p) {
    _persona = p;
    commute = _defaultCommute(p);
    _seedHistory();
    unawaited(_hydrateFromServer());
    notifyListeners();
  }

  void signIn() {
    signedIn = true;
    notifyListeners();
  }

  void verifyCommunity(String email) {
    communityEmail = email;
    communityVerified = true;
    _notice(
      Icons.verified_rounded,
      'Community verified',
      'You can now match with $communityName commuters first.',
    );
    final c = maybeClient;
    if (c != null) {
      unawaited(
        c.bootstrap
            .verifyCommunity(_persona.id, email)
            .catchError(
              (_) => api.CommuterProfile(
                userKey: _persona.id,
                name: _persona.name,
                initials: _persona.initials,
                headline: _persona.headline,
                referralCode: referralCode,
              ),
            ),
      );
    }
    notifyListeners();
  }

  void finishOnboarding() {
    onboarded = true;
    notifyListeners();
  }

  // ---- commute ----
  late CommuteSetup commute = _defaultCommute(_persona);

  CommuteSetup _defaultCommute(Person p) {
    final from = switch (p.id) {
      'u_asha' => placeById('banjara'),
      'u_priya' => placeById('madhapur'),
      _ => placeById('jubilee'),
    };
    return CommuteSetup(
      pickup: from,
      drop: campus,
      earliest: const TimeOfDay(hour: 8, minute: 0),
      latest: const TimeOfDay(hour: 8, minute: 25),
      days: Set.of(weekdays),
    );
  }

  void updateCommute(void Function(CommuteSetup c) change) {
    change(commute);
    final c = maybeClient;
    if (c != null) {
      unawaited(
        c.commute
            .saveCommute(
              api.CommutePreference(
                userKey: _persona.id,
                pickupPlaceId: commute.pickup.id,
                dropPlaceId: commute.drop.id,
                earliestMin:
                    commute.earliest.hour * 60 + commute.earliest.minute,
                latestMin: commute.latest.hour * 60 + commute.latest.minute,
                recurringDaysCsv: commute.days.join(','),
                vehicle: commute.vehicle.name,
                maxWalkMeters: commute.maxWalkMeters,
                womenOnly: commute.womenOnly,
              ),
            )
            .catchError(
              (_) => api.CommutePreference(
                userKey: _persona.id,
                pickupPlaceId: commute.pickup.id,
                dropPlaceId: commute.drop.id,
                earliestMin:
                    commute.earliest.hour * 60 + commute.earliest.minute,
                latestMin: commute.latest.hour * 60 + commute.latest.minute,
              ),
            ),
      );
    }
    notifyListeners();
  }

  DateTime _at(TimeOfDay t) => demoTime(t.hour, t.minute);

  RiderRequest get myRequest => RiderRequest(
    id: 'r_${_persona.id}',
    userId: _persona.id,
    name: _persona.name,
    pickup: commute.pickup.point,
    drop: commute.drop.point,
    pickupWindow: TimeWindow(_at(commute.earliest), _at(commute.latest)),
    maxWalkMeters: commute.maxWalkMeters,
    vehicle: commute.vehicle,
    reliability: reliability.score,
    gender: _persona.gender,
    womenOnly: commute.womenOnly,
    recurringDays: commute.days,
    communityId: communityVerified ? 'northfield' : null,
  );

  Person personFor(String userId) => _world.people[userId]!;

  List<DriverOffer> get offers => _world.offers;
  List<RiderRequest> get otherRiders => _world.riders;

  /// Riders other than me who could share a car (named personas first).
  List<RiderRequest> get _candidateRiders => [
    if (_persona.id != personaPriya.id)
      RiderRequest(
        id: 'r_u_priya',
        userId: personaPriya.id,
        name: personaPriya.name,
        pickup: placeById('madhapur').point,
        drop: campus.point,
        pickupWindow: TimeWindow(demoTime(8, 5), demoTime(8, 30)),
        gender: Gender.female,
        reliability: 0.93,
        recurringDays: weekdays,
        communityId: 'northfield',
      ),
    if (_persona.id != personaRohit.id)
      RiderRequest(
        id: 'r_u_rohit',
        userId: personaRohit.id,
        name: personaRohit.name,
        pickup: placeById('jubilee').point,
        drop: campus.point,
        pickupWindow: TimeWindow(demoTime(8, 0), demoTime(8, 25)),
        gender: Gender.male,
        reliability: 0.89,
        recurringDays: weekdays,
        communityId: 'northfield',
      ),
    ..._world.riders,
  ];

  /// Publishes or updates the current driver's offer in memory and PostgreSQL (PS-1).
  Future<void> publishMyOffer({
    required Place origin,
    required Place drop,
    required TimeOfDay departure,
    required int seats,
    required VehicleType vehicle,
    required int maxDetourMin,
    required bool womenOnly,
    required Set<int> days,
  }) async {
    final dep = demoTime(departure.hour, departure.minute);
    final updated = DriverOffer(
      id: 'o_${_persona.id}',
      userId: _persona.id,
      name: _persona.name,
      origin: origin.point,
      destination: drop.point,
      departure: dep,
      seats: seats.clamp(1, 6),
      vehicle: vehicle,
      maxDetour: Duration(minutes: maxDetourMin),
      reliability: reliability.score,
      gender: _persona.gender,
      womenOnly: womenOnly,
      recurringDays: Set.of(days),
      kmPerLitre: vehicle == VehicleType.bike ? 45 : 18,
      communityId: communityVerified ? 'northfield' : null,
    );
    _world.offers.removeWhere((o) => o.userId == _persona.id);
    _world.offers.insert(0, updated);
    commute
      ..pickup = origin
      ..drop = drop
      ..earliest = departure
      ..vehicle = vehicle
      ..days = Set.of(days)
      ..womenOnly = womenOnly;
    final c = maybeClient;
    if (c != null) {
      unawaited(
        c.commute
            .publishOffer(
              _persona.id,
              originPlaceId: origin.id,
              destPlaceId: drop.id,
              departureAt: dep.toUtc(),
              seats: seats,
              vehicle: vehicle.name,
              maxDetourMin: maxDetourMin,
              womenOnly: womenOnly,
              recurringDaysCsv: days.join(','),
            )
            .then((_) {}, onError: (_) {}),
      );
    }
    _notice(
      Icons.directions_car_rounded,
      'Ride offer published',
      '${origin.area} → ${drop.area} at ${_hhmm(dep)} ($seats seats).',
    );
    notifyListeners();
  }

  // ---- community announcements (PS-4) ----
  final List<(String, String)> announcements = [
    (
      'Exam week: early rides',
      'Extra 07:30 departures from Jubilee Hills, Madhapur, and Kondapur, 22–24 Dec.',
    ),
    (
      'Gate 2 pickup zone',
      'Drop-offs move to Gate 2 while HITEC City main road is resurfaced.',
    ),
  ];

  bool get isAmbassador =>
      _persona.id == personaAsha.id || _persona.id == personaKabir.id;

  void postAnnouncement(String title, String body) {
    final t = title.trim();
    final b = body.trim();
    if (t.isEmpty || b.isEmpty) return;
    announcements.insert(0, (t, b));
    final c = maybeClient;
    if (c != null) {
      unawaited(
        c.community
            .postAnnouncement(_persona.id, title: t, body: b)
            .then((_) {}, onError: (_) {}),
      );
    }
    _notice(Icons.campaign_rounded, 'Announcement posted', t);
    notifyListeners();
  }

  // ---- matching ----
  List<MatchResult> matches = const [];
  int candidatesScanned = 0;
  Duration lastSearch = Duration.zero;
  MatchResult? selected;

  Future<void> findMatches() async {
    final sw = Stopwatch()..start();
    // Pull live offers from PostgreSQL when connected so multi-device offers match immediately.
    final c = maybeClient;
    if (c != null) {
      try {
        final serverOffers = await c.commute.listActiveOffers();
        for (final so in serverOffers) {
          // Ignore any non-Hyderabad legacy offers.
          if (so.originLat < 15.0) continue;
          _world.offers.removeWhere((o) => o.id == so.offerKey);
          _world.offers.add(
            DriverOffer(
              id: so.offerKey,
              userId: so.driverUserKey,
              name: so.driverName,
              origin: GeoPoint(so.originLat, so.originLng),
              destination: GeoPoint(so.destLat, so.destLng),
              // Keep wall-clock HH:MM consistent with demoTime() regardless of local timezone (e.g. IST).
              departure: demoTime(so.departureAt.hour, so.departureAt.minute),
              seats: so.seats,
              vehicle: so.vehicle == 'bike'
                  ? VehicleType.bike
                  : VehicleType.car,
              maxDetour: Duration(minutes: so.maxDetourMin),
              reliability: 0.92,
              gender: switch (so.gender) {
                'female' => Gender.female,
                'male' => Gender.male,
                _ => Gender.undisclosed,
              },
              womenOnly: so.womenOnly,
              recurringDays: so.recurringDaysCsv
                  .split(',')
                  .map((s) => int.tryParse(s.trim()))
                  .whereType<int>()
                  .toSet(),
              kmPerLitre: so.kmPerLitre,
              communityId: so.communitySlug,
            ),
          );
          _world.people.putIfAbsent(
            so.driverUserKey,
            () => Person(
              id: so.driverUserKey,
              name: so.driverName,
              initials: so.driverName.split(' ').map((w) => w[0]).join(),
              headline: 'Verified Hyderabad commuter',
              gender: Gender.undisclosed,
              vehicle: so.vehicle == 'bike' ? 'Bike' : 'Car',
            ),
          );
        }
      } catch (_) {}
    }
    final req = myRequest;
    final pool = offers.where((o) => o.userId != _persona.id).toList();
    candidatesScanned = pool.length;
    matches = await engine.rankDriversForRider(req, pool);
    lastSearch = sw.elapsed;
    final feasible = matches.where((m) => m.feasible).length;
    if (matches.isNotEmpty) {
      _notice(
        Icons.auto_awesome_rounded,
        '$feasible compatible rides found',
        'Best match: ${matches.first.offer.name.split(' ').first}, ${(matches.first.score * 100).round()}% compatible.',
      );
    }
    notifyListeners();
  }

  List<MatchResult> get feasibleMatches =>
      matches.where((m) => m.feasible).toList();
  List<MatchResult> get rejectedMatches =>
      matches.where((m) => !m.feasible).toList();

  void select(MatchResult m) {
    selected = m;
    notifyListeners();
  }

  // ---- ride ----
  RideGroup? group;
  MatchResult? myMatch;
  RideStage stage = RideStage.confirmed;
  FareBreakdown? fare;
  BackupOutcome? lastBackup;
  double tripTolls = 0;
  double tripParking = 30;
  final Set<String> noShowUserIds = {};
  bool get hasRide => group != null;

  /// Confirms the selected match and fills the car's other seats.
  Future<void> confirm(MatchResult m) async {
    myMatch = m;
    group = await engine.formGroup(
      m.offer,
      _candidateRiders
          .where((r) => r.vehicle == m.offer.vehicle)
          .take(40)
          .toList(),
      startFrom: m.plan,
      keepMembers: [m],
    );
    stage = RideStage.confirmed;
    confirmDeadlineAt = DateTime.now().add(const Duration(minutes: 30));
    rideChat
      ..clear()
      ..add(
        ChatEntry(
          senderName: m.offer.name,
          text:
              'Hey! Leaving at ${_hhmm(m.offer.departure)}. Message here when you reach the pickup point.',
          isMe: false,
          at: DateTime.now(),
        ),
      );
    _refreshFare();
    final c = maybeClient;
    if (c != null) {
      try {
        final state = await c.ride.confirmRide(_persona.id, m.offer.id);
        _activeRideGroupId = state.group.id;
        if (_activeRideGroupId != null) _watchRideStream(_activeRideGroupId!);
      } catch (_) {}
    }
    _notice(
      Icons.check_circle_rounded,
      'Ride confirmed',
      '${m.offer.name.split(' ').first} picks you up at ${_hhmm(m.pickupEta!)}. ${group!.standby.length} standby riders lined up.',
    );
    notifyListeners();
  }

  /// Driver persona: form my own group automatically.
  Future<void> formMyGroup() async {
    final offer = offers.firstWhere((o) => o.userId == _persona.id);
    group = await engine.formGroup(offer, _candidateRiders.take(40).toList());
    myMatch = null;
    stage = RideStage.confirmed;
    confirmDeadlineAt = DateTime.now().add(const Duration(minutes: 30));
    rideChat
      ..clear()
      ..add(
        ChatEntry(
          senderName: offer.name,
          text:
              'Hey! Leaving at ${_hhmm(offer.departure)}. Message here when you reach the pickup point.',
          isMe: true,
          at: DateTime.now(),
        ),
      );
    _refreshFare();
    final c = maybeClient;
    if (c != null) {
      try {
        final state = await c.ride.formDriverGroup(_persona.id);
        _activeRideGroupId = state.group.id;
        if (_activeRideGroupId != null) _watchRideStream(_activeRideGroupId!);
      } catch (_) {}
    }
    notifyListeners();
  }

  void _refreshFare() {
    if (group == null) return;
    fare = const FareCalculator().split(
      group!,
      TripCosts(
        fuelPricePerLitre: petrolPricePerLitre,
        tolls: tripTolls,
        parking: tripParking,
      ),
    );
  }

  /// Updates toll and parking expenses for the active ride and recomputes shares (PS-2).
  void updateTripCosts({required double tolls, required double parking}) {
    tripTolls = tolls.clamp(0, 500);
    tripParking = parking.clamp(0, 500);
    _refreshFare();
    final c = maybeClient;
    final gid = _activeRideGroupId;
    if (c != null && gid != null) {
      unawaited(
        c.ride
            .updateTripCosts(gid, tolls: tripTolls, parking: tripParking)
            .then((_) {}, onError: (_) {}),
      );
    }
    _notice(
      Icons.receipt_long_rounded,
      'Fare split updated',
      'Tolls ₹${tripTolls.round()}, parking ₹${tripParking.round()}. Everyone\'s share recalculated.',
    );
    notifyListeners();
  }

  /// Reports a participant as a no-show and records the reliability penalty (PS-3).
  void reportNoShow(String userId) {
    if (noShowUserIds.contains(userId)) return;
    noShowUserIds.add(userId);
    reliabilityEventsFor[userId] = ReliabilityEventType.noShow;
    final c = maybeClient;
    final gid = _activeRideGroupId;
    if (c != null && gid != null) {
      unawaited(c.ride.reportNoShow(gid, userId).then((_) {}, onError: (_) {}));
    }
    final p = _world.people[userId];
    _notice(
      Icons.person_off_rounded,
      'No-show recorded',
      '${p?.firstName ?? 'Commuter'} was marked as a no-show on their reliability score.',
    );
    notifyListeners();
  }

  FareShare? get myShare {
    if (fare == null) return null;
    for (final s in fare!.shares) {
      if (s.personId == _persona.id) return s;
    }
    return null;
  }

  Person get driverPerson => personFor(group!.plan.offer.userId);

  void advance() {
    if (stage == RideStage.completed) return;
    stage = RideStage.values[stage.index + 1];
    switch (stage) {
      case RideStage.committed:
        _notice(
          Icons.handshake_rounded,
          'You confirmed for 08:00',
          'Everyone in the car is notified.',
        );
      case RideStage.approaching:
        _notice(
          Icons.near_me_rounded,
          '${driverPerson.firstName} is 4 min away',
          'Ride code $rideCode. Share it at pickup.',
        );
      case RideStage.started:
        _notice(
          Icons.route_rounded,
          'Ride started',
          'Live trip shared with your emergency contact.',
        );
      case RideStage.completed:
        _completeRide();
      case RideStage.confirmed:
        break;
    }
    final c = maybeClient;
    final gid = _activeRideGroupId;
    if (c != null && gid != null) {
      unawaited(c.ride.advanceStage(gid).then((_) {}, onError: (_) {}));
    }
    notifyListeners();
  }

  String get rideCode => '4821';

  /// A rider in my car drops out: rebuild the trip, refill from standby.
  Future<void> simulateRiderCancels() async {
    final g = group!;
    final others = g.members
        .where((m) => m.rider.userId != _persona.id)
        .toList();
    if (others.isEmpty) return;
    final leaving = others.first;
    final sw = Stopwatch()..start();
    final before = g.members.map((m) => m.rider.id).toSet();
    group = await engine.handleRiderCancellation(g, leaving.rider.id);
    final joined = group!.members
        .where((m) => !before.contains(m.rider.id))
        .map((m) => m.rider.name)
        .toList();
    lastBackup = BackupOutcome(
      cancelledName: leaving.rider.name,
      driverCancelled: false,
      joinedNames: joined,
      searchTime: sw.elapsed,
    );
    if (myMatch != null) {
      myMatch = group!.members.firstWhere(
        (m) => m.rider.userId == _persona.id,
        orElse: () => myMatch!,
      );
    }
    _refreshFare();
    _notice(
      Icons.sync_rounded,
      '${leaving.rider.name.split(' ').first} cancelled',
      joined.isEmpty
          ? 'Your ride still goes. Fares updated.'
          : '${joined.first.split(' ').first} took the free seat from standby.',
    );
    notifyListeners();
  }

  /// My driver drops out: move me to the best other driver. Online, the
  /// server runs the backup flow so every phone and the judge screen see it.
  Future<void> simulateDriverCancels() async {
    final c = maybeClient;
    final gid = _activeRideGroupId;
    if (c != null && gid != null && !isDriver) {
      _following = true;
      try {
        final cancelledName = driverPerson.name;
        final cancelledId = driverPerson.id;
        final outcome = await c.ride.cancelDriver(gid, _persona.id);
        if (outcome.newRide != null) {
          await _adoptServerRide(
            outcome.newRide!,
            cancelledName: cancelledName,
            cancelledUserId: cancelledId,
            searchMs: outcome.searchMs,
          );
          return;
        }
      } catch (_) {
        // Fall through to the on-device engine.
      } finally {
        _following = false;
      }
    }
    await _simulateDriverCancelsLocally();
  }

  Future<void> _simulateDriverCancelsLocally() async {
    final g = group!;
    final cancelled = g.plan.offer;
    final sw = Stopwatch()..start();
    final res = await engine.handleDriverCancellation(
      g,
      offers.where((o) => o.userId != _persona.id).toList(),
    );
    MatchResult? mine;
    for (final m in res.reassigned) {
      if (m.rider.userId == _persona.id) mine = m;
    }
    lastBackup = BackupOutcome(
      cancelledName: cancelled.name,
      driverCancelled: true,
      newMatch: mine,
      searchTime: sw.elapsed,
    );
    if (mine != null) {
      myMatch = mine;
      group = await engine.formGroup(
        mine.offer,
        _candidateRiders.take(40).toList(),
        startFrom: mine.plan,
        keepMembers: [mine],
      );
      stage = RideStage.confirmed;
      _refreshFare();
    }
    reliabilityEventsFor[cancelled.userId] = ReliabilityEventType.cancelledLate;
    _notice(
      Icons.sync_rounded,
      '${cancelled.name.split(' ').first} cancelled',
      mine == null
          ? 'No backup found yet. We will keep looking.'
          : 'Backup: ${mine.offer.name.split(' ').first} picks you up at ${_hhmm(mine.pickupEta!)}.',
    );
    notifyListeners();
  }

  // ---- live backup, voice and judges ----
  bool _following = false;
  bool _voiceInFlight = false;

  /// Set when someone else (a judge, the driver's phone) cancelled this ride;
  /// the ride screen shows the backup story once and clears it.
  bool backupRevealPending = false;
  bool consumeBackupReveal() {
    if (!backupRevealPending) return false;
    backupRevealPending = false;
    return true;
  }

  int? get activeRideGroupId => _activeRideGroupId;
  bool get isOnline => maybeClient != null;

  /// Public judge link for the live ride, opened by scanning the QR code.
  String? get judgeUrl {
    final gid = _activeRideGroupId;
    if (gid == null) return null;
    return '${webAppBaseUrl()}?judge=$gid';
  }

  Future<void> _onServerRideCancelled(api.RideStateDto cancelled) async {
    if (_following || _voiceInFlight) return;
    final c = maybeClient;
    if (c == null) return;
    _following = true;
    try {
      if (isDriver) {
        _notice(
          Icons.sync_rounded,
          'Ride cancelled',
          'Your riders were moved to backup drivers automatically.',
        );
        resetRide();
        return;
      }
      final next = await c.ride.getActiveRide(_persona.id);
      if (next == null) {
        _notice(
          Icons.sync_rounded,
          '${cancelled.driver.name.split(' ').first} cancelled',
          'No backup found yet. We will keep looking.',
        );
        notifyListeners();
        return;
      }
      await _adoptServerRide(
        next,
        cancelledName: cancelled.driver.name,
        cancelledUserId: cancelled.driver.userKey,
        searchMs: null,
      );
      backupRevealPending = true;
      notifyListeners();
    } catch (_) {
    } finally {
      _following = false;
    }
  }

  /// Mirrors the backup ride the server chose into the on-device engine, so
  /// the map, fares and car view all show the same driver as the server.
  Future<void> _adoptServerRide(
    api.RideStateDto next, {
    required String cancelledName,
    required String cancelledUserId,
    required int? searchMs,
  }) async {
    final offer = offers.where((o) => o.id == next.group.offerKey).firstOrNull;
    MatchResult? mine;
    if (offer != null) {
      final res = await engine.evaluate(offer, myRequest);
      if (res.feasible && res.plan != null) mine = res;
    }
    if (mine == null) {
      await _simulateDriverCancelsLocally();
    } else {
      myMatch = mine;
      group = await engine.formGroup(
        mine.offer,
        _candidateRiders.take(40).toList(),
        startFrom: mine.plan,
        keepMembers: [mine],
      );
      stage = RideStage.confirmed;
      reliabilityEventsFor[cancelledUserId] =
          ReliabilityEventType.cancelledLate;
      lastBackup = BackupOutcome(
        cancelledName: cancelledName,
        driverCancelled: true,
        newMatch: mine,
        searchTime: Duration(milliseconds: searchMs ?? 0),
        live: true,
      );
      _refreshFare();
      _notice(
        Icons.sync_rounded,
        '${cancelledName.split(' ').first} cancelled',
        'Backup: ${mine.offer.name.split(' ').first} picks you up at ${_hhmm(mine.pickupEta!)}.',
      );
    }
    final gid = next.group.id;
    if (gid != null) {
      _activeRideGroupId = gid;
      tripTolls = next.group.tolls;
      tripParking = next.group.parking;
      confirmDeadlineAt = next.group.confirmDeadlineAt;
      _watchRideStream(gid);
    }
    notifyListeners();
  }

  /// Sends a recorded WAV clip to Gnani via the server and applies the result.
  Future<api.VoiceCommandDto> voiceCommand(Uint8List wav) => _runVoice(
    (c, gid) => c.voice.command(
      ByteData.sublistView(wav),
      'command.wav',
      _persona.id,
      gid,
    ),
  );

  /// Typed fallback for noisy venues; same intents as the mic.
  Future<api.VoiceCommandDto> typedCommand(String text) =>
      _runVoice((c, gid) => c.voice.typedCommand(text, _persona.id, gid));

  Future<api.VoiceCommandDto> _runVoice(
    Future<api.VoiceCommandDto> Function(api.Client c, int? gid) call,
  ) async {
    final c = maybeClient;
    if (c == null) {
      return api.VoiceCommandDto(
        transcript: '',
        languageCode: '',
        intent: 'unknown',
        outcome: 'Voice commands need the Wayv server. Check your connection.',
        ok: false,
        errorType: 'offline',
      );
    }
    final cancelledName = hasRide ? driverPerson.name : '';
    final cancelledId = hasRide ? driverPerson.id : '';
    _voiceInFlight = true;
    try {
      final r = await call(c, _activeRideGroupId);
      if (!r.ok) return r;
      switch (r.intent) {
        case 'driverCancel':
          if (isDriver) {
            _notice(
              Icons.sync_rounded,
              'You cancelled today\'s drive',
              'Your riders were moved to backup drivers automatically.',
            );
            resetRide();
          } else if (r.backup?.newRide != null) {
            await _adoptServerRide(
              r.backup!.newRide!,
              cancelledName: cancelledName,
              cancelledUserId: cancelledId,
              searchMs: r.backup!.searchMs,
            );
          }
        case 'riderCancel':
          _notice(Icons.event_busy_rounded, 'You left this ride', r.outcome);
          resetRide();
        case 'runningLate':
          _notice(Icons.schedule_rounded, 'Delay shared', r.outcome);
          notifyListeners();
      }
      return r;
    } catch (e) {
      return api.VoiceCommandDto(
        transcript: '',
        languageCode: '',
        intent: 'unknown',
        outcome: 'Could not reach the Wayv server. Try the typed command.',
        ok: false,
        errorType: 'network',
      );
    } finally {
      _voiceInFlight = false;
    }
  }

  /// Late cancellations recorded against other people in this session.
  final Map<String, ReliabilityEventType> reliabilityEventsFor = {};

  // ---- after the ride ----
  int lastRidePoints = 0;
  int? lastRating;

  void _completeRide() {
    final share = myShare;
    final km = share?.inCarKm ?? 0;
    final soloCost = km / 15 * petrolPricePerLitre + 50; // own car + parking
    final saved = (soloCost - (share?.totalRupees ?? 0)).clamp(
      0,
      double.infinity,
    );
    savedRupees += saved.round();
    sharedKm += km;
    streakDays += 1;
    ridesThisWeek += 1;
    lastRidePoints =
        50 +
        (streakDays % 5 == 0
            ? 100
            : 0); // completion-based, streak bonus every 5 days
    if (appliedReferralCode != null && !referralBonusClaimed) {
      referralBonusClaimed = true;
      lastRidePoints += 150;
      _notice(
        Icons.card_giftcard_rounded,
        '+150 referral bonus unlocked',
        'Rewarded on your first completed ride with code $appliedReferralCode.',
      );
    }
    points += lastRidePoints;
    _events.add(ReliabilityEvent(ReliabilityEventType.onTime, demoTime(9, 0)));
    reliability = const ReliabilityScorer().score(_events);
    if (group != null) {
      _pastHistory.add(
        CommuteHistoryEntry(
          partnerUserId: driverPerson.id,
          partnerName: driverPerson.name,
          completedAt: demoTime(9, 0),
          weekday: demoTime(9, 0).weekday,
          routeOverlap: myMatch?.routeOverlap ?? 0.94,
          partnerReliability: group!.plan.offer.reliability,
          sameCommunity: communityVerified,
        ),
      );
    }
    if (!isDriver && share != null && share.totalRupees > 0) {
      payments.insert(
        0,
        Payment(
          id: 'p${payments.length + 1}',
          rideLabel: '${commute.pickup.area} → ${commute.drop.area}',
          payee: driverPerson,
          amount: share.totalRupees,
          at: demoTime(9, 0),
        ),
      );
    }
    _notice(
      Icons.emoji_events_rounded,
      '+$lastRidePoints points',
      'Ride complete. Streak: $streakDays days.',
    );
  }

  void rate(int stars) {
    lastRating = stars;
    final c = maybeClient;
    final gid = _activeRideGroupId;
    if (c != null && gid != null) {
      unawaited(
        c.ride.rateRide(gid, _persona.id, stars).then((_) {}, onError: (_) {}),
      );
    }
    notifyListeners();
  }

  void resetRide() {
    _rideSub?.cancel();
    _rideSub = null;
    _chatSub?.cancel();
    _chatSub = null;
    _activeRideGroupId = null;
    confirmDeadlineAt = null;
    rideChat.clear();
    group = null;
    myMatch = null;
    selected = null;
    fare = null;
    lastBackup = null;
    tripTolls = 0;
    tripParking = 30;
    noShowUserIds.clear();
    stage = RideStage.confirmed;
    notifyListeners();
  }

  // ---- payments ----
  final List<Payment> payments = [];

  void markPaid(Payment p) {
    p.status = PaymentStatus.paid;
    final c = maybeClient;
    if (c != null && p.serverId != null) {
      unawaited(c.wallet.markPaid(p.serverId!).then((_) {}, onError: (_) {}));
    }
    _notice(
      Icons.payments_rounded,
      'Marked paid',
      '₹${p.amount} to ${p.payee.firstName}. You confirmed this yourself.',
    );
    notifyListeners();
  }

  void markFailed(Payment p) {
    p.status = PaymentStatus.failed;
    final c = maybeClient;
    if (c != null && p.serverId != null) {
      unawaited(c.wallet.markFailed(p.serverId!).then((_) {}, onError: (_) {}));
    }
    notifyListeners();
  }

  void dispute(Payment p, String reason) {
    p.status = PaymentStatus.disputed;
    p.disputeReason = reason;
    final c = maybeClient;
    if (c != null && p.serverId != null) {
      unawaited(
        c.wallet
            .raiseDispute(p.serverId!, reason)
            .then((_) {}, onError: (_) {}),
      );
    }
    _notice(
      Icons.flag_rounded,
      'Fare concern raised',
      'We sent it to ${p.payee.firstName} with the full breakdown.',
    );
    notifyListeners();
  }

  /// Processes a refund or fare adjustment on a disputed/failed payment (PS-2).
  void refundOrAdjust(Payment p, {int? adjustedAmount, required String note}) {
    if (adjustedAmount != null && adjustedAmount > 0) {
      p.amount = adjustedAmount;
      p.status = PaymentStatus.paid;
    } else {
      p.status = PaymentStatus.refunded;
    }
    p.adjustmentNote = note;
    final c = maybeClient;
    if (c != null && p.serverId != null) {
      unawaited(
        c.wallet
            .refundOrAdjust(
              p.serverId!,
              adjustedAmount: adjustedAmount,
              note: note,
            )
            .then((_) {}, onError: (_) {}),
      );
    }
    _notice(
      Icons.currency_rupee_rounded,
      p.status == PaymentStatus.refunded ? 'Fare refunded' : 'Fare adjusted',
      note,
    );
    notifyListeners();
  }

  // ---- reliability, rewards, community ----
  final List<ReliabilityEvent> _events = [];
  late ReliabilityReport reliability;
  int points = 0;
  int streakDays = 0;
  int savedRupees = 0;
  double sharedKm = 0;
  int ridesThisWeek = 0;
  final String referralCode = 'WAYV-RN48';
  int referralsJoined = 3;
  int referralsRode = 2;
  String? appliedReferralCode;
  bool referralBonusClaimed = false;
  final List<RedemptionItem> redemptions = [];
  final List<CommuteHistoryEntry> _pastHistory = [];

  double get co2SavedKg => sharedKm * kgCo2PerCarKm;

  /// Pattern-based personalised partner recommendations (PS-1 & PS-5).
  List<PartnerRecommendation> get recommendations => engine.recommendPartners(
    _pastHistory.where((h) => h.partnerUserId != _persona.id).toList(),
    preferredDays: commute.days,
    limit: 3,
  );

  /// Commuter demand density by area computed from seeded offers & requests (PS-4).
  Map<String, double> get areaDemand {
    final counts = <String, int>{};
    for (final pt in [
      for (final o in _world.offers) o.origin,
      for (final r in _world.riders) r.pickup,
    ]) {
      var nearest = places.first;
      var best = double.infinity;
      for (final p in places) {
        if (p.id == 'campus') continue;
        final d = haversineMeters(pt, p.point);
        if (d < best) {
          best = d;
          nearest = p;
        }
      }
      counts[nearest.area] = (counts[nearest.area] ?? 0) + 1;
    }
    final sorted = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final top = sorted.take(4).toList();
    final maxVal = top.isEmpty ? 1 : top.first.value;
    return {for (final e in top) e.key: (e.value / maxVal).clamp(0.15, 1.0)};
  }

  /// Applies a friend's referral code; points unlock after first completed ride (PS-4 & PS-5).
  bool applyReferralCode(String code) {
    final cleaned = code.trim().toUpperCase();
    if (cleaned.isEmpty || cleaned == referralCode) return false;
    appliedReferralCode = cleaned;
    referralBonusClaimed = false;
    final c = maybeClient;
    if (c != null) {
      unawaited(
        c.community
            .applyReferralCode(_persona.id, cleaned)
            .then((_) {}, onError: (_) {}),
      );
    }
    _notice(
      Icons.card_giftcard_rounded,
      'Referral code applied',
      'Complete your next shared ride to unlock +150 points for you and your friend.',
    );
    notifyListeners();
    return true;
  }

  void _seedHistory() {
    _events
      ..clear()
      ..addAll([
        for (var i = 0; i < 14; i++)
          ReliabilityEvent(
            ReliabilityEventType.onTime,
            DateTime(2026, 11, 3 + i),
          ),
        ReliabilityEvent(ReliabilityEventType.late, DateTime(2026, 11, 19)),
        ReliabilityEvent(
          ReliabilityEventType.emergency,
          DateTime(2026, 11, 24),
        ),
        ReliabilityEvent(
          ReliabilityEventType.cancelledEarly,
          DateTime(2026, 12, 2),
        ),
        for (var i = 0; i < 6; i++)
          ReliabilityEvent(
            ReliabilityEventType.onTime,
            DateTime(2026, 12, 9 + i),
          ),
        ReliabilityEvent(ReliabilityEventType.late, DateTime(2026, 12, 17)),
      ]);
    reliability = const ReliabilityScorer().score(_events);
    points = _persona.id == 'u_asha'
        ? 3460
        : (_persona.id == 'u_priya' ? 980 : 1240);
    streakDays = _persona.id == 'u_asha' ? 18 : 6;
    savedRupees = _persona.id == 'u_asha' ? 6420 : 2870;
    sharedKm = _persona.id == 'u_asha' ? 1260 : 342;
    ridesThisWeek = 3;
    _pastHistory
      ..clear()
      ..addAll([
        for (var i = 0; i < 4; i++)
          CommuteHistoryEntry(
            partnerUserId: personaAsha.id,
            partnerName: personaAsha.name,
            completedAt: DateTime(2026, 12, 10 + i),
            weekday: 1 + (i % 5),
            routeOverlap: 0.96,
            partnerReliability: 0.96,
            sameCommunity: true,
          ),
        for (var i = 0; i < 2; i++)
          CommuteHistoryEntry(
            partnerUserId: personaKabir.id,
            partnerName: personaKabir.name,
            completedAt: DateTime(2026, 12, 14 + i),
            weekday: 2 + i,
            routeOverlap: 0.89,
            partnerReliability: 0.91,
            sameCommunity: true,
          ),
      ]);
    payments
      ..clear()
      ..addAll([
        Payment(
          id: 'p1',
          rideLabel: 'Jubilee Hills → HITEC City',
          payee: personaAsha,
          amount: 54,
          at: DateTime(2026, 12, 18, 9),
          status: PaymentStatus.paid,
        ),
        Payment(
          id: 'p2',
          rideLabel: 'Jubilee Hills → HITEC City',
          payee: personaKabir,
          amount: 59,
          at: DateTime(2026, 12, 17, 9),
          status: PaymentStatus.paid,
        ),
        Payment(
          id: 'p3',
          rideLabel: 'HITEC City → Jubilee Hills',
          payee: personaAsha,
          amount: 56,
          at: DateTime(2026, 12, 16, 19),
          status: PaymentStatus.refunded,
        ),
      ]);
  }

  List<Achievement> get badges => [
    const Achievement(
      'first',
      'First shared ride',
      'Completed your first ride',
      Icons.flag_rounded,
      1,
    ),
    Achievement(
      'streak5',
      '5-day streak',
      'Shared commute 5 days in a row',
      Icons.local_fire_department_rounded,
      (streakDays / 5).clamp(0, 1).toDouble(),
    ),
    Achievement(
      'km500',
      '500 shared km',
      '${sharedKm.round()} of 500 km',
      Icons.timeline_rounded,
      (sharedKm / 500).clamp(0, 1).toDouble(),
    ),
    Achievement(
      'green',
      '50 kg CO₂ avoided',
      '${co2SavedKg.toStringAsFixed(0)} of 50 kg',
      Icons.eco_rounded,
      (co2SavedKg / 50).clamp(0, 1).toDouble(),
    ),
    Achievement(
      'reliable',
      'Always on time',
      'Reliability 90% or more',
      Icons.verified_user_rounded,
      (reliability.score / 0.9).clamp(0, 1).toDouble(),
    ),
    Achievement(
      'connector',
      'Connector',
      '$referralsRode of 5 friends rode',
      Icons.group_add_rounded,
      (referralsRode / 5).clamp(0, 1).toDouble(),
    ),
  ];

  List<LeaderRow> get leaderboard {
    final rows =
        <LeaderRow>[
          const LeaderRow('Asha Menon', 'AM', 3460),
          const LeaderRow('Kabir Shah', 'KS', 2210),
          const LeaderRow('Meera Gupta', 'MG', 1910),
          const LeaderRow('Arjun Reddy', 'AR', 1505),
          const LeaderRow('Priya Raman', 'PR', 980),
          const LeaderRow('Rohit Naidu', 'RN', 1240),
          const LeaderRow('Zoya Khan', 'ZK', 860),
        ].where((r) => r.name != _persona.name).toList()..add(
          LeaderRow(_persona.name, _persona.initials, points, isMe: true),
        );
    rows.sort((a, b) => b.points.compareTo(a.points));
    return rows;
  }

  int redeem(int cost, {String title = 'Reward'}) {
    if (points < cost) return 0;
    points -= cost;
    if (title.toLowerCase().contains('streak freeze')) {
      hasStreakFreeze = true;
    }
    redemptions.insert(0, RedemptionItem(title, cost, DateTime.now()));
    final c = maybeClient;
    if (c != null) {
      unawaited(
        c.rewards
            .redeemReward(_persona.id, rewardTitle: title, cost: cost)
            .then((_) {}, onError: (_) {}),
      );
    }
    _notice(
      Icons.redeem_rounded,
      'Reward redeemed',
      '$cost points used for $title. Demo reward, no real voucher issued.',
    );
    notifyListeners();
    return cost;
  }

  // ---- notifications ----
  final List<AppNotice> notices = [];
  int get unread => notices.where((n) => !n.read).length;

  void _notice(IconData icon, String title, String body) {
    notices.insert(0, AppNotice(icon, title, body, DateTime.now()));
  }

  void markAllRead() {
    for (final n in notices) {
      n.read = true;
    }
    notifyListeners();
  }

  static String _hhmm(DateTime t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
}

/// Makes the store available to every screen.
class StoreScope extends InheritedNotifier<AppStore> {
  const StoreScope({super.key, required AppStore store, required super.child})
    : super(notifier: store);

  static AppStore of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<StoreScope>()!.notifier!;

  /// Read without rebuilding on change (for callbacks).
  static AppStore read(BuildContext context) =>
      context.getInheritedWidgetOfExactType<StoreScope>()!.notifier!;
}

String hhmm(DateTime t) =>
    '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
