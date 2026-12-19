import 'dart:math' as math;

import 'package:wayv_matching/wayv_matching.dart';

/// Product name shown in the UI. Change here to rebrand.
const kAppName = 'Wayv';
const kTagline = 'Move Smarter. Move Together.';

/// Real Hyderabad IT & campus commute corridors (HITEC City / Raidurg,
/// Jubilee Hills, Banjara Hills, Madhapur, Gachibowli, Kondapur, KPHB,
/// Miyapur, Begumpet, Financial District).
class Place {
  final String id;
  final String name;
  final String area;
  final GeoPoint point;
  const Place(this.id, this.name, this.area, this.point);
}

const campus = Place(
  'campus',
  'Northfield Tech Campus',
  'HITEC City',
  GeoPoint(17.4344, 78.3792),
);

const places = <Place>[
  Place(
    'jubilee',
    'Jubilee Hills Checkpost',
    'Jubilee Hills',
    GeoPoint(17.4286, 78.4128),
  ),
  Place(
    'banjara',
    'Banjara Hills Rd No. 12',
    'Banjara Hills',
    GeoPoint(17.4126, 78.4398),
  ),
  Place(
    'madhapur',
    'Madhapur Cyber Towers',
    'Madhapur',
    GeoPoint(17.4483, 78.3915),
  ),
  Place(
    'begumpet',
    'Panjagutta / Begumpet',
    'Begumpet',
    GeoPoint(17.4375, 78.4482),
  ),
  Place(
    'kondapur',
    'Kondapur Junction',
    'Kondapur',
    GeoPoint(17.4600, 78.3646),
  ),
  Place(
    'gachibowli',
    'Gachibowli Circle',
    'Gachibowli',
    GeoPoint(17.4401, 78.3489),
  ),
  Place(
    'kphb',
    'Kukatpally KPHB Phase 1',
    'Kukatpally',
    GeoPoint(17.4948, 78.3996),
  ),
  Place('miyapur', 'Miyapur X Roads', 'Miyapur', GeoPoint(17.4968, 78.3614)),
  Place(
    'findist',
    'Financial District Waverock',
    'Financial District',
    GeoPoint(17.4193, 78.3404),
  ),
  campus,
];

Place placeById(String id) =>
    places.firstWhere((p) => p.id == id, orElse: () => places.first);

/// Real Hyderabad major arterial corridors (WGS84 polylines).
const roads = <List<GeoPoint>>[
  // Panjagutta -> Jubilee Hills Checkpost -> Madhapur -> HITEC City -> Gachibowli
  [
    GeoPoint(17.4375, 78.4482),
    GeoPoint(17.4325, 78.4320),
    GeoPoint(17.4286, 78.4128),
    GeoPoint(17.4368, 78.4015),
    GeoPoint(17.4483, 78.3915),
    GeoPoint(17.4430, 78.3780),
    GeoPoint(17.4344, 78.3792),
    GeoPoint(17.4401, 78.3489),
  ],
  // Banjara Hills Rd No. 12 -> Jubilee Hills -> Durgam Cheruvu Cable Bridge -> HITEC City
  [
    GeoPoint(17.4126, 78.4398),
    GeoPoint(17.4195, 78.4255),
    GeoPoint(17.4286, 78.4128),
    GeoPoint(17.4310, 78.3965),
    GeoPoint(17.4315, 78.3875),
    GeoPoint(17.4344, 78.3792),
  ],
  // Outer Ring Road / Gachibowli -> Financial District -> Nanakramguda
  [
    GeoPoint(17.4485, 78.3460),
    GeoPoint(17.4401, 78.3489),
    GeoPoint(17.4280, 78.3440),
    GeoPoint(17.4193, 78.3404),
    GeoPoint(17.4090, 78.3455),
  ],
  // Miyapur -> Kondapur -> Gachibowli (Old Mumbai Hwy / Miyapur Rd)
  [
    GeoPoint(17.4968, 78.3614),
    GeoPoint(17.4790, 78.3635),
    GeoPoint(17.4600, 78.3646),
    GeoPoint(17.4490, 78.3560),
    GeoPoint(17.4401, 78.3489),
  ],
  // KPHB / Kukatpally -> JNTU -> HITEC City / Madhapur
  [
    GeoPoint(17.4948, 78.3996),
    GeoPoint(17.4820, 78.3920),
    GeoPoint(17.4670, 78.3870),
    GeoPoint(17.4483, 78.3915),
  ],
  // Kondapur -> HITEC City / Cyber Towers connector
  [
    GeoPoint(17.4600, 78.3646),
    GeoPoint(17.4540, 78.3790),
    GeoPoint(17.4483, 78.3915),
  ],
  // Raidurg / HITEC City -> Financial District ISB Road
  [
    GeoPoint(17.4344, 78.3792),
    GeoPoint(17.4240, 78.3640),
    GeoPoint(17.4193, 78.3404),
  ],
];

/// Notable Hyderabad water bodies for map orientation (Durgam Cheruvu & Malkam Cheruvu).
const lakes = <List<GeoPoint>>[
  // Durgam Cheruvu (Secret Lake) between Jubilee Hills and HITEC City
  [
    GeoPoint(17.4345, 78.3860),
    GeoPoint(17.4362, 78.3910),
    GeoPoint(17.4328, 78.3948),
    GeoPoint(17.4278, 78.3925),
    GeoPoint(17.4272, 78.3872),
    GeoPoint(17.4305, 78.3852),
  ],
  // Malkam Cheruvu near Raidurg
  [
    GeoPoint(17.4185, 78.3835),
    GeoPoint(17.4202, 78.3880),
    GeoPoint(17.4170, 78.3895),
    GeoPoint(17.4158, 78.3850),
  ],
];

/// A person in the demo.
class Person {
  final String id;
  final String name;
  final String initials;
  final String headline;
  final Gender gender;
  final int ratingTenths; // 47 = 4.7 stars
  final int ridesShared;
  final String? vehicle;
  final String? plate;
  final String? upiId;
  final bool verified;
  const Person({
    required this.id,
    required this.name,
    required this.initials,
    required this.headline,
    required this.gender,
    this.ratingTenths = 47,
    this.ridesShared = 0,
    this.vehicle,
    this.plate,
    this.upiId,
    this.verified = true,
  });

  String get firstName => name.split(' ').first;
}

/// The three demo personas, one per phone on demo day.
const personaRohit = Person(
  id: 'u_rohit',
  name: 'Rohit Naidu',
  initials: 'RN',
  headline: '3rd year, Computer Science',
  gender: Gender.male,
  ratingTenths: 48,
  ridesShared: 37,
);
const personaAsha = Person(
  id: 'u_asha',
  name: 'Asha Menon',
  initials: 'AM',
  headline: 'Product Designer, Studio 4',
  gender: Gender.female,
  ratingTenths: 49,
  ridesShared: 112,
  vehicle: 'Maruti Swift Dzire',
  plate: 'TS 07 MX 4821',
  upiId: 'asha.demo@upi',
);
const personaPriya = Person(
  id: 'u_priya',
  name: 'Priya Raman',
  initials: 'PR',
  headline: '2nd year, Electronics',
  gender: Gender.female,
  ratingTenths: 47,
  ridesShared: 21,
);
const personaKabir = Person(
  id: 'u_kabir',
  name: 'Kabir Shah',
  initials: 'KS',
  headline: 'Data Engineer, Northfield Labs',
  gender: Gender.male,
  ratingTenths: 46,
  ridesShared: 64,
  vehicle: 'Hyundai i20',
  plate: 'TS 08 NB 1190',
  upiId: 'kabir.demo@upi',
);

const personas = [personaRohit, personaAsha, personaPriya];

/// A demo day, Monday 22 December 2026.
DateTime demoTime(int h, int m) => DateTime(2026, 12, 22, h, m);

const weekdays = {1, 2, 3, 4, 5};

class SeedWorld {
  final Map<String, Person> people;
  final List<DriverOffer> offers;
  final List<RiderRequest> riders;
  const SeedWorld(this.people, this.offers, this.riders);
}

/// Builds a deterministic Hyderabad commuter world: the named personas plus
/// 62 commuters distributed across West Hyderabad IT & campus corridors.
SeedWorld buildSeedWorld() {
  final rnd = math.Random(42);
  final people = <String, Person>{
    for (final p in [personaRohit, personaAsha, personaPriya, personaKabir])
      p.id: p,
  };
  final offers = <DriverOffer>[];
  final riders = <RiderRequest>[];

  // Named drivers. Asha (Banjara Hills -> HITEC City) passes right by Rohit
  // (Jubilee Hills) and Priya (Madhapur); Kabir (Begumpet) is the backup.
  offers.add(
    DriverOffer(
      id: 'o_asha',
      userId: personaAsha.id,
      name: personaAsha.name,
      origin: placeById('banjara').point,
      destination: campus.point,
      departure: demoTime(8, 0),
      seats: 3,
      reliability: 0.96,
      gender: Gender.female,
      maxDetour: const Duration(minutes: 9),
      recurringDays: weekdays,
      kmPerLitre: 19,
      communityId: 'northfield',
    ),
  );
  offers.add(
    DriverOffer(
      id: 'o_kabir',
      userId: personaKabir.id,
      name: personaKabir.name,
      origin: placeById('begumpet').point,
      destination: campus.point,
      departure: demoTime(8, 5),
      seats: 3,
      reliability: 0.91,
      gender: Gender.male,
      maxDetour: const Duration(minutes: 10),
      recurringDays: weekdays,
      kmPerLitre: 17,
      communityId: 'northfield',
    ),
  );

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
  final origins = places.where((p) => p.id != 'campus').toList();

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
    final gender = i % 2 == 0 ? Gender.female : Gender.male;
    final isDriver = i % 4 == 0;
    final bike = i % 9 == 0;
    final origin = origins[rnd.nextInt(origins.length)];
    final start = jitter(origin.point, 700);
    final minute = 45 + rnd.nextInt(50); // 07:45 .. 08:35
    final dep = demoTime(7, 0).add(Duration(minutes: minute));
    people[id] = Person(
      id: id,
      name: name,
      initials: name.split(' ').map((w) => w[0]).join(),
      headline: i % 3 == 0
          ? 'Northfield Labs'
          : '${1 + i % 4}${const ['st', 'nd', 'rd', 'th'][i % 4]} year',
      gender: gender,
      ratingTenths: 42 + rnd.nextInt(8),
      ridesShared: rnd.nextInt(90),
      vehicle: isDriver
          ? (bike ? bikes[i % bikes.length] : cars[i % cars.length])
          : null,
      plate: isDriver ? 'TS 0${7 + (i % 3)} HY ${1000 + i * 37}' : null,
      upiId: isDriver
          ? '${name.split(' ').first.toLowerCase()}.demo@upi'
          : null,
    );
    if (isDriver) {
      offers.add(
        DriverOffer(
          id: 'o_$id',
          userId: id,
          name: name,
          origin: start,
          destination: jitter(campus.point, 250),
          departure: dep,
          seats: bike ? 1 : 2 + rnd.nextInt(2),
          vehicle: bike ? VehicleType.bike : VehicleType.car,
          reliability: 0.72 + rnd.nextDouble() * 0.26,
          gender: gender,
          maxDetour: Duration(minutes: 6 + rnd.nextInt(6)),
          recurringDays: rnd.nextBool() ? weekdays : const {1, 3, 5},
          kmPerLitre: bike ? 45 : 14 + rnd.nextInt(6).toDouble(),
          communityId: i % 5 != 0 ? 'northfield' : 'hitec_corridor',
        ),
      );
    } else {
      riders.add(
        RiderRequest(
          id: 'r_$id',
          userId: id,
          name: name,
          pickup: start,
          drop: jitter(campus.point, 250),
          pickupWindow: TimeWindow(
            dep.subtract(const Duration(minutes: 10)),
            dep.add(const Duration(minutes: 15)),
          ),
          reliability: 0.7 + rnd.nextDouble() * 0.28,
          gender: gender,
          recurringDays: rnd.nextBool() ? weekdays : const {2, 4},
          vehicle: bike ? VehicleType.bike : VehicleType.car,
          communityId: i % 5 != 0 ? 'northfield' : 'hitec_corridor',
        ),
      );
    }
  }
  return SeedWorld(people, offers, riders);
}

/// Fuel price used for fares (Hyderabad petrol, approximate, labelled in UI).
const petrolPricePerLitre = 107.41;

/// Approximate CO2 for a small petrol car, about 0.14 kg per km (2.3 kg per
/// litre of petrol at roughly 16 km/l). An estimate, labelled as one in the UI.
const kgCo2PerCarKm = 0.14;
const co2Method =
    'Estimate: 0.14 kg CO₂ per car-km avoided (2.3 kg per litre of petrol at ~16 km/l)';
const fuelPriceLabel = 'Petrol ₹107.41/l (Hyderabad, approx.)';
