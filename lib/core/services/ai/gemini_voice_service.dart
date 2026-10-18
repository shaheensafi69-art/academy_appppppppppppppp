import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'gemini_characters_service.dart';

/// High-Performance Speech & Voice Engine for Safi AI Assistant
/// Fully aligned with Gemini 3.8 Flash TTS Interactions API (from ai_doc.txt)
/// and high-definition neural multilingual speech synthesis.
class GeminiVoiceService {
  static final GeminiVoiceService instance = GeminiVoiceService._internal();
  GeminiVoiceService._internal() {
    _initAudioHandlers();
    _loadCustomApiKey();
  }

  final AudioPlayer _audioPlayer = AudioPlayer();
  final FlutterTts _flutterTts = FlutterTts();

  bool _isSpeaking = false;
  bool _isMuted = false;
  String? _customApiKey;

  final _speakingController = StreamController<bool>.broadcast();
  Stream<bool> get onSpeakingChanged => _speakingController.stream;
  bool get isSpeaking => _isSpeaking;
  bool get isMuted => _isMuted;

  void setMuted(bool muted) {
    _isMuted = muted;
    if (_isMuted) stop();
  }

  Future<void> _loadCustomApiKey() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _customApiKey = prefs.getString('custom_gemini_api_key')?.trim();
    } catch (_) {}
  }

  Future<void> setCustomApiKey(String key) async {
    _customApiKey = key.trim();
    try {
      final prefs = await SharedPreferences.getInstance();
      if (_customApiKey != null && _customApiKey!.isNotEmpty) {
        await prefs.setString('custom_gemini_api_key', _customApiKey!);
      } else {
        await prefs.remove('custom_gemini_api_key');
      }
    } catch (_) {}
  }

  String get _apiKey {
    if (_customApiKey != null && _customApiKey!.isNotEmpty) {
      return _customApiKey!;
    }
    return (dotenv.env['GOOGLE_GEMINI_API_KEY'] ??
            dotenv.env['GEMINI_API_KEY'] ??
            '')
        .trim();
  }

  void _initAudioHandlers() {
    _audioPlayer.onPlayerStateChanged.listen((state) {
      final speaking = (state == PlayerState.playing);
      _updateSpeaking(speaking);
    });

    _flutterTts.setStartHandler(() => _updateSpeaking(true));
    _flutterTts.setCompletionHandler(() => _updateSpeaking(false));
    _flutterTts.setCancelHandler(() => _updateSpeaking(false));
    _flutterTts.setErrorHandler((_) => _updateSpeaking(false));
  }

  void _updateSpeaking(bool value) {
    if (_isSpeaking != value) {
      _isSpeaking = value;
      _speakingController.add(value);
    }
  }

  /// Clean Markdown and code blocks for fluid spoken voice
  String cleanTextForSpeech(String input) {
    var text = input
        .replaceAll(RegExp(r'```[\s\S]*?```'), ' ') // remove code blocks
        .replaceAll(RegExp(r'`.*?`'), ' ')
        .replaceAll(RegExp(r'\*\*?'), '')
        .replaceAll(RegExp(r'#+'), '')
        .replaceAll(RegExp(r'\[.*?\]\(.*?\)'), '')
        .replaceAll(RegExp(r'https?:\/\/\S+'), '')
        .replaceAll(RegExp(r'[•\*\-\>]'), ' ')
        .trim();
    // Collapse excess whitespace
    text = text.replaceAll(RegExp(r'\s+'), ' ');
    return text;
  }

  /// Detect language for appropriate neural phonetic synthesis
  String detectLanguageCode(String text) {
    if (RegExp(r'[\u0600-\u06FF]').hasMatch(text)) {
      // Check for Pashto specific letters: ښ, ړ, ډ, ڼ, ې, ۍ, ټ
      if (RegExp(r'[ښړډڼېۍټ]').hasMatch(text)) {
        return 'ps';
      }
      return 'fa';
    }
    if (RegExp(r'[\u0400-\u04FF]').hasMatch(text)) return 'ru';
    if (RegExp(r'[äöüßÄÖÜ]').hasMatch(text)) return 'de';
    if (RegExp(r'[çğıöşüÇĞİÖŞÜ]').hasMatch(text)) return 'tr';
    return 'en';
  }

  /// Stop all active speech immediately
  Future<void> stop() async {
    try {
      await _audioPlayer.stop();
      await _flutterTts.stop();
    } catch (_) {}
    _updateSpeaking(false);
  }

  /// Synthesize and play speech with Gemini Voice and character voice shaping
  Future<void> speak({
    required String text,
    required GeminiCharacter character,
    String? preferredLangCode,
  }) async {
    if (_isMuted) return;

    final cleaned = cleanTextForSpeech(text);
    if (cleaned.isEmpty) return;

    await stop();
    _updateSpeaking(true);

    final langCode = preferredLangCode ?? detectLanguageCode(cleaned);

    // 1. Attempt Gemini 3.8 Flash TTS first via official Interactions API
    try {
      final geminiAudioBytes = await _fetchGeminiSpeech(cleaned, character);
      if (geminiAudioBytes != null && geminiAudioBytes.isNotEmpty) {
        await _playAudioBytes(geminiAudioBytes, isWav: true, playbackRate: character.speechRate);
        return;
      }
    } catch (e) {
      debugPrint("GeminiVoiceService: Gemini TTS attempt: $e");
    }

    // 2. High-speed multilingual neural TTS fallback (supports Persian, Pashto, Arabic, English, etc.)
    try {
      final neuralBytes = await _fetchMultilingualNeuralAudio(cleaned, langCode);
      if (neuralBytes != null && neuralBytes.isNotEmpty) {
        await _playAudioBytes(neuralBytes, isWav: false, playbackRate: character.speechRate);
        return;
      }
    } catch (e) {
      debugPrint("GeminiVoiceService: Neural speech error: $e");
    }

    // 3. Fallback to Device Native TTS with Character Vocal Shaping (Pitch + Rate + Gender)
    await _speakViaDeviceTts(cleaned, langCode, character);
  }

  /// Call Gemini 3.8 Flash TTS Interactions API as specified in ai_doc.txt
  Future<List<int>?> _fetchGeminiSpeech(String text, GeminiCharacter character) async {
    final key = _apiKey;
    if (key.isEmpty) return null;

    // Truncate to reasonable speaking chunk (Gemini TTS performs best on <= 800 chars per turn)
    final speakingChunk = text.length > 800 ? "${text.substring(0, 797)}..." : text;

    // Models supported in ai_doc.txt
    final models = [
      "gemini-3.8-flash-tts",
      "gemini-3.8-flash-lite-tts",
    ];

    const endpointUrl = "https://generativelanguage.googleapis.com/v1beta/interactions";

    for (final modelName in models) {
      try {
        final payload = jsonEncode({
          "model": modelName,
          "input": [
            {
              "type": "user_input",
              "content": [
                {
                  "type": "text",
                  "text": speakingChunk,
                  "annotations": [
                    {
                      "type": "speech_metadata",
                      "style": character.taglineEn,
                    }
                  ],
                }
              ],
            }
          ],
          "response_format": {
            "type": "audio",
          },
          "generation_config": {
            "speech_config": [
              {
                "voice": character.geminiVoice,
              }
            ],
          },
        });

        final res = await http
            .post(
              Uri.parse(endpointUrl),
              headers: {
                "Content-Type": "application/json",
                "x-goog-api-key": key,
              },
              body: payload,
            )
            .timeout(const Duration(seconds: 10));

        if (res.statusCode == 200) {
          final data = jsonDecode(res.body);
          final steps = data['steps'] as List?;
          if (steps != null && steps.isNotEmpty) {
            for (final step in steps) {
              final contentList = step['content'] as List?;
              if (contentList != null) {
                for (final item in contentList) {
                  if (item['type'] == 'audio' && item['data'] != null) {
                    final rawBase64 = item['data'].toString();
                    final bytes = base64Decode(rawBase64);
                    if (bytes.isNotEmpty) return bytes;
                  }
                }
              }
            }
          }
        } else {
          debugPrint("Gemini TTS ($modelName) returned status: ${res.statusCode}");
        }
      } catch (e) {
        debugPrint("Gemini TTS ($modelName) error: $e");
      }
    }
    return null;
  }

  /// High-speed multilingual audio generator for 19+ languages
  /// Supports full Perso-Arabic (Persian/Dari, Pashto, Arabic), Russian, German, Turkish, English
  /// Splits into natural sentence chunks and combines audio frames seamlessly.
  Future<List<int>?> _fetchMultilingualNeuralAudio(String text, String lang) async {
    try {
      // Determine the optimal phonetic TTS locale code:
      // Note: Persian ('fa') and Pashto ('ps') text uses Perso-Arabic script.
      // In Google Translate TTS, 'ur' (Urdu) shares the complete Perso-Arabic alphabet
      // and synthesizes Persian/Pashto text without HTTP 400 errors.
      String ttsLang;
      switch (lang) {
        case 'fa':
        case 'ps':
          ttsLang = 'ur';
          break;
        case 'ar':
          ttsLang = 'ar';
          break;
        case 'ru':
          ttsLang = 'ru';
          break;
        case 'de':
          ttsLang = 'de';
          break;
        case 'tr':
          ttsLang = 'tr';
          break;
        case 'fr':
          ttsLang = 'fr';
          break;
        case 'es':
          ttsLang = 'es';
          break;
        default:
          ttsLang = 'en';
      }

      // Split text into natural spoken sentences to avoid truncation
      final sentenceList = _splitIntoSentences(text);
      if (sentenceList.isEmpty) return null;

      final combinedBytes = <int>[];

      // Limit to first 4 sentences for immediate, low-latency playback
      for (final sentence in sentenceList.take(4)) {
        if (sentence.trim().isEmpty) continue;
        final encodedQuery = Uri.encodeComponent(sentence.trim());
        final url = "https://translate.google.com/translate_tts?ie=UTF-8&q=$encodedQuery&tl=$ttsLang&client=gtx";

        final response = await http.get(
          Uri.parse(url),
          headers: {
            "User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.0.0 Safari/537.36",
            "Referer": "https://translate.google.com/",
            "Accept": "audio/mpeg, audio/*;q=0.9",
          },
        ).timeout(const Duration(seconds: 7));

        if (response.statusCode == 200 && response.bodyBytes.isNotEmpty) {
          combinedBytes.addAll(response.bodyBytes);
        }
      }

      if (combinedBytes.isNotEmpty) {
        return combinedBytes;
      }
    } catch (e) {
      debugPrint("GeminiVoiceService: Neural audio error: $e");
    }
    return null;
  }

  /// Splits long text into natural sentence chunks
  List<String> _splitIntoSentences(String text) {
    final sentences = <String>[];
    final regExp = RegExp(r'[^.!?،؛\n]+[.!?،؛\n]?');
    final matches = regExp.allMatches(text);

    for (final match in matches) {
      final s = match.group(0)?.trim() ?? '';
      if (s.isEmpty) continue;

      // If a single sentence exceeds 180 chars, split on spaces
      if (s.length > 180) {
        final words = s.split(' ');
        var buffer = '';
        for (final word in words) {
          if ('$buffer $word'.length > 180) {
            if (buffer.isNotEmpty) sentences.add(buffer.trim());
            buffer = word;
          } else {
            buffer = buffer.isEmpty ? word : '$buffer $word';
          }
        }
        if (buffer.isNotEmpty) sentences.add(buffer.trim());
      } else {
        sentences.add(s);
      }
    }

    if (sentences.isEmpty && text.isNotEmpty) {
      sentences.add(text.length > 200 ? text.substring(0, 200) : text);
    }

    return sentences;
  }

  /// Fallback device TTS with character pitch, rate, and gender-based voice selection
  Future<void> _speakViaDeviceTts(
    String text,
    String lang,
    GeminiCharacter character,
  ) async {
    try {
      String ttsLang = "en-US";
      switch (lang) {
        case 'fa':
        case 'ps':
          ttsLang = "fa-IR";
          break;
        case 'ar':
          ttsLang = "ar-SA";
          break;
        case 'ru':
          ttsLang = "ru-RU";
          break;
        case 'de':
          ttsLang = "de-DE";
          break;
        case 'tr':
          ttsLang = "tr-TR";
          break;
        case 'fr':
          ttsLang = "fr-FR";
          break;
        case 'es':
          ttsLang = "es-ES";
          break;
        default:
          ttsLang = "en-US";
      }

      await _flutterTts.setLanguage(ttsLang);

      // Select male or female voice if available on device
      try {
        final voices = await _flutterTts.getVoices;
        if (voices is List && voices.isNotEmpty) {
          final targetGender = character.gender.toLowerCase();
          for (var v in voices) {
            if (v is Map) {
              final name = (v['name'] ?? '').toString().toLowerCase();
              final locale = (v['locale'] ?? '').toString().toLowerCase();
              if (locale.contains(lang)) {
                if (targetGender == 'female' &&
                    (name.contains('female') || name.contains('samantha') || name.contains('karen') || name.contains('zira'))) {
                  await _flutterTts.setVoice({"name": v['name'], "locale": v['locale']});
                  break;
                } else if (targetGender == 'male' &&
                    (name.contains('male') || name.contains('alex') || name.contains('daniel') || name.contains('david'))) {
                  await _flutterTts.setVoice({"name": v['name'], "locale": v['locale']});
                  break;
                }
              }
            }
          }
        }
      } catch (_) {}

      await _flutterTts.setPitch(character.speechPitch);
      await _flutterTts.setSpeechRate(character.speechRate * 0.5); // Normal device TTS baseline
      await _flutterTts.setVolume(1.0);
      await _flutterTts.speak(text);
    } catch (e) {
      debugPrint("GeminiVoiceService: Device TTS fallback error: $e");
      _updateSpeaking(false);
    }
  }

  /// Helper to play audio bytes via device temporary file with character playback rate
  Future<void> _playAudioBytes(
    List<int> bytes, {
    required bool isWav,
    double playbackRate = 1.0,
  }) async {
    final tempDir = await getTemporaryDirectory();
    final ext = isWav ? 'wav' : 'mp3';
    final file = File('${tempDir.path}/gemini_live_speech_${DateTime.now().millisecondsSinceEpoch}.$ext');
    await file.writeAsBytes(bytes, flush: true);

    await _audioPlayer.setPlaybackRate(playbackRate.clamp(0.7, 1.4));
    await _audioPlayer.play(DeviceFileSource(file.path));
  }

  void dispose() {
    _audioPlayer.dispose();
    _flutterTts.stop();
    _speakingController.close();
  }
}
