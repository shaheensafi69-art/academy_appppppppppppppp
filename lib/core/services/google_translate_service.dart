import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

/// High-performance Google Translate service with memory caching and paragraph chunking.
/// Translates dynamic content (blogs, scholarships) to any of the 19 supported languages in Safi Academy.
class GoogleTranslateService {
  GoogleTranslateService._internal();
  static final GoogleTranslateService instance = GoogleTranslateService._internal();

  final Map<String, String> _cache = {};

  /// Translates [text] to [targetLang] (e.g. 'fa', 'ps', 'ar', 'en', 'ru', 'tr', 'de', 'fr', 'es').
  Future<String> translate(
    String text, {
    required String targetLang,
    String sourceLang = 'auto',
  }) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return text;

    // Cache key
    final cacheKey = "${sourceLang}_${targetLang}_$trimmed";
    if (_cache.containsKey(cacheKey)) {
      return _cache[cacheKey]!;
    }

    // If source and target are the same language, no translation needed
    if (sourceLang.toLowerCase() == targetLang.toLowerCase() && targetLang != 'auto') {
      return text;
    }

    try {
      // For large texts (> 1200 chars), split by paragraphs to avoid URL length limit
      if (trimmed.length > 1200) {
        final paragraphs = trimmed.split('\n\n');
        final List<String> translatedParagraphs = [];
        for (final p in paragraphs) {
          if (p.trim().isEmpty) {
            translatedParagraphs.add('');
          } else {
            final t = await _translateChunk(p, targetLang, sourceLang);
            translatedParagraphs.add(t);
          }
        }
        final result = translatedParagraphs.join('\n\n');
        _cache[cacheKey] = result;
        return result;
      } else {
        final result = await _translateChunk(trimmed, targetLang, sourceLang);
        _cache[cacheKey] = result;
        return result;
      }
    } catch (e) {
      debugPrint('GoogleTranslateService error: $e');
      return text; // Graceful fallback to original
    }
  }

  Future<String> _translateChunk(String text, String targetLang, String sourceLang) async {
    final uri = Uri.parse(
      "https://clients5.google.com/translate_a/t?client=dict-chrome-ex&sl=$sourceLang&tl=$targetLang&q=${Uri.encodeComponent(text)}",
    );

    final response = await http.get(uri).timeout(const Duration(seconds: 8));
    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      if (decoded is List && decoded.isNotEmpty) {
        final firstItem = decoded[0];
        if (firstItem is List && firstItem.isNotEmpty) {
          return firstItem[0]?.toString() ?? text;
        } else if (firstItem is String) {
          return firstItem;
        }
      }
    }
    return text;
  }
}
