import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/gnani_stt.dart';
import '../services/voice_intents.dart';
import 'ride_endpoint.dart';

/// Hands-free ride control: a commuter holds the mic, speaks in English,
/// Hindi or Telugu, Gnani Vachana transcribes it, and the command runs
/// through the same ride logic the buttons use, so every phone watching the
/// ride updates live.
class VoiceEndpoint extends Endpoint {
  /// Recordings are capped client-side at ~8 s of 16 kHz mono; this guards
  /// the server against anything larger slipping through.
  static const maxAudioBytes = 380 * 1024;

  /// Transcribes [audio] with Gnani and executes the spoken command for
  /// [userKey] on [rideGroupId] (or the speaker's active ride when null).
  Future<VoiceCommandDto> command(
    Session session,
    ByteData audio,
    String fileName,
    String userKey,
    int? rideGroupId,
  ) async {
    if (audio.lengthInBytes > maxAudioBytes) {
      return _fail(
        '',
        '',
        'audio_too_long',
        'That clip is too long. Hold the mic for up to 8 seconds.',
      );
    }
    final bytes = audio.buffer.asUint8List(
      audio.offsetInBytes,
      audio.lengthInBytes,
    );
    final stt = GnaniStt(session.serverpod.getPassword('gnaniApiKey'));
    final heard = await stt.transcribe(bytes, fileName);
    if (!heard.success) {
      session.log(
        'Gnani STT failed: ${heard.errorType}',
        level: LogLevel.warning,
      );
      return _fail(
        '',
        '',
        heard.errorType ?? 'gnani_error',
        heard.errorMessage ?? 'Speech recognition failed.',
      );
    }
    if (heard.transcript.isEmpty) {
      return _fail(
        '',
        heard.languageCode,
        'no_speech',
        "I didn't catch that. Try again a little closer to the mic.",
      );
    }
    return _execute(
      session,
      heard.transcript,
      heard.languageCode,
      userKey,
      rideGroupId,
    );
  }

  /// Typed fallback for noisy venues: same intents, no audio.
  Future<VoiceCommandDto> typedCommand(
    Session session,
    String text,
    String userKey,
    int? rideGroupId,
  ) async {
    final cleaned = text.trim();
    if (cleaned.isEmpty) {
      return _fail('', '', 'no_speech', 'Type what you want Wayv to do.');
    }
    return _execute(
      session,
      cleaned,
      _guessScript(cleaned),
      userKey,
      rideGroupId,
    );
  }

  Future<VoiceCommandDto> _execute(
    Session session,
    String transcript,
    String languageCode,
    String userKey,
    int? rideGroupId,
  ) async {
    final rides = RideEndpoint();
    RideGroupRecord? group;
    if (rideGroupId != null) {
      group = await RideGroupRecord.db.findById(session, rideGroupId);
    }
    if (group == null ||
        group.stage == 'cancelled' ||
        group.stage == 'completed') {
      final active = await rides.getActiveRide(session, userKey);
      group = active?.group;
    }
    if (group == null || group.id == null) {
      return _fail(
        transcript,
        languageCode,
        'no_ride',
        "You don't have an active ride right now.",
      );
    }
    final gid = group.id!;
    final isDriver = group.driverUserKey == userKey;
    final intent = classifyVoiceIntent(transcript, speakerIsDriver: isDriver);

    VoiceCommandDto done(
      String outcome, {
      BackupOutcomeDto? backup,
      int? rideId,
    }) => VoiceCommandDto(
      transcript: transcript,
      languageCode: languageCode,
      intent: intent.name,
      outcome: outcome,
      ok: true,
      backup: backup,
      rideGroupId: rideId ?? gid,
    );

    try {
      switch (intent) {
        case VoiceIntent.driverCancel:
          final members = await RideMemberRecord.db.find(
            session,
            where: (t) => t.rideGroupId.equals(gid),
            orderBy: (t) => t.pickupEta,
          );
          final riderKey = isDriver
              ? (members.isEmpty ? null : members.first.riderUserKey)
              : userKey;
          if (riderKey == null) {
            return _fail(
              transcript,
              languageCode,
              'no_riders',
              'There are no riders to move to a backup driver.',
            );
          }
          final backup = await rides.cancelDriver(session, gid, riderKey);
          final name = backup.newDriverName?.split(' ').first;
          final eta = backup.newPickupEta;
          final who = isDriver ? 'your riders' : 'you';
          return done(
            name == null
                ? 'Ride cancelled. No backup driver is free yet, Wayv will keep looking.'
                : 'Backup driver $name is on the way for $who'
                      '${eta == null ? '' : ', pickup ${_hhmm(eta)}'}. '
                      'Found in ${backup.searchMs} ms.',
            backup: backup,
            rideId: isDriver ? gid : backup.newRide?.group.id,
          );

        case VoiceIntent.riderCancel:
          final backup = await rides.cancelRider(session, gid, userKey);
          final joined = backup.joinedNames;
          return done(
            joined.isEmpty
                ? "You're off this ride. The car still goes and fares were re-split."
                : "You're off this ride. ${joined.first.split(' ').first} took your seat from standby.",
            backup: backup,
          );

        case VoiceIntent.runningLate:
          final mins = parseDelayMinutes(transcript) ?? 5;
          await rides.sendRideMessage(
            session,
            gid,
            userKey,
            "Running about $mins min late, please hold on for me! (sent by voice)",
          );
          return done(
            'Told everyone in the car you are about $mins min late.',
          );

        case VoiceIntent.eta:
          final state = await RideEndpoint().getActiveRide(session, userKey);
          final s = state ?? await _stateFor(session, group);
          return done(_etaLine(s, userKey));

        case VoiceIntent.unknown:
          return VoiceCommandDto(
            transcript: transcript,
            languageCode: languageCode,
            intent: intent.name,
            outcome:
                'Try "I\'m running late", "Where is my ride?", "Cancel my ride" or "I can\'t drive today".',
            ok: false,
            errorType: 'unknown_intent',
            rideGroupId: gid,
          );
      }
    } catch (e, st) {
      session.log(
        'Voice command failed: $e',
        level: LogLevel.error,
        exception: e,
        stackTrace: st,
      );
      return _fail(
        transcript,
        languageCode,
        'action_failed',
        'Wayv heard you but could not complete that. Please try again.',
      );
    }
  }

  Future<RideStateDto> _stateFor(Session session, RideGroupRecord g) async {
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

  static String _etaLine(RideStateDto s, String userKey) {
    final driverFirst = s.driver.name.split(' ').first;
    final stage = switch (s.group.stage) {
      'approaching' => '$driverFirst is on the way',
      'started' => 'the ride is under way',
      'committed' => 'everyone has confirmed',
      _ => 'the ride is confirmed',
    };
    if (s.group.driverUserKey == userKey) {
      if (s.members.isEmpty) {
        return 'No riders yet. You leave at ${_hhmm(s.group.departureAt)}.';
      }
      final first = s.members.first;
      return 'First pickup: ${first.riderName.split(' ').first} at ${_hhmm(first.pickupEta)}. '
          '${s.members.length} riders, $stage.';
    }
    final me = s.members.where((m) => m.riderUserKey == userKey).firstOrNull;
    final at = me == null ? s.group.departureAt : me.pickupEta;
    return '$driverFirst picks you up at ${_hhmm(at)}, $stage. Ride code ${s.group.rideCode}.';
  }

  static String _hhmm(DateTime t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  static String _guessScript(String text) {
    if (RegExp(r'[\u0C00-\u0C7F]').hasMatch(text)) return 'te-IN';
    if (RegExp(r'[\u0900-\u097F]').hasMatch(text)) return 'hi-IN';
    return 'en-IN';
  }

  static VoiceCommandDto _fail(
    String transcript,
    String languageCode,
    String errorType,
    String outcome,
  ) => VoiceCommandDto(
    transcript: transcript,
    languageCode: languageCode,
    intent: VoiceIntent.unknown.name,
    outcome: outcome,
    ok: false,
    errorType: errorType,
  );
}
