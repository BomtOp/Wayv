import 'package:test/test.dart';
import 'package:wayv_server/src/services/voice_intents.dart';

void main() {
  VoiceIntent rider(String t) => classifyVoiceIntent(t, speakerIsDriver: false);
  VoiceIntent driver(String t) => classifyVoiceIntent(t, speakerIsDriver: true);

  group('English', () {
    test('running late', () {
      expect(
        rider('I am running late. I will reach in ten minutes.'),
        VoiceIntent.runningLate,
      );
      expect(parseDelayMinutes('I will reach in ten minutes'), 10);
      expect(parseDelayMinutes('running 7 min late'), 7);
    });
    test('driver cannot drive', () {
      expect(driver("Sorry, I can't drive today"), VoiceIntent.driverCancel);
      expect(rider('My driver cancelled'), VoiceIntent.driverCancel);
    });
    test('cancel is role-aware', () {
      expect(rider('Cancel my ride please'), VoiceIntent.riderCancel);
      expect(driver('Cancel my ride please'), VoiceIntent.driverCancel);
      expect(rider("I can't come today"), VoiceIntent.riderCancel);
    });
    test('eta', () {
      expect(rider('Where is my ride?'), VoiceIntent.eta);
      expect(rider('How long will it take?'), VoiceIntent.eta);
    });
    test('unknown', () {
      expect(rider('What a lovely day'), VoiceIntent.unknown);
      expect(rider('   '), VoiceIntent.unknown);
    });
  });

  group('Hindi', () {
    test('driver cannot drive (Gnani transcript)', () {
      expect(driver('मैं आज गाड़ी नहीं चला सकता।'), VoiceIntent.driverCancel);
      expect(driver('aaj gaadi nahi chala paunga'), VoiceIntent.driverCancel);
    });
    test('late', () {
      expect(rider('मुझे दस मिनट देर होगी'), VoiceIntent.runningLate);
      expect(parseDelayMinutes('मुझे दस मिनट देर होगी'), 10);
      expect(rider('main late ho raha hoon'), VoiceIntent.runningLate);
    });
    test('cancel and eta', () {
      expect(rider('मैं आज नहीं आ पाऊंगा'), VoiceIntent.riderCancel);
      expect(rider('मेरी गाड़ी कहाँ है'), VoiceIntent.eta);
      expect(rider('कितनी देर लगेगी'), VoiceIntent.eta);
    });
  });

  group('Telugu', () {
    test('driver, late, cancel, eta', () {
      expect(driver('ఈరోజు నేను డ్రైవ్ చేయలేను'), VoiceIntent.driverCancel);
      expect(rider('నేను పది నిమిషాలు లేట్ అవుతాను'), VoiceIntent.runningLate);
      expect(parseDelayMinutes('నేను పది నిమిషాలు లేట్ అవుతాను'), 10);
      expect(rider('ఈరోజు నేను రాలేను'), VoiceIntent.riderCancel);
      expect(rider('నా రైడ్ ఎక్కడ ఉంది'), VoiceIntent.eta);
    });
  });
}
