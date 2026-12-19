/// Rule-based intent matching for spoken ride commands in English, Hindi and
/// Telugu (native script and the romanised/code-mixed forms Gnani returns).
library;

enum VoiceIntent { driverCancel, riderCancel, runningLate, eta, unknown }

const _driverCancel = [
  // English
  "can't drive", 'cant drive', 'cannot drive', 'can not drive', "won't drive",
  'wont drive', 'not driving', 'unable to drive', 'driver cancel',
  'driver is cancel', "driver can't", 'driver cannot', 'car broke',
  'car is broken', 'car broken', 'car not working', 'no car today',
  // Hindi
  'गाड़ी नहीं', 'गाडी नहीं', 'नहीं चला', 'ड्राइव नहीं', 'ड्राइवर नहीं',
  'ड्राइवर कैंसल', 'chala nahi', 'chala nahin', 'drive nahi', 'drive nahin',
  'gaadi nahi', 'gadi nahi', 'driver nahi',
  // Telugu
  'డ్రైవ్ చేయలేను', 'డ్రైవ్ చేయను', 'డ్రైవ్ చేయడం లేదు', 'కారు రాదు',
  'కార్ రాదు', 'నడపలేను', 'డ్రైవర్ రావడం లేదు', 'డ్రైవర్ క్యాన్సిల్',
  'drive cheyalenu', 'drive cheyanu', 'car raadu', 'bandi raadu',
];

const _late = [
  // English
  'late', 'delay', 'delayed', 'running behind', 'few more minutes',
  'wait for me', 'be there in',
  // Hindi
  'लेट', 'देर', 'देरी', 'रुको', 'रुकिए', 'इंतज़ार', 'इंतजार', 'der ho',
  'der se', 'ruko', 'intezaar', 'intazar',
  // Telugu
  'ఆలస్య', 'లేట్', 'ఆగండి', 'ఆగు', 'వెయిట్', 'aalasyam', 'agandi',
];

const _riderCancel = [
  // English
  'cancel', "can't come", 'cant come', 'cannot come', "won't come",
  'wont come', 'not coming', "can't make it", 'cant make it',
  'cannot make it', 'skip my ride', 'skip today', 'drop me out',
  // Hindi
  'नहीं आ', 'नही आ', 'कैंसल', 'कैन्सल', 'रद्द', 'nahi aa', 'nahin aa',
  'nahi aaunga', 'nahi aaungi',
  // Telugu
  'రాలేను', 'రాను', 'రావడం లేదు', 'క్యాన్సిల్', 'రద్దు', 'raalenu',
  'raanu', 'ravadam ledu',
];

const _eta = [
  // English
  'where', 'eta', 'how long', 'how far', 'when will', 'when is',
  'arriving', 'what time', 'pickup time', 'status',
  // Hindi
  'कहाँ', 'कहां', 'कब', 'कितनी देर', 'कितना टाइम', 'kahan', 'kab aa',
  'kitna time', 'kitni der',
  // Telugu
  'ఎక్కడ', 'ఎప్పుడు', 'ఎంత సేపు', 'ఎంత టైమ్', 'ekkada', 'eppudu',
  'entha sepu',
];

const _etaQuestions = [
  'how long',
  'कितनी देर',
  'kitni der',
  'ఎంత సేపు',
  'entha sepu',
  'where is',
  'where are',
];

bool _hasAny(String text, List<String> keys) => keys.any(text.contains);

/// Maps [transcript] to an intent. A "cancel" spoken by the ride's driver is
/// a driver cancellation, so the speaker's role disambiguates.
VoiceIntent classifyVoiceIntent(
  String transcript, {
  required bool speakerIsDriver,
}) {
  final t = transcript.toLowerCase().replaceAll('’', "'");
  if (t.trim().isEmpty) return VoiceIntent.unknown;

  if (_hasAny(t, _driverCancel)) return VoiceIntent.driverCancel;
  // "How long" questions reuse delay words (देर), so check them first.
  if (_hasAny(t, _etaQuestions)) return VoiceIntent.eta;
  // "Running late" first: "I'll be late, don't cancel" is still a delay.
  if (_hasAny(t, _late) && !t.contains('where')) return VoiceIntent.runningLate;
  if (_hasAny(t, _riderCancel)) {
    return speakerIsDriver ? VoiceIntent.driverCancel : VoiceIntent.riderCancel;
  }
  if (_hasAny(t, _eta)) return VoiceIntent.eta;
  return VoiceIntent.unknown;
}

const _numberWords = {
  'one': 1, 'two': 2, 'three': 3, 'four': 4, 'five': 5, 'six': 6,
  'seven': 7, 'eight': 8, 'nine': 9, 'ten': 10, 'fifteen': 15,
  'twenty': 20, 'thirty': 30,
  // Hindi
  'एक': 1, 'दो': 2, 'तीन': 3, 'चार': 4, 'पांच': 5, 'पाँच': 5, 'दस': 10,
  'पंद्रह': 15, 'बीस': 20, 'das': 10, 'paanch': 5, 'panch': 5, 'pandrah': 15,
  'bees': 20,
  // Telugu
  'ఐదు': 5, 'పది': 10, 'పదిహేను': 15, 'ఇరవై': 20, 'padi': 10, 'aidu': 5,
};

/// Pulls a delay in minutes out of "running 10 minutes late" / "दस मिनट".
int? parseDelayMinutes(String transcript) {
  final t = transcript.toLowerCase();
  final digits = RegExp(r'(\d{1,2})').firstMatch(t);
  if (digits != null) {
    final n = int.parse(digits.group(1)!);
    if (n > 0 && n <= 60) return n;
  }
  final words = t.split(RegExp(r'[\s,.!?।]+'));
  for (final w in words) {
    final n = _numberWords[w];
    if (n != null) return n;
  }
  return null;
}
