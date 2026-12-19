import 'dart:io';
import 'dart:typed_data';

import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

/// Calls the real Gnani API. Runs only when GNANI_SAMPLE points at a short
/// WAV/M4A clip, so CI and offline runs skip it:
///   GNANI_SAMPLE=/path/to/clip.wav dart test test/integration/voice_gnani_live_test.dart
void main() {
  final sample = Platform.environment['GNANI_SAMPLE'];
  if (sample == null) return;
  withServerpod('Given the voice endpoint with live Gnani', (
    sessionBuilder,
    endpoints,
  ) {
    test('transcribes a recording and executes the intent', () async {
      final search = await endpoints.matching.findMatches(
        sessionBuilder,
        'u_rohit',
      );
      final ride = await endpoints.ride.confirmRide(
        sessionBuilder,
        'u_rohit',
        search.feasible.first.offerKey,
      );
      final bytes = await File(sample!).readAsBytes();
      final result = await endpoints.voice.command(
        sessionBuilder,
        ByteData.sublistView(Uint8List.fromList(bytes)),
        sample.split('/').last,
        'u_rohit',
        ride.group.id,
      );
      // ignore: avoid_print
      print(
        'Gnani: "${result.transcript}" [${result.languageCode}] -> '
        '${result.intent}: ${result.outcome}',
      );
      expect(result.errorType, isNull);
      expect(result.transcript, isNotEmpty);
      expect(result.intent, isNot('unknown'));
    });
  });
}
