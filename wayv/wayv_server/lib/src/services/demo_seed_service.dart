import 'dart:math' as math;

import 'package:serverpod/serverpod.dart';
import 'package:wayv_matching/wayv_matching.dart';

import '../generated/protocol.dart';

/// Canonical Hyderabad corridor places shared by the server and demo seed.
class ServerPlace {
  final String id;
  final String name;
  final String area;
  final GeoPoint point;
  const ServerPlace(this.id, this.name, this.area, this.point);
}

const serverCampus = ServerPlace(
  'campus',
  'Northfield Tech Campus',
  'HITEC City',
  GeoPoint(17.4344, 78.3792),
);

const serverPlaces = <ServerPlace>[
  ServerPlace(
    'jubilee',
    'Jubilee Hills Checkpost',
    'Jubilee Hills',
    GeoPoint(17.4286, 78.4128),
  ),
  ServerPlace(
    'banjara',
    'Banjara Hills Rd No. 12',
    'Banjara Hills',
    GeoPoint(17.4126, 78.4398),
  ),
  ServerPlace(
    'madhapur',
    'Madhapur Cyber Towers',
    'Madhapur',
    GeoPoint(17.4483, 78.3915),
  ),
  ServerPlace(
    'begumpet',
    'Panjagutta / Begumpet',
    'Begumpet',
    GeoPoint(17.4375, 78.4482),
  ),
  ServerPlace(
    'kondapur',
    'Kondapur Junction',
    'Kondapur',
    GeoPoint(17.4600, 78.3646),
  ),
  ServerPlace(
    'gachibowli',
    'Gachibowli Circle',
    'Gachibowli',
    GeoPoint(17.4401, 78.3489),
  ),
  ServerPlace(
    'kphb',
    'Kukatpally KPHB Phase 1',
    'Kukatpally',
    GeoPoint(17.4948, 78.3996),
  ),
  ServerPlace(
    'miyapur',
    'Miyapur X Roads',
    'Miyapur',
    GeoPoint(17.4968, 78.3614),
  ),
  ServerPlace(
    'findist',
    'Financial District Waverock',
    'Financial District',
    GeoPoint(17.4193, 78.3404),
  ),
  serverCampus,
];

ServerPlace serverPlaceById(String id) => serverPlaces.firstWhere(
  (p) => p.id == id,
  orElse: () => serverPlaces.first,
);

const serverPetrolPricePerLitre = 107.41;
const serverKgCo2PerCarKm = 0.14;

/// Idempotently populates PostgreSQL with the Northfield Tech Campus demo world
/// so multi-device demos work immediately out of the box.
class DemoSeedService {
  static Future<void> ensureSeeded(Session session) async {
    final existing = await Community.db.findFirstRow(
      session,
      where: (t) => t.slug.equals('northfield'),
    );
    if (existing != null) {
      // Auto-migrate stale Bengaluru offers (lat < 15) to Hyderabad coordinates.
      final ashaOffer = await DriverOfferRecord.db.findFirstRow(
        session,
        where: (t) => t.offerKey.equals('o_asha'),
      );
      if (ashaOffer != null && ashaOffer.originLat < 15.0) {
        await DriverOfferRecord.db.deleteWhere(
          session,
          where: (t) => Constant.bool(true),
        );
        await CommutePreference.db.deleteWhere(
          session,
          where: (t) => Constant.bool(true),
        );
        await CommunityAnnouncement.db.deleteWhere(
          session,
          where: (t) => Constant.bool(true),
        );
        await _seedHyderabadOffersAndPrefs(session);
      }
      return;
    }

    await Community.db.insertRow(
      session,
      Community(
        slug: 'northfield',
        name: 'Northfield Tech Campus',
        allowedDomainsCsv: 'northfield.edu.in,northfieldlabs.com',
        monthlyRideGoal: 2000,
      ),
    );

    await CommunityAnnouncement.db.insert(session, [
      CommunityAnnouncement(
        communitySlug: 'northfield',
        title: 'Exam week: early rides',
        body:
            'Extra 07:30 departures from Jubilee Hills, Madhapur, and Kondapur, 22–24 Dec.',
      ),
      CommunityAnnouncement(
        communitySlug: 'northfield',
        title: 'Gate 2 pickup zone',
        body: 'Drop-offs move to Gate 2 while the main road is resurfaced.',
      ),
    ]);

    final demoDay = DateTime.utc(2026, 12, 22);
    DateTime at(int h, int m) =>
        DateTime.utc(demoDay.year, demoDay.month, demoDay.day, h, m);

    final profiles = <CommuterProfile>[
      CommuterProfile(
        userKey: 'u_rohit',
        name: 'Rohit Naidu',
        initials: 'RN',
        headline: '3rd year, Computer Science',
        gender: 'male',
        communitySlug: 'northfield',
        communityEmail: 'rohit@northfield.edu.in',
        communityVerified: true,
        ratingSum: 48,
        ratingCount: 10,
        ridesShared: 37,
        points: 1240,
        streakDays: 6,
        sharedKm: 342,
        savedRupees: 2870,
        ridesThisWeek: 3,
        referralCode: 'WAYV-RN48',
      ),
      CommuterProfile(
        userKey: 'u_asha',
        name: 'Asha Menon',
        initials: 'AM',
        headline: 'Product Designer, Studio 4',
        gender: 'female',
        communitySlug: 'northfield',
        communityEmail: 'asha@northfieldlabs.com',
        communityVerified: true,
        vehicle: 'Maruti Swift Dzire',
        plate: 'TS 07 MX 4821',
        upiId: 'asha.demo@upi',
        kmPerLitre: 19,
        ratingSum: 49,
        ratingCount: 10,
        ridesShared: 112,
        points: 3460,
        streakDays: 18,
        sharedKm: 1260,
        savedRupees: 6420,
        ridesThisWeek: 4,
        referralCode: 'WAYV-AM19',
        isAmbassador: true,
      ),
      CommuterProfile(
        userKey: 'u_priya',
        name: 'Priya Raman',
        initials: 'PR',
        headline: '2nd year, Electronics',
        gender: 'female',
        communitySlug: 'northfield',
        communityEmail: 'priya@northfield.edu.in',
        communityVerified: true,
        ratingSum: 47,
        ratingCount: 10,
        ridesShared: 21,
        points: 980,
        streakDays: 6,
        sharedKm: 280,
        savedRupees: 2140,
        ridesThisWeek: 3,
        referralCode: 'WAYV-PR21',
      ),
      CommuterProfile(
        userKey: 'u_kabir',
        name: 'Kabir Shah',
        initials: 'KS',
        headline: 'Data Engineer, Northfield Labs',
        gender: 'male',
        communitySlug: 'northfield',
        communityEmail: 'kabir@northfieldlabs.com',
        communityVerified: true,
        vehicle: 'Hyundai i20',
        plate: 'TS 08 NB 1190',
        upiId: 'kabir.demo@upi',
        kmPerLitre: 17,
        ratingSum: 46,
        ratingCount: 10,
        ridesShared: 64,
        points: 2210,
        streakDays: 11,
        sharedKm: 720,
        savedRupees: 4320,
        ridesThisWeek: 3,
        referralCode: 'WAYV-KS64',
        isAmbassador: true,
      ),
    ];

    final offers = <DriverOfferRecord>[
      DriverOfferRecord(
        offerKey: 'o_asha',
        driverUserKey: 'u_asha',
        driverName: 'Asha Menon',
        originLat: serverPlaceById('banjara').point.lat,
        originLng: serverPlaceById('banjara').point.lng,
        destLat: serverCampus.point.lat,
        destLng: serverCampus.point.lng,
        departureAt: at(8, 0),
        seats: 3,
        vehicle: 'car',
        maxDetourMin: 9,
        gender: 'female',
        recurringDaysCsv: '1,2,3,4,5',
        kmPerLitre: 19,
        communitySlug: 'northfield',
      ),
      DriverOfferRecord(
        offerKey: 'o_kabir',
        driverUserKey: 'u_kabir',
        driverName: 'Kabir Shah',
        originLat: serverPlaceById('begumpet').point.lat,
        originLng: serverPlaceById('begumpet').point.lng,
        destLat: serverCampus.point.lat,
        destLng: serverCampus.point.lng,
        departureAt: at(8, 5),
        seats: 3,
        vehicle: 'car',
        maxDetourMin: 10,
        gender: 'male',
        recurringDaysCsv: '1,2,3,4,5',
        kmPerLitre: 17,
        communitySlug: 'northfield',
      ),
    ];

    final prefs = <CommutePreference>[
      CommutePreference(
        userKey: 'u_rohit',
        pickupPlaceId: 'jubilee',
        dropPlaceId: 'campus',
        earliestMin: 8 * 60,
        latestMin: 8 * 60 + 25,
      ),
      CommutePreference(
        userKey: 'u_asha',
        pickupPlaceId: 'banjara',
        dropPlaceId: 'campus',
        earliestMin: 8 * 60,
        latestMin: 8 * 60 + 25,
      ),
      CommutePreference(
        userKey: 'u_priya',
        pickupPlaceId: 'madhapur',
        dropPlaceId: 'campus',
        earliestMin: 8 * 60 + 5,
        latestMin: 8 * 60 + 30,
      ),
      CommutePreference(
        userKey: 'u_kabir',
        pickupPlaceId: 'begumpet',
        dropPlaceId: 'campus',
        earliestMin: 8 * 60,
        latestMin: 8 * 60 + 25,
      ),
    ];

    final rnd = math.Random(42);
    const first = [
      'Ananya',
      'Arjun',
      'Diya',
      'Ishaan',
      'Kavya',
      'Meera',
      'Nikhil',
      'Rahul',
      'Sneha',
      'Tanvi',
      'Varun',
      'Zoya',
      'Aditya',
      'Bhavna',
      'Chirag',
      'Deepa',
      'Farhan',
      'Gauri',
      'Harsh',
      'Isha',
      'Jay',
      'Kiran',
      'Lakshmi',
      'Manav',
      'Neha',
      'Om',
      'Pooja',
      'Rhea',
      'Sahil',
      'Tara',
    ];
    const last = [
      'Iyer',
      'Reddy',
      'Kapoor',
      'Nair',
      'Rao',
      'Gupta',
      'Das',
      'Pillai',
      'Joshi',
      'Bose',
      'Khan',
      'Shetty',
      'Verma',
      'Hegde',
      'Kulkarni',
    ];
    const cars = [
      'Honda City',
      'Tata Nexon',
      'Hyundai Creta',
      'Maruti Baleno',
      'Kia Seltos',
      'Tata Tiago EV',
      'Maruti Wagon R',
    ];
    const bikes = ['Honda Activa', 'TVS Jupiter', 'Ather 450X', 'Bajaj Pulsar'];
    final origins = serverPlaces.where((p) => p.id != 'campus').toList();

    GeoPoint jitter(GeoPoint p, double meters) {
      final dLat = (rnd.nextDouble() * 2 - 1) * meters / 111000;
      final dLng =
          (rnd.nextDouble() * 2 - 1) *
          meters /
          (111000 * math.cos(p.lat * math.pi / 180));
      return GeoPoint(p.lat + dLat, p.lng + dLng);
    }

    for (var i = 0; i < 62; i++) {
      final id = 'g$i';
      final name = '${first[i % first.length]} ${last[(i * 7) % last.length]}';
      final gender = i % 2 == 0 ? 'female' : 'male';
      final isDriver = i % 4 == 0;
      final bike = i % 9 == 0;
      final origin = origins[rnd.nextInt(origins.length)];
      final start = jitter(origin.point, 700);
      final dest = jitter(serverCampus.point, 250);
      final minute = 45 + rnd.nextInt(50);
      final dep = at(7, 0).add(Duration(minutes: minute));
      final sameCampus = i % 5 != 0; // 80% verified Northfield campus members

      profiles.add(
        CommuterProfile(
          userKey: id,
          name: name,
          initials: name.split(' ').map((w) => w[0]).join(),
          headline: i % 3 == 0
              ? 'Northfield Labs'
              : '${1 + i % 4}${const ['st', 'nd', 'rd', 'th'][i % 4]} year',
          gender: gender,
          communitySlug: sameCampus ? 'northfield' : 'orr_corridor',
          communityVerified: sameCampus,
          vehicle: isDriver
              ? (bike ? bikes[i % bikes.length] : cars[i % cars.length])
              : null,
          upiId: isDriver
              ? '${name.split(' ').first.toLowerCase()}.demo@upi'
              : null,
          kmPerLitre: bike ? 45 : 14 + rnd.nextInt(6).toDouble(),
          ratingSum: 42 + rnd.nextInt(8),
          ratingCount: 10,
          ridesShared: rnd.nextInt(90),
          points: 300 + rnd.nextInt(1700),
          streakDays: 1 + rnd.nextInt(10),
          sharedKm: 80 + rnd.nextInt(600).toDouble(),
          savedRupees: 600 + rnd.nextInt(3200),
          ridesThisWeek: rnd.nextInt(5),
          referralCode: 'WAYV-${id.toUpperCase()}',
        ),
      );

      prefs.add(
        CommutePreference(
          userKey: id,
          pickupPlaceId: origin.id,
          dropPlaceId: 'campus',
          earliestMin: (dep.hour * 60 + dep.minute - 10).clamp(0, 1439),
          latestMin: (dep.hour * 60 + dep.minute + 15).clamp(0, 1439),
          recurringDaysCsv: rnd.nextBool() ? '1,2,3,4,5' : '2,4',
          vehicle: bike ? 'bike' : 'car',
        ),
      );

      if (isDriver) {
        offers.add(
          DriverOfferRecord(
            offerKey: 'o_$id',
            driverUserKey: id,
            driverName: name,
            originLat: start.lat,
            originLng: start.lng,
            destLat: dest.lat,
            destLng: dest.lng,
            departureAt: dep,
            seats: bike ? 1 : 2 + rnd.nextInt(2),
            vehicle: bike ? 'bike' : 'car',
            maxDetourMin: 6 + rnd.nextInt(6),
            gender: gender,
            recurringDaysCsv: rnd.nextBool() ? '1,2,3,4,5' : '1,3,5',
            kmPerLitre: bike ? 45 : 14 + rnd.nextInt(6).toDouble(),
            communitySlug: sameCampus ? 'northfield' : 'orr_corridor',
          ),
        );
      }
    }

    await CommuterProfile.db.insert(session, profiles);
    await CommutePreference.db.insert(session, prefs);
    await DriverOfferRecord.db.insert(session, offers);

    // Seed baseline reliability history for the named personas.
    final relEvents = <ReliabilityEventRecord>[];
    for (final userKey in ['u_rohit', 'u_asha', 'u_priya', 'u_kabir']) {
      for (var i = 0; i < 14; i++) {
        relEvents.add(
          ReliabilityEventRecord(
            userKey: userKey,
            eventType: 'onTime',
            occurredAt: DateTime.utc(2026, 11, 3 + i),
          ),
        );
      }
      relEvents.addAll([
        ReliabilityEventRecord(
          userKey: userKey,
          eventType: 'late',
          occurredAt: DateTime.utc(2026, 11, 19),
        ),
        ReliabilityEventRecord(
          userKey: userKey,
          eventType: 'emergency',
          occurredAt: DateTime.utc(2026, 11, 24),
        ),
        ReliabilityEventRecord(
          userKey: userKey,
          eventType: 'cancelledEarly',
          occurredAt: DateTime.utc(2026, 12, 2),
        ),
      ]);
      for (var i = 0; i < 6; i++) {
        relEvents.add(
          ReliabilityEventRecord(
            userKey: userKey,
            eventType: 'onTime',
            occurredAt: DateTime.utc(2026, 12, 9 + i),
          ),
        );
      }
    }
    await ReliabilityEventRecord.db.insert(session, relEvents);

    // Seed demo payments for Rohit.
    await PaymentRecord.db.insert(session, [
      PaymentRecord(
        payerUserKey: 'u_rohit',
        payeeUserKey: 'u_asha',
        payeeName: 'Asha Menon',
        payeeUpiId: 'asha.demo@upi',
        rideLabel: 'Jubilee Hills → HITEC City',
        amount: 54,
        status: 'paid',
        createdAt: DateTime.utc(2026, 12, 18, 9),
      ),
      PaymentRecord(
        payerUserKey: 'u_rohit',
        payeeUserKey: 'u_kabir',
        payeeName: 'Kabir Shah',
        payeeUpiId: 'kabir.demo@upi',
        rideLabel: 'Jubilee Hills → HITEC City',
        amount: 59,
        status: 'paid',
        createdAt: DateTime.utc(2026, 12, 17, 9),
      ),
      PaymentRecord(
        payerUserKey: 'u_rohit',
        payeeUserKey: 'u_asha',
        payeeName: 'Asha Menon',
        payeeUpiId: 'asha.demo@upi',
        rideLabel: 'HITEC City → Jubilee Hills',
        amount: 56,
        status: 'refunded',
        adjustmentNote: 'Driver cancelled; fare adjusted',
        createdAt: DateTime.utc(2026, 12, 16, 19),
      ),
    ]);

    // Seed demo referrals for Rohit.
    await ReferralRecord.db.insert(session, [
      ReferralRecord(
        referrerUserKey: 'u_rohit',
        refereeUserKey: 'u_priya',
        code: 'WAYV-RN48',
        completedFirstRide: true,
        pointsAwarded: 150,
      ),
      ReferralRecord(
        referrerUserKey: 'u_rohit',
        refereeUserKey: 'g1',
        code: 'WAYV-RN48',
        completedFirstRide: true,
        pointsAwarded: 150,
      ),
      ReferralRecord(
        referrerUserKey: 'u_rohit',
        refereeUserKey: 'g2',
        code: 'WAYV-RN48',
        completedFirstRide: false,
        pointsAwarded: 0,
      ),
    ]);
  }

  /// Re-seeds Hyderabad offers, preferences, and announcements when upgrading
  /// an existing dev database from the earlier Bengaluru seed.
  static Future<void> _seedHyderabadOffersAndPrefs(Session session) async {
    await CommunityAnnouncement.db.insert(session, [
      CommunityAnnouncement(
        communitySlug: 'northfield',
        title: 'Exam week: early rides',
        body:
            'Extra 07:30 departures from Jubilee Hills, Madhapur, and Kondapur, 22–24 Dec.',
      ),
      CommunityAnnouncement(
        communitySlug: 'northfield',
        title: 'Gate 2 pickup zone',
        body:
            'Drop-offs move to Gate 2 while HITEC City main road is resurfaced.',
      ),
    ]);

    final demoDay = DateTime.utc(2026, 12, 22);
    DateTime at(int h, int m) =>
        DateTime.utc(demoDay.year, demoDay.month, demoDay.day, h, m);

    await DriverOfferRecord.db.insert(session, [
      DriverOfferRecord(
        offerKey: 'o_asha',
        driverUserKey: 'u_asha',
        driverName: 'Asha Menon',
        originLat: serverPlaceById('banjara').point.lat,
        originLng: serverPlaceById('banjara').point.lng,
        destLat: serverCampus.point.lat,
        destLng: serverCampus.point.lng,
        departureAt: at(8, 0),
        seats: 3,
        vehicle: 'car',
        maxDetourMin: 9,
        gender: 'female',
        recurringDaysCsv: '1,2,3,4,5',
        kmPerLitre: 19,
        communitySlug: 'northfield',
      ),
      DriverOfferRecord(
        offerKey: 'o_kabir',
        driverUserKey: 'u_kabir',
        driverName: 'Kabir Shah',
        originLat: serverPlaceById('begumpet').point.lat,
        originLng: serverPlaceById('begumpet').point.lng,
        destLat: serverCampus.point.lat,
        destLng: serverCampus.point.lng,
        departureAt: at(8, 5),
        seats: 3,
        vehicle: 'car',
        maxDetourMin: 10,
        gender: 'male',
        recurringDaysCsv: '1,2,3,4,5',
        kmPerLitre: 17,
        communitySlug: 'northfield',
      ),
    ]);

    await CommutePreference.db.insert(session, [
      CommutePreference(
        userKey: 'u_rohit',
        pickupPlaceId: 'jubilee',
        dropPlaceId: 'campus',
        earliestMin: 8 * 60,
        latestMin: 8 * 60 + 25,
      ),
      CommutePreference(
        userKey: 'u_asha',
        pickupPlaceId: 'banjara',
        dropPlaceId: 'campus',
        earliestMin: 8 * 60,
        latestMin: 8 * 60 + 25,
      ),
      CommutePreference(
        userKey: 'u_priya',
        pickupPlaceId: 'madhapur',
        dropPlaceId: 'campus',
        earliestMin: 8 * 60 + 5,
        latestMin: 8 * 60 + 30,
      ),
      CommutePreference(
        userKey: 'u_kabir',
        pickupPlaceId: 'begumpet',
        dropPlaceId: 'campus',
        earliestMin: 8 * 60,
        latestMin: 8 * 60 + 25,
      ),
    ]);
  }
}
