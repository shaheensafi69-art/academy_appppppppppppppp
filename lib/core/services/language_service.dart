import 'package:flutter/material.dart';
import '../../l10n/generated/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AppLanguage {
  final String code;
  final String name;
  final String englishName;
  final String flag;
  final String countryCode;
  final bool isRtl;

  const AppLanguage({
    required this.code,
    required this.name,
    required this.englishName,
    required this.flag,
    required this.countryCode,
    required this.isRtl,
  });
}

class LanguageService {
  LanguageService._internal();
  static final LanguageService instance = LanguageService._internal();

  static const String _prefKey = 'user_selected_language';

  // English-only single-language mode
  static const List<AppLanguage> supportedLanguages = [
    AppLanguage(
      code: 'en',
      name: 'English',
      englishName: 'English',
      flag: '🇬🇧',
      countryCode: 'GB',
      isRtl: false,
    ),
  ];

  final ValueNotifier<Locale> localeNotifier = ValueNotifier<Locale>(const Locale('en'));

  Locale get currentLocale => const Locale('en');
  String get currentLanguageCode => 'en';

  bool get isCurrentRtl => false;

  static bool isRtl(String code) => false;

  AppLanguage get currentLanguage => supportedLanguages.first;

  /// Initialize language service locked to English
  Future<void> init() async {
    localeNotifier.value = const Locale('en');
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_prefKey, 'en');
    } catch (e) {
      debugPrint('LanguageService init warning: $e');
    }
  }

  /// Language switching is disabled; app is strictly English-only
  Future<void> changeLanguage(String code) async {
    localeNotifier.value = const Locale('en');
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_prefKey, 'en');
    } catch (_) {}
    try {
      final currentUser = Supabase.instance.client.auth.currentUser;
      if (currentUser != null) {
        await Supabase.instance.client
            .from('profiles')
            .update({'preferred_language': 'en'})
            .eq('id', currentUser.id);
      }
    } catch (_) {}
  }

  /// Extracts clean English text from bilingual DB strings (e.g. "صنف زنده (Live VIP)")
  static String sanitizeEnglish(String raw, {String fallback = ''}) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return fallback;

    final hasNonLatin = RegExp(r'[\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF]').hasMatch(trimmed);
    if (!hasNonLatin) return trimmed;

    // Prefer parenthetical English subtitle if present, e.g. "Persian (Live VIP Trading Room)"
    final parenMatches = RegExp(r'\(([A-Za-z0-9\s\-&/+.,:]+)\)').allMatches(trimmed);
    for (final m in parenMatches) {
      final candidate = m.group(1)?.trim() ?? '';
      if (candidate.length >= 3) return candidate;
    }

    // Otherwise strip Arabic/Persian script and extra punctuation
    final cleaned = trimmed
        .replaceAll(RegExp(r'[\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF،؛؟]+'), ' ')
        .replaceAll(RegExp(r'\s*[()\[\]|•\-–—]+\s*$'), '')
        .replaceAll(RegExp(r'^\s*[()\[\]|•\-–—]+\s*'), '')
        .replaceAll(RegExp(r'\s{2,}'), ' ')
        .trim();

    return cleaned.isEmpty ? fallback : cleaned;
  }

  /// Normalizes bilingual/Persian weekday lists into clean English weekday names
  static String normalizeWeekdays(String raw) {
    if (raw.trim().isEmpty) return '';
    const dayMap = <String, String>{
      'شنبه': 'Saturday',
      'یکشنبه': 'Sunday',
      'یک‌شنبه': 'Sunday',
      'دوشنبه': 'Monday',
      'سه‌شنبه': 'Tuesday',
      'سه شنبه': 'Tuesday',
      'چهارشنبه': 'Wednesday',
      'پنجشنبه': 'Thursday',
      'پنج‌شنبه': 'Thursday',
      'پنج شنبه': 'Thursday',
      'جمعه': 'Friday',
    };

    var normalized = raw;
    dayMap.forEach((fa, en) {
      normalized = normalized.replaceAll(fa, en);
    });
    normalized = normalized
        .replaceAll('،', ',')
        .replaceAll(RegExp(r'[\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF]+'), '')
        .trim();

    // Deduplicate days while preserving order
    final parts = normalized
        .split(RegExp(r'[,•|]+'))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
    final seen = <String>{};
    final unique = <String>[];
    for (final p in parts) {
      if (seen.add(p.toLowerCase())) {
        unique.add(p);
      }
    }
    return unique.join(', ');
  }
}

/// Convenience extension for localization and directionality
extension LocalizedContext on BuildContext {
  AppLocalizations get l10n {
    return AppLocalizations.of(this) ??
        (throw StateError('AppLocalizations not found in context'));
  }

  bool get isRtl => false;
}
