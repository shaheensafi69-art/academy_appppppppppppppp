import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'gemini_characters_service.dart';
import 'gemini_intent_resolver.dart';
import 'gemini_voice_service.dart';

/// Real-time high-speed ChatGPT & Gemini Live style orchestrator
/// Uses Gemini 3.8 Flash Interactions API and grounded academic fallback
class GeminiLiveChatService {
  static final GeminiLiveChatService instance = GeminiLiveChatService._internal();
  GeminiLiveChatService._internal() {
    _loadCustomApiKey();
  }

  final SupabaseClient _supabase = Supabase.instance.client;
  final GeminiIntentResolver _intentResolver = GeminiIntentResolver.instance;
  final GeminiVoiceService _voiceService = GeminiVoiceService.instance;

  String? _customApiKey;

  Future<void> _loadCustomApiKey() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _customApiKey = prefs.getString('custom_gemini_api_key')?.trim();
    } catch (_) {}
  }

  Future<void> setCustomApiKey(String key) async {
    _customApiKey = key.trim();
    await _voiceService.setCustomApiKey(key);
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

  /// Send prompt and get instant response with character persona and course grounding
  Future<String> sendPrompt({
    required String studentId,
    required String prompt,
    required GeminiCharacter character,
    List<Map<String, String>> conversationHistory = const [],
    String langCode = 'en',
    bool isVoiceMode = false,
  }) async {
    final key = _apiKey;

    // 1. Resolve student academic status in parallel
    final context = await _intentResolver.fetchContext(studentId);
    final systemInstruction = _intentResolver.buildSystemInstruction(context, character);

    String aiText = "";

    // 2. Try official Interactions API (gemini-3.8-flash) as documented in ai_doc.txt
    if (key.isNotEmpty) {
      aiText = await _tryInteractionsApi(
        key: key,
        prompt: prompt,
        systemInstruction: systemInstruction,
        conversationHistory: conversationHistory,
        isVoiceMode: isVoiceMode,
      );

      // If Interactions API failed, try generateContent endpoints
      if (aiText.isEmpty) {
        aiText = await _tryGenerateContentApi(
          key: key,
          prompt: prompt,
          systemInstruction: systemInstruction,
          conversationHistory: conversationHistory,
          isVoiceMode: isVoiceMode,
        );
      }
    }

    // 3. High-quality Grounded Academic Fallback if Gemini quota is 402/429 or offline
    if (aiText.isEmpty) {
      debugPrint("GeminiLiveChatService: Serving intelligent grounded course response.");
      aiText = _intentResolver.generateGroundedFallbackResponse(
        prompt: prompt,
        ctx: context,
        character: character,
        langCode: langCode,
      );
    }

    // 4. Record to ai_chat_history in Supabase asynchronously
    try {
      _supabase.from("ai_chat_history").insert({
        'student_id': studentId,
        'user_prompt': prompt,
        'ai_response': aiText,
      }).then((_) {}).catchError((err) {
        debugPrint("Supabase ai_chat_history insert: $err");
      });
    } catch (_) {}

    // 5. If voice mode, trigger vocalization immediately
    if (isVoiceMode) {
      _voiceService.speak(
        text: aiText,
        character: character,
        preferredLangCode: langCode,
      );
    }

    return aiText;
  }

  /// Official Interactions API from ai_doc.txt
  Future<String> _tryInteractionsApi({
    required String key,
    required String prompt,
    required String systemInstruction,
    required List<Map<String, String>> conversationHistory,
    required bool isVoiceMode,
  }) async {
    const url = "https://generativelanguage.googleapis.com/v1beta/interactions";

    final inputSteps = <Map<String, dynamic>>[];
    for (var msg in conversationHistory) {
      inputSteps.add({
        "type": msg['role'] == 'user' ? "user_input" : "model_output",
        "content": [
          {"type": "text", "text": msg['content']}
        ]
      });
    }

    inputSteps.add({
      "type": "user_input",
      "content": [
        {"type": "text", "text": prompt}
      ]
    });

    final models = ["gemini-3.8-flash", "gemini-3.5-flash"];

    for (final model in models) {
      try {
        final payload = jsonEncode({
          "model": model,
          "system_instruction": systemInstruction,
          "input": inputSteps,
          "generation_config": {
            "max_output_tokens": isVoiceMode ? 400 : 1500,
          }
        });

        final res = await http.post(
          Uri.parse(url),
          headers: {
            "Content-Type": "application/json",
            "x-goog-api-key": key,
          },
          body: payload,
        ).timeout(const Duration(seconds: 10));

        if (res.statusCode == 200) {
          final data = jsonDecode(res.body);
          final steps = data['steps'] as List?;
          if (steps != null && steps.isNotEmpty) {
            for (final step in steps.reversed) {
              final contentList = step['content'] as List?;
              if (contentList != null) {
                for (final item in contentList) {
                  if (item['type'] == 'text' && item['text'] != null) {
                    final text = item['text'].toString().trim();
                    if (text.isNotEmpty) return text;
                  }
                }
              }
            }
          }
        }
      } catch (e) {
        debugPrint("Gemini Interactions API ($model) note: $e");
      }
    }
    return "";
  }

  /// GenerateContent API fallback
  Future<String> _tryGenerateContentApi({
    required String key,
    required String prompt,
    required String systemInstruction,
    required List<Map<String, String>> conversationHistory,
    required bool isVoiceMode,
  }) async {
    final List<Map<String, dynamic>> contents = [];

    for (var msg in conversationHistory) {
      contents.add({
        "role": msg['role'] == 'user' ? 'user' : 'model',
        "parts": [
          {"text": msg['content']},
        ],
      });
    }

    contents.add({
      "role": "user",
      "parts": [
        {"text": prompt},
      ],
    });

    final requestPayload = jsonEncode({
      "systemInstruction": {
        "parts": [
          {"text": systemInstruction},
        ],
      },
      "contents": contents,
      "generationConfig": {
        "temperature": 0.65,
        "maxOutputTokens": isVoiceMode ? 400 : 1500,
      },
    });

    final models = [
      "https://generativelanguage.googleapis.com/v1beta/models/gemini-3.8-flash:generateContent?key=$key",
      "https://generativelanguage.googleapis.com/v1beta/models/gemini-3.5-flash:generateContent?key=$key",
      "https://generativelanguage.googleapis.com/v1beta/models/gemini-flash-latest:generateContent?key=$key",
    ];

    for (var url in models) {
      try {
        final res = await http
            .post(
              Uri.parse(url),
              headers: {"Content-Type": "application/json"},
              body: requestPayload,
            )
            .timeout(const Duration(seconds: 10));

        if (res.statusCode == 200) {
          final data = jsonDecode(res.body);
          final candidates = data['candidates'] as List?;
          if (candidates != null && candidates.isNotEmpty) {
            final parts = candidates[0]['content']['parts'] as List?;
            if (parts != null && parts.isNotEmpty) {
              final text = (parts[0]['text'] ?? "").toString().trim();
              if (text.isNotEmpty) return text;
            }
          }
        }
      } catch (e) {
        debugPrint("Gemini generateContent note: $e");
      }
    }
    return "";
  }
}
