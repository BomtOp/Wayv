import 'dart:async';

import 'package:test/test.dart';
import 'package:wayv_server/src/generated/protocol.dart';

import 'test_tools/serverpod_test_tools.dart';

/// Two people acting on one ride at the same moment must end in one clear
/// state: one backup, never two, and no rider seated in two cars.
void main() {
  // Concurrent calls can't share the harness's rollback transaction, so this
  // group clears the rides itself before and after each test.
  withServerpod(
    'Given two people acting on one ride at once',
    rollbackDatabase: RollbackDatabase.disabled,
    (
      sessionBuilder,
      endpoints,
    ) {
      setUp(() => endpoints.judge.resetDemo(sessionBuilder, ''));
      tearDown(() => endpoints.judge.resetDemo(sessionBuilder, ''));

      Future<RideStateDto> bookRide() async {
        final search = await endpoints.matching.findMatches(
          sessionBuilder,
          'u_rohit',
        );
        return endpoints.ride.confirmRide(
          sessionBuilder,
          'u_rohit',
          search.feasible.first.offerKey,
        );
      }

      Future<Map<String, List<int>>> seatsInActiveRides() async {
        final seats = <String, List<int>>{};
        final rides = await RideGroupRecord.db.find(
          sessionBuilder.build(),
          where: (t) => t.stage.notInSet({'completed', 'cancelled'}),
        );
        for (final r in rides) {
          final members = await RideMemberRecord.db.find(
            sessionBuilder.build(),
            where: (t) => t.rideGroupId.equals(r.id!),
          );
          for (final m in members) {
            seats.putIfAbsent(m.riderUserKey, () => []).add(r.id!);
          }
        }
        return seats;
      }

      test('a double-tapped confirm makes one ride', () async {
        final search = await endpoints.matching.findMatches(
          sessionBuilder,
          'u_rohit',
        );
        final offer = search.feasible.first.offerKey;
        final both = await Future.wait([
          endpoints.ride.confirmRide(sessionBuilder, 'u_rohit', offer),
          endpoints.ride.confirmRide(sessionBuilder, 'u_rohit', offer),
        ]);
        expect(both[0].group.id, both[1].group.id);
      });

      test('two judges pressing Driver cancels get one backup ride', () async {
        final ride = await bookRide();
        final id = ride.group.id!;
        final both = await Future.wait([
          endpoints.judge.driverCancels(sessionBuilder, id),
          endpoints.judge.driverCancels(sessionBuilder, id),
        ]);
        expect(both[0].newRide, isNotNull);
        expect(both[1].newRide?.group.id, both[0].newRide!.group.id);
        final late = await ReliabilityEventRecord.db.count(
          sessionBuilder.build(),
          where: (t) =>
              t.rideGroupId.equals(id) & t.eventType.equals('cancelledLate'),
        );
        expect(late, 1, reason: 'the driver is penalised once');
      });

      test('a judge cancel racing the driver saying "I can\'t drive" '
          'gives one backup', () async {
        final ride = await bookRide();
        final id = ride.group.id!;
        final results = await Future.wait<Object>([
          endpoints.judge.driverCancels(sessionBuilder, id),
          endpoints.voice.typedCommand(
            sessionBuilder,
            "I can't drive today",
            ride.group.driverUserKey,
            id,
          ),
        ]);
        final judge = results[0] as BackupOutcomeDto;
        expect(judge.newRide, isNotNull);
        final seats = await seatsInActiveRides();
        expect(seats['u_rohit'], [judge.newRide!.group.id]);
      });

      test(
        'a rider cancel racing a driver cancel leaves the ride cancelled',
        () async {
          final ride = await bookRide();
          final id = ride.group.id!;
          final other = ride.members
              .map((m) => m.riderUserKey)
              .firstWhere((k) => k != 'u_rohit');
          await Future.wait<Object>([
            endpoints.ride.cancelRider(sessionBuilder, id, other),
            endpoints.ride.cancelDriver(sessionBuilder, id, 'u_rohit'),
          ]);
          final after = await RideGroupRecord.db.findById(
            sessionBuilder.build(),
            id,
          );
          expect(after!.stage, 'cancelled');
        },
      );

      test(
        'repeat cancels and cancels after the ride ends change nothing',
        () async {
          final ride = await bookRide();
          final id = ride.group.id!;
          final other = ride.members
              .map((m) => m.riderUserKey)
              .firstWhere((k) => k != 'u_rohit');
          await endpoints.ride.cancelRider(sessionBuilder, id, other);
          final again = await endpoints.ride.cancelRider(
            sessionBuilder,
            id,
            other,
          );
          expect(again.searchMs, 0);
          for (var i = 0; i < 5; i++) {
            await endpoints.ride.advanceStage(sessionBuilder, id);
          }
          final done = await endpoints.ride.cancelDriver(
            sessionBuilder,
            id,
            'u_rohit',
          );
          expect(done.newRide, isNull);
          final after = await RideGroupRecord.db.findById(
            sessionBuilder.build(),
            id,
          );
          expect(after!.stage, 'completed');
        },
      );

      test('every watcher of a ride ends on the same state', () async {
        final ride = await bookRide();
        final id = ride.group.id!;
        final last = List<RideStateDto?>.filled(5, null);
        final subs = [
          for (var i = 0; i < 5; i++)
            endpoints.ride.watchRide(sessionBuilder, id).listen((s) {
              last[i] = s;
            }),
        ];
        await Future<void>.delayed(const Duration(milliseconds: 200));
        await endpoints.ride.advanceStage(sessionBuilder, id);
        await endpoints.judge.driverCancels(sessionBuilder, id);
        await Future<void>.delayed(const Duration(milliseconds: 300));
        final stages = last.map((s) => s?.group.stage).toSet();
        // Closing a server stream in the harness waits for its next event,
        // so don't hold the test on it.
        for (final s in subs) {
          unawaited(s.cancel());
        }
        expect(stages, {'cancelled'});
      });

      test('no rider is ever seated in two active cars', () async {
        final first = await bookRide();
        await endpoints.judge.driverCancels(sessionBuilder, first.group.id!);
        await endpoints.ride.formDriverGroup(sessionBuilder, 'u_asha');
        final seats = await seatsInActiveRides();
        final doubled = {
          for (final e in seats.entries)
            if (e.value.length > 1) e.key: e.value,
        };
        expect(doubled, isEmpty);
      });
    },
  );
}
