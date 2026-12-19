import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

/// Result of one Gnani Vachana speech-to-text call.
class GnaniResult {
  final bool success;
  final String transcript;
  final String languageCode;

  /// Set when [success] is false: missing_key, gnani_auth, gnani_timeout,
  /// gnani_network, or the `error.type` Gnani returned.
  final String? errorType;
  final String? errorMessage;

  const GnaniResult.ok(this.transcript, this.languageCode)
    : success = true,
      errorType = null,
      errorMessage = null;

  const GnaniResult.fail(this.errorType, this.errorMessage)
    : success = false,
      transcript = '',
      languageCode = '';
}

/// Thin client for Gnani's Vachana STT v3 REST API.
///
/// Uses the prisma-v3.0 model with `indic-auto`, so one recording can be in
/// English, Hindi, Telugu or a code-mix of them and Gnani detects which.
/// The API key never leaves the server and is never logged.
class GnaniStt {
  GnaniStt(this._apiKey, {http.Client? client, Uri? endpoint})
    : _client = client ?? http.Client(),
      _endpoint = endpoint ?? Uri.parse('https://api.vachana.ai/stt/v3');

  final String? _apiKey;
  final http.Client _client;
  final Uri _endpoint;

  static const timeout = Duration(seconds: 15);

  Future<GnaniResult> transcribe(Uint8List audio, String fileName) async {
    final key = _apiKey;
    if (key == null || key.isEmpty) {
      return const GnaniResult.fail(
        'missing_key',
        'Gnani API key is not configured on the server (gnaniApiKey).',
      );
    }
    if (audio.isEmpty) {
      return const GnaniResult.fail('empty_audio', 'No audio was recorded.');
    }

    final req = http.MultipartRequest('POST', _endpoint)
      ..headers['X-API-Key-ID'] = key
      ..fields['language_code'] = 'indic-auto'
      ..fields['model'] = 'prisma-v3.0'
      ..fields['format'] = 'codemix'
      ..files.add(
        http.MultipartFile.fromBytes(
          'audio_file',
          audio,
          filename: fileName,
          contentType: _contentTypeFor(fileName),
        ),
      );

    final http.Response resp;
    try {
      resp = await http.Response.fromStream(
        await _client.send(req).timeout(timeout),
      ).timeout(timeout);
    } on TimeoutException {
      return const GnaniResult.fail(
        'gnani_timeout',
        'Gnani took too long to answer.',
      );
    } catch (e) {
      return GnaniResult.fail('gnani_network', 'Could not reach Gnani: $e');
    }

    Map<String, dynamic>? body;
    try {
      final decoded = jsonDecode(utf8.decode(resp.bodyBytes));
      if (decoded is Map<String, dynamic>) body = decoded;
    } catch (_) {}

    if (resp.statusCode == 401 || resp.statusCode == 403) {
      return GnaniResult.fail(
        'gnani_auth',
        _errorMessage(body) ??
            'Gnani rejected the API key (${resp.statusCode}).',
      );
    }
    if (resp.statusCode != 200 || body == null || body['success'] != true) {
      final err = body?['error'];
      final type = err is Map ? err['type']?.toString() : null;
      return GnaniResult.fail(
        type ?? 'gnani_http_${resp.statusCode}',
        _errorMessage(body) ?? 'Gnani answered ${resp.statusCode}.',
      );
    }
    return GnaniResult.ok(
      (body['transcript'] as String? ?? '').trim(),
      body['detected_language_code'] as String? ?? 'en-IN',
    );
  }

  static String? _errorMessage(Map<String, dynamic>? body) {
    final err = body?['error'];
    if (err is Map) return err['message']?.toString();
    return body?['message']?.toString() ?? body?['detail']?.toString();
  }

  static MediaType _contentTypeFor(String fileName) {
    final ext = fileName.split('.').last.toLowerCase();
    return switch (ext) {
      'wav' => MediaType('audio', 'wav'),
      'mp3' => MediaType('audio', 'mpeg'),
      'ogg' => MediaType('audio', 'ogg'),
      'flac' => MediaType('audio', 'flac'),
      'aac' => MediaType('audio', 'aac'),
      _ => MediaType('audio', 'mp4'), // m4a
    };
  }
}
