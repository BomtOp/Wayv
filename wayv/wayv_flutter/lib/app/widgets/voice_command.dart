import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:record/record.dart';
import 'package:wayv_client/wayv_client.dart' as api;
import 'package:wayv_theme/wayv_theme.dart';

import '../data/store.dart';

/// Hold-to-talk ride control powered by Gnani Vachana speech recognition.
/// Speak in English, Hindi or Telugu; the server works out what you meant
/// and runs it on the live ride. A typed box covers noisy venues.
class VoiceCommandCard extends StatefulWidget {
  const VoiceCommandCard({super.key});

  @override
  State<VoiceCommandCard> createState() => _VoiceCommandCardState();
}

enum _Phase { idle, listening, thinking, done }

class _VoiceCommandCardState extends State<VoiceCommandCard> {
  static const maxClip = Duration(seconds: 8);
  static const sampleRate = 16000;
  static const maxBytes = sampleRate * 2 * 8; // 8 s of 16-bit mono PCM

  AudioRecorder? _recorder;
  StreamSubscription<Uint8List>? _audioSub;
  StreamSubscription<Amplitude>? _ampSub;
  Timer? _limit;
  final _pcm = BytesBuilder(copy: false);
  DateTime? _startedAt;

  _Phase _phase = _Phase.idle;
  double _level = 0;
  api.VoiceCommandDto? _result;
  String? _hint;
  bool _typing = false;
  final _text = TextEditingController();

  @override
  void dispose() {
    _limit?.cancel();
    _audioSub?.cancel();
    _ampSub?.cancel();
    _recorder?.dispose();
    _text.dispose();
    super.dispose();
  }

  Future<void> _start() async {
    if (_phase == _Phase.listening || _phase == _Phase.thinking) return;
    final rec = _recorder ??= AudioRecorder();
    try {
      if (!await rec.hasPermission()) {
        setState(
          () =>
              _hint = 'Allow microphone access to talk to Wayv, or type below.',
        );
        return;
      }
      _pcm.clear();
      final stream = await rec.startStream(
        const RecordConfig(
          encoder: AudioEncoder.pcm16bits,
          sampleRate: sampleRate,
          numChannels: 1,
          autoGain: true,
          echoCancel: true,
          noiseSuppress: true,
        ),
      );
      _audioSub = stream.listen((chunk) {
        if (_pcm.length < maxBytes) _pcm.add(chunk);
      });
      _ampSub = rec
          .onAmplitudeChanged(const Duration(milliseconds: 100))
          .listen((a) {
            if (mounted) {
              setState(() => _level = ((a.current + 50) / 50).clamp(0.0, 1.0));
            }
          });
      _limit = Timer(maxClip, _stop);
      _startedAt = DateTime.now();
      unawaited(HapticFeedback.mediumImpact());
      setState(() {
        _phase = _Phase.listening;
        _hint = null;
        _result = null;
      });
    } catch (_) {
      setState(
        () => _hint =
            'The microphone is not available here. Type your command instead.',
      );
    }
  }

  Future<void> _stop() async {
    if (_phase != _Phase.listening) return;
    _limit?.cancel();
    final rec = _recorder!;
    try {
      await rec.stop();
    } catch (_) {}
    await _audioSub?.cancel();
    await _ampSub?.cancel();
    _audioSub = null;
    _ampSub = null;
    final held = DateTime.now().difference(_startedAt ?? DateTime.now());
    final pcm = _pcm.takeBytes();
    if (held < const Duration(milliseconds: 500) ||
        pcm.length < sampleRate * 2 * 0.4) {
      setState(() {
        _phase = _Phase.idle;
        _level = 0;
        _hint = 'Hold the mic while you speak, then let go.';
      });
      return;
    }
    if (!mounted) return;
    setState(() {
      _phase = _Phase.thinking;
      _level = 0;
    });
    final store = StoreScope.read(context);
    final result = await store.voiceCommand(
      wavFromPcm16(pcm, sampleRate: sampleRate),
    );
    if (!mounted) return;
    setState(() {
      _phase = _Phase.done;
      _result = result;
    });
  }

  Future<void> _sendTyped() async {
    final text = _text.text.trim();
    if (text.isEmpty || _phase == _Phase.thinking) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _phase = _Phase.thinking;
      _hint = null;
    });
    final result = await StoreScope.read(context).typedCommand(text);
    if (!mounted) return;
    setState(() {
      _phase = _Phase.done;
      _result = result;
      if (result.ok) _text.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final listening = _phase == _Phase.listening;
    final thinking = _phase == _Phase.thinking;
    return WayvCard(
      highlighted: listening,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text('Talk to Wayv', style: WayvText.heading)),
              const WayvPill(
                'Gnani AI',
                icon: Icons.graphic_eq_rounded,
                tone: PillTone.cyan,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Hold the mic and speak in English, हिन्दी or తెలుగు.',
            style: WayvText.caption,
          ),
          const SizedBox(height: WayvSpace.md),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _MicButton(
                listening: listening,
                thinking: thinking,
                level: _level,
                onDown: _start,
                onUp: _stop,
              ),
              const SizedBox(width: WayvSpace.md),
              Expanded(child: _statusArea(listening, thinking)),
            ],
          ),
          if (_hint != null) ...[
            const SizedBox(height: WayvSpace.sm),
            Text(
              _hint!,
              style: WayvText.caption.copyWith(color: WayvColors.cyanInk),
            ),
          ],
          if (_result != null && !listening && !thinking) ...[
            const SizedBox(height: WayvSpace.md),
            _ResultBubble(result: _result!),
          ],
          const SizedBox(height: WayvSpace.sm),
          if (!_typing)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => setState(() => _typing = true),
                icon: const Icon(Icons.keyboard_rounded, size: 18),
                label: const Text('Noisy here? Type instead'),
              ),
            )
          else ...[
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _text,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _sendTyped(),
                    decoration: const InputDecoration(
                      hintText: 'e.g. I\'m running 10 min late',
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: WayvSpace.xs),
                IconButton.filled(
                  onPressed: thinking ? null : _sendTyped,
                  icon: const Icon(Icons.send_rounded),
                  tooltip: 'Send command',
                  style: IconButton.styleFrom(
                    backgroundColor: WayvColors.lime,
                    foregroundColor: WayvColors.ink,
                    side: const BorderSide(
                      color: WayvColors.ink,
                      width: WayvStroke.regular,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: WayvSpace.xs),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final s in const [
                  'Where is my ride?',
                  'मैं 10 मिनट लेट हूँ',
                  'నా రైడ్ ఎక్కడ ఉంది?',
                ])
                  ActionChip(
                    label: Text(
                      s,
                      style: WayvText.caption.copyWith(color: WayvColors.ink),
                    ),
                    onPressed: () => setState(() => _text.text = s),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _statusArea(bool listening, bool thinking) {
    if (listening) {
      return Row(
        children: [
          const SizedBox(
            width: 86,
            height: 70,
            child: Center(
              child: ComicBurst('Listening!', size: 86, color: WayvColors.lime),
            ),
          ),
          const SizedBox(width: WayvSpace.xs),
          Expanded(
            child: Text(
              'Let go when you\'re done (8 s max)',
              style: WayvText.caption,
            ),
          ),
        ],
      );
    }
    if (thinking) {
      return Row(
        children: [
          const SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              color: WayvColors.cyanInk,
            ),
          ),
          const SizedBox(width: WayvSpace.sm),
          Expanded(
            child: Text(
              'Gnani is understanding you…',
              style: WayvText.bodyStrong,
            ),
          ),
        ],
      );
    }
    return Text(
      '"I\'m running late" · "Where is my ride?" · "Cancel my ride" · "I can\'t drive today"',
      style: WayvText.secondary,
    );
  }
}

class _MicButton extends StatelessWidget {
  final bool listening;
  final bool thinking;
  final double level;
  final VoidCallback onDown;
  final VoidCallback onUp;
  const _MicButton({
    required this.listening,
    required this.thinking,
    required this.level,
    required this.onDown,
    required this.onUp,
  });

  @override
  Widget build(BuildContext context) {
    const size = 76.0;
    return Semantics(
      button: true,
      label: listening ? 'Recording. Release to send' : 'Hold to talk to Wayv',
      child: Listener(
        onPointerDown: (_) => onDown(),
        onPointerUp: (_) => onUp(),
        onPointerCancel: (_) => onUp(),
        child: SizedBox(
          width: size + 16,
          height: size + 16,
          child: Stack(
            alignment: Alignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 100),
                width: listening ? size + 4 + level * 14 : size,
                height: listening ? size + 4 + level * 14 : size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: listening ? WayvColors.pinkSoft : Colors.transparent,
                  border: listening
                      ? Border.all(color: WayvColors.pink, width: 3)
                      : null,
                ),
              ),
              AnimatedScale(
                scale: listening ? 0.94 : 1,
                duration: WayvMotion.fast,
                child: Container(
                  width: size - 8,
                  height: size - 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: listening
                        ? WayvColors.pink
                        : (thinking ? WayvColors.surface : WayvColors.lime),
                    border: Border.all(
                      color: WayvColors.ink,
                      width: WayvStroke.regular,
                    ),
                    boxShadow: listening ? null : WayvShadows.card,
                  ),
                  child: Icon(
                    listening ? Icons.graphic_eq_rounded : Icons.mic_rounded,
                    size: 34,
                    color: WayvColors.ink,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ResultBubble extends StatelessWidget {
  final api.VoiceCommandDto result;
  const _ResultBubble({required this.result});

  static String languageLabel(String code) => switch (code.split('-').first) {
    'hi' => 'हिन्दी',
    'te' => 'తెలుగు',
    'ta' => 'தமிழ்',
    'kn' => 'ಕನ್ನಡ',
    'mr' => 'मराठी',
    'bn' => 'বাংলা',
    'en' => 'English',
    _ => code,
  };

  @override
  Widget build(BuildContext context) {
    final r = result;
    final icon = switch (r.intent) {
      'driverCancel' => Icons.sync_rounded,
      'riderCancel' => Icons.event_busy_rounded,
      'runningLate' => Icons.schedule_rounded,
      'eta' => Icons.near_me_rounded,
      _ => r.ok ? Icons.check_circle_rounded : Icons.error_outline_rounded,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (r.transcript.isNotEmpty) ...[
          SpeechBubble(
            tail: BubbleTail.bottomLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('"${r.transcript}"', style: WayvText.bodyStrong),
                if (r.languageCode.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  WayvPill(
                    'Heard in ${languageLabel(r.languageCode)}',
                    icon: Icons.translate_rounded,
                    tone: PillTone.lime,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: WayvSpace.sm),
        ],
        Container(
          padding: const EdgeInsets.all(WayvSpace.sm),
          decoration: BoxDecoration(
            color: r.ok ? WayvColors.cyanSoft : WayvColors.dangerSoft,
            borderRadius: WayvRadius.mdAll,
            border: Border.all(
              color: WayvColors.ink,
              width: WayvStroke.regular,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: r.ok ? WayvColors.cyanInk : WayvColors.danger),
              const SizedBox(width: WayvSpace.xs),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: r.ok ? 'Wayv: ' : 'Hmm. ',
                        style: WayvText.bodyStrong,
                      ),
                      TextSpan(text: r.outcome, style: WayvText.body),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Wraps raw 16-bit little-endian mono PCM in a WAV header Gnani accepts.
Uint8List wavFromPcm16(Uint8List pcm, {required int sampleRate}) {
  final header = ByteData(44);
  void ascii(int offset, String s) {
    for (var i = 0; i < s.length; i++) {
      header.setUint8(offset + i, s.codeUnitAt(i));
    }
  }

  const channels = 1;
  const bitsPerSample = 16;
  final byteRate = sampleRate * channels * bitsPerSample ~/ 8;
  ascii(0, 'RIFF');
  header.setUint32(4, 36 + pcm.length, Endian.little);
  ascii(8, 'WAVE');
  ascii(12, 'fmt ');
  header.setUint32(16, 16, Endian.little);
  header.setUint16(20, 1, Endian.little); // PCM
  header.setUint16(22, channels, Endian.little);
  header.setUint32(24, sampleRate, Endian.little);
  header.setUint32(28, byteRate, Endian.little);
  header.setUint16(32, channels * bitsPerSample ~/ 8, Endian.little);
  header.setUint16(34, bitsPerSample, Endian.little);
  ascii(36, 'data');
  header.setUint32(40, pcm.length, Endian.little);
  return (BytesBuilder(copy: false)
        ..add(header.buffer.asUint8List())
        ..add(pcm))
      .takeBytes();
}
