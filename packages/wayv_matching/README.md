# wayv_matching

Pure-Dart ride matching. No Flutter, database or network dependency.

## How a match is decided

1. **Hard constraints first** (pass/fail, never scored): seats left, vehicle
   type, women-only both ways, common recurring days, direction (pickup must
   come before drop along the driver's route), detour cap, pickup ETA inside
   the rider's window.
2. **Meeting point**: if the rider is within `maxWalkMeters` of the driver's
   route they walk to it; otherwise the driver goes to their door.
3. **Insertion**: the rider's pickup and drop are tried at every position in
   the driver's current stop list; the cheapest position that keeps every
   rider's window and the detour cap wins.
4. **Score** among feasible matches only, each part 0 to 1: detour (0.30),
   time fit at pickup ETA (0.25), walk (0.15), driver reliability (0.20),
   route overlap (0.10). Weights are configurable in `ScoringWeights`; they
   are a starting point to tune on the seeded data, not validated constants.
5. **Explanation**: `MatchResult.explanation` gives sentences built from the
   same numbers ("96% of your trip is on the driver's route", "+3.0 min
   detour (1.1 km)").

Group formation (`formGroup`) is a driver-anchored greedy insertion: each
round adds the best-scoring feasible rider until seats run out. Riders who
fit but were not chosen become the **standby** list, so a cancellation is
covered at once:

- `handleRiderCancellation`: rebuild the trip and refill from standby.
- `handleDriverCancellation`: move each rider to the best other driver, or
  report them as stranded.

## Fares (`FareCalculator`)

Cost-sharing only: fuel for the driven distance + tolls + parking. Each rider
pays the fuel for the detour they caused; the rest is split by kilometres in
the car, and the driver pays their own share. Shares always add up to the
trip cost exactly.

## Reliability (`ReliabilityScorer`)

Average outcome value over rides, starting from 5 virtual rides at 80% so one
bad day doesn't sink a new user. One emergency cancellation a month is
excused; every change is explained.

## Routing

`RouteProvider` is the only source of distances and times. The included
`StraightLineRouteProvider` (straight line x1.3 at 24 km/h) is deterministic
and offline, and its `sourceLabel` must be shown in the UI because its
numbers are estimates. Swap in OSRM or Mapbox on the server for real roads.
