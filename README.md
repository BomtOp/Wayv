# Wayv: carpooling that doesn't break when plans do

[![CI](https://github.com/BomtOp/Wayv/actions/workflows/ci.yml/badge.svg)](https://github.com/BomtOp/Wayv/actions/workflows/ci.yml)

Wayv matches commuters on the same route into shared rides, splits the cost
fairly, and when a driver cancels, it moves the riders to a backup driver in
milliseconds. You can run your ride by voice in English, Hindi or Telugu.

**Team Silent Void · YGMT002 · Mobility Tech · Yugmora Hackathon**

| Try it | Link |
| --- | --- |
| Live app (web) | https://wayvitis.serverpod.space |
| Live judge view of a ride | `https://wayvitis.serverpod.space/?judge=<ride number>` (no sign-in) |
| API | https://wayvitis.api.serverpod.space |
| On-stage demo steps | [DEMO_RUNBOOK.md](DEMO_RUNBOOK.md) |

In the app, **Profile → Show judges** displays a QR code for the live ride.
Scanning it opens the judge view on any phone. It shows the driver, riders,
pickup times and fares updating live, plus one big **Driver cancels** button
that runs the real backup flow.

<p>
  <img src="wayv/wayv_flutter/test/goldens/screens/11_ride.png" width="240" alt="Live ride screen with the Talk to Wayv voice card">
  <img src="wayv/wayv_flutter/test/goldens/screens/12_backup.png" width="240" alt="Backup driver found after a cancellation">
  <img src="wayv/wayv_flutter/test/goldens/screens/09_results.png" width="240" alt="Ranked ride matches">
</p>

## For the judges: where to look

| Criterion | What to check |
| --- | --- |
| **Prototype development** | A working Android app and web app, deployed on Serverpod Cloud. Open https://wayvitis.serverpod.space, or scan the QR under Profile → Show judges. |
| **Technical implementation** | Flutter app, Serverpod 4.2 server, PostgreSQL. The pure-Dart matching engine (`wayv_matching`) scores route overlap, detour, time windows and walking distance. Live updates use Serverpod streams. Voice uses Gnani speech-to-text on the server. Strict lints with zero analyzer issues, and CI on every push. |
| **Functionality** | Ride matching with reasons for each match. A backup driver or standby rider when someone cancels. Voice commands in English, Hindi and Telugu, with a typed fallback. A fair fare split with UPI. Reliability scores, communities, rewards and leaderboards. |
| **Practical applicability** | Built for Indian commutes: UPI payments, verified college and company communities, women-only rides, bikes as well as cars, and voice in local languages. The simulation below shows how many riders backup matching rescues when drivers cancel. |
| **Presentation and demonstration** | On the live judge view (`?judge=<ride>`), press **Driver cancels** and watch every phone move the riders to a new car within milliseconds. You can also say "I'm running late" in Hindi to the app. |

## Features

- **Smart ride matching.** Wayv checks route overlap, the driver's extra
  detour, pickup time windows, walking distance, vehicle type (car or bike),
  women-only preference and verified community. It scores every possible pairing
  and explains *why* each match was picked.
- **Backup on cancel.** If a co-rider drops out, the free seat is filled from
  standby riders. If the driver drops out, each rider is re-matched to the best
  other driver, pending payments are refunded, and the late cancellation counts
  against the driver's reliability score. Every phone and judge screen updates
  live through a Serverpod stream.
- **Voice commands with Gnani.** Hold the mic and say "I'm running late",
  "Where is my ride?", "Cancel my ride" or "I can't drive today" in English,
  Hindi (हिन्दी) or Telugu (తెలుగు). Gnani Vachana speech-to-text
  (`prisma-v3.0`, automatic language detection) transcribes it on the server.
  The command then runs through the same ride logic as the buttons. A typed
  fallback covers noisy venues.
- **Judge QR.** A public view scoped to the demo ride only, with a button to
  make the driver cancel.
- **Fair split and UPI.** Fuel, tolls and parking are split by how far each
  person rides, plus a detour charge. Payment opens your UPI app; payments can
  be tracked, disputed and refunded.
- **Reliability.** Riders confirm 30 minutes before pickup. The app tracks
  no-shows, ratings and a reliability score it can explain.
- **Communities and rewards.** Verified college and company communities are
  matched first. Referrals, streaks, points, badges, leaderboards and campus
  challenges reward regular carpooling.

## Simulation: how often backup matching saves the ride

This is a simulation, not field data. It uses straight-line routes and
synthetic commuters. Each run covers 1,000 mornings on one 20 km corridor
into a campus: 40 riders, cars with 3 seats, a 10% chance that each driver
cancels and an 8% chance that each rider drops out. Cars are formed, and
cancellations handled, by the real `wayv_matching` engine.

| Drivers that morning | Riders matched (of 40) | Riders hit by a driver cancel | Re-homed automatically by Wayv |
| --- | --- | --- | --- |
| 12 | 28.8 | 2,803 | **57.1%** |
| 15 | 31.3 | 2,834 | **71.4%** |
| 18 | 32.7 | 3,027 | **82.8%** |

The more drivers on the corridor, the more spare seats there are, so more
riders are rescued when a driver cancels. Without backup matching, every
one of these riders would have been stranded. To reproduce a row (the
arguments are mornings, driver cancel chance, rider cancel chance, random
seed and number of drivers):

```sh
cd packages/wayv_matching
dart run bin/backup_sim.dart 1000 0.10 0.08 7 15
```

## Architecture

```
Flutter app (Android, web)  ──►  Serverpod 4.2 server on Serverpod Cloud  ──►  PostgreSQL
        │                              │
        └── wayv_theme (comic UI)      ├── wayv_matching (pure-Dart engine)
                                       └── Gnani Vachana STT (voice)
```

| Path | What it is |
| --- | --- |
| `wayv/wayv_server` | Serverpod server: endpoints for rides, matching, wallet, community, rewards, voice and judge view |
| `wayv/wayv_server/packages/wayv_matching` | Matching, backup matching, fare split and reliability engine. Pure Dart, unit-tested |
| `wayv/wayv_client` | Client code generated from the server |
| `wayv/wayv_flutter` | The Flutter app: five tabs (Home, Explore, Rides, Wallet, Profile) plus the judge web view |
| `packages/wayv_theme` | Comic-style Flutter design system: tokens, typography, components |
| `packages/wayv_matching` | Standalone copy of the engine with its scenario tests and the backup simulation |

## Run it locally

You need Flutter 3.50 (stable), the Serverpod 4.2 CLI and Docker (for PostgreSQL).

```sh
cd wayv/wayv_server
docker compose up -d            # PostgreSQL
serverpod generate
dart bin/main.dart --apply-migrations
```

Voice commands need a Gnani API key. Put it in
`wayv/wayv_server/config/passwords.yaml` (that file is git-ignored and never
committed):

```yaml
shared:
  gnaniApiKey: '<your Gnani key>'
```

Then run the app:

```sh
cd wayv/wayv_flutter
flutter run --dart-define=SERVER_URL=http://localhost:8080/
```

To serve the web build and the judge view from the server, run
`serverpod run flutter_build` in `wayv/wayv_server`, then open
`http://localhost:8082/?judge=<ride number>`.

## Tests and code quality

Every package uses strict lints (the recommended set plus extras such as
`unawaited_futures`, `prefer_final_locals` and `directives_ordering`) and
analyzes with zero issues, infos included. The code is `dart format`-clean.
GitHub Actions checks formatting, runs the analyzer and runs the tests on
every push.

```sh
cd wayv/wayv_server/packages/wayv_matching && dart test   # matching engine scenarios
cd wayv/wayv_server && dart test                          # endpoints, voice intents, judge view
cd wayv/wayv_flutter && flutter test                      # widgets, 360x800 layout check, screen goldens
cd packages/wayv_theme && flutter test                    # design system
```

Golden image tests are tagged `golden` and compared on macOS. CI runs on
Linux, where fonts render differently, so it uses `--exclude-tags golden`.
The server's integration tests need a local database, so CI runs the
server's unit tests only.

The voice intent tests cover English, Hindi and Telugu phrases. An optional
test sends a real recording to Gnani:
`GNANI_SAMPLE=clip.wav dart test test/integration/voice_gnani_live_test.dart`.
