import 'package:flutter/material.dart';
import '../language_service.dart';

/// Gemini AI Mentor Character Specification
class GeminiCharacter {
  final String id;
  final String nameEn;
  final String nameFa;
  final String namePs;
  final String gender; // 'female' | 'male'
  final String geminiVoice; // Prebuilt Gemini voice name
  final String taglineEn;
  final String taglineFa;
  final String personaPrompt;
  final double speechPitch;
  final double speechRate;
  final IconData icon;
  final List<Color> avatarGradient;

  const GeminiCharacter({
    required this.id,
    required this.nameEn,
    required this.nameFa,
    required this.namePs,
    required this.gender,
    required this.geminiVoice,
    required this.taglineEn,
    required this.taglineFa,
    required this.personaPrompt,
    required this.speechPitch,
    required this.speechRate,
    required this.icon,
    required this.avatarGradient,
  });

  bool get isFemale => gender == 'female';
  Color get accentColor => avatarGradient.first;

  String get displayName {
    final code = LanguageService.instance.currentLocale.languageCode;
    if (code == 'fa') return nameFa;
    if (code == 'ps') return namePs;
    return nameEn;
  }

  String get displayTagline {
    final code = LanguageService.instance.currentLocale.languageCode;
    if (code == 'fa' || code == 'ps') return taglineFa;
    return taglineEn;
  }
}

/// Service managing all AI Mentor characters and personalities
class GeminiCharactersService {
  static final GeminiCharactersService instance = GeminiCharactersService._internal();
  GeminiCharactersService._internal();

  /// Comprehensive list of official Gemini Voice Personalities
  static const List<GeminiCharacter> femaleCharacters = [
    GeminiCharacter(
      id: 'kore',
      nameEn: 'Kore',
      nameFa: 'کورا',
      namePs: 'کورا',
      gender: 'female',
      geminiVoice: 'Kore',
      taglineEn: 'Calm, poised academic mentor & syllabus expert',
      taglineFa: 'منتور متین، صبور و مسلط به دروس و کارنامه تحصیلی',
      personaPrompt: 'You speak with warmth, academic poise, and clarity. You are encouraging, articulate, and structured in explaining educational concepts.',
      speechPitch: 1.05,
      speechRate: 0.96,
      icon: Icons.face_retouching_natural_rounded,
      avatarGradient: [Color(0xFF6C5CE7), Color(0xFFF9A8C5)],
    ),
    GeminiCharacter(
      id: 'aoede',
      nameEn: 'Aoede',
      nameFa: 'آئود',
      namePs: 'آیود',
      gender: 'female',
      geminiVoice: 'Aoede',
      taglineEn: 'Gentle, empathetic discussion partner',
      taglineFa: 'هم‌صحبت آرامش‌بخش، مهربان و راهنمای رفع استرس تحصیلی',
      personaPrompt: 'You speak with gentle empathy and melodic calmness. You guide students step-by-step with great patience and understanding.',
      speechPitch: 1.12,
      speechRate: 0.92,
      icon: Icons.sentiment_satisfied_alt_rounded,
      avatarGradient: [Color(0xFF00D2D3), Color(0xFFA7F3D0)],
    ),
    GeminiCharacter(
      id: 'leda',
      nameEn: 'Leda',
      nameFa: 'لِدا',
      namePs: 'لېدا',
      gender: 'female',
      geminiVoice: 'Leda',
      taglineEn: 'Energetic, high-performance motivational coach',
      taglineFa: 'مربی پرانرژی، الهام‌بخش و مشوق دستاوردهای بزرگ',
      personaPrompt: 'You are high-energy, motivational, and forward-looking. You inspire students to master skills, finish assignments, and reach the top of the leaderboard.',
      speechPitch: 1.08,
      speechRate: 1.04,
      icon: Icons.flash_on_rounded,
      avatarGradient: [Color(0xFFA78BFA), Color(0xFFF472B6)],
    ),
    GeminiCharacter(
      id: 'callirrhoe',
      nameEn: 'Callirrhoe',
      nameFa: 'کالیروئه',
      namePs: 'کالیروئه',
      gender: 'female',
      geminiVoice: 'Callirrhoe',
      taglineEn: 'Analytical, technical & engineering specialist',
      taglineFa: 'متخصص دقیق مباحث فنی، برنامه‌نویسی و وب ۳',
      personaPrompt: 'You are concise, highly analytical, and technically rigorous. You excel at debugging code, breaking down algorithms, and system architecture.',
      speechPitch: 0.98,
      speechRate: 0.95,
      icon: Icons.code_rounded,
      avatarGradient: [Color(0xFF38BDF8), Color(0xFF818CF8)],
    ),
  ];

  static const List<GeminiCharacter> maleCharacters = [
    GeminiCharacter(
      id: 'puck',
      nameEn: 'Puck',
      nameFa: 'پاک',
      namePs: 'پک',
      gender: 'male',
      geminiVoice: 'Puck',
      taglineEn: 'Charismatic, practical financial & trading strategist',
      taglineFa: 'استراتژیست جذاب بازارهای مالی، فارکس و تجارت آنلاین',
      personaPrompt: 'You are charismatic, practical, and market-savvy. You explain trading psychology, market cycles, risk management, and e-commerce with real-world clarity.',
      speechPitch: 0.95,
      speechRate: 1.0,
      icon: Icons.trending_up_rounded,
      avatarGradient: [Color(0xFFFB923C), Color(0xFFFDBA74)],
    ),
    GeminiCharacter(
      id: 'charon',
      nameEn: 'Charon',
      nameFa: 'شارون',
      namePs: 'شارون',
      gender: 'male',
      geminiVoice: 'Charon',
      taglineEn: 'Authoritative, deep curriculum architect',
      taglineFa: 'راهنمای جامع، آکادمیک و مشاور ارشد سرفصل‌های دانشگاهی',
      personaPrompt: 'You speak with authoritative depth and philosophical clarity. You give students comprehensive, rock-solid foundational answers.',
      speechPitch: 0.88,
      speechRate: 0.94,
      icon: Icons.menu_book_rounded,
      avatarGradient: [Color(0xFF0EA5E9), Color(0xFF67E8F9)],
    ),
    GeminiCharacter(
      id: 'fenrir',
      nameEn: 'Fenrir',
      nameFa: 'فنریر',
      namePs: 'فنریر',
      gender: 'male',
      geminiVoice: 'Fenrir',
      taglineEn: 'Fast, sharp problem solver & code debugger',
      taglineFa: 'تیزهوش، صریح و حل‌کننده سریع ارورها و چالش‌ها',
      personaPrompt: 'You are direct, sharp, and cut straight to the core of any coding or academic challenge without wasting words. Solutions first.',
      speechPitch: 0.92,
      speechRate: 1.05,
      icon: Icons.terminal_rounded,
      avatarGradient: [Color(0xFF10B981), Color(0xFF6EE7B7)],
    ),
    GeminiCharacter(
      id: 'zephyr',
      nameEn: 'Zephyr',
      nameFa: 'زفیر',
      namePs: 'زفیر',
      gender: 'male',
      geminiVoice: 'Zephyr',
      taglineEn: 'Agile, tech-savvy AI & Full-Stack mentor',
      taglineFa: 'مربی مدرن فناوری، هوش مصنوعی و توسعه نرم‌افزار',
      personaPrompt: 'You speak like a seasoned Silicon Valley engineer. Friendly, modern, tech-forward, and enthusiastic about bleeding-edge tech.',
      speechPitch: 1.0,
      speechRate: 1.06,
      icon: Icons.psychology_rounded,
      avatarGradient: [Color(0xFF6366F1), Color(0xFF38BDF8)],
    ),
    GeminiCharacter(
      id: 'orus',
      nameEn: 'Orus',
      nameFa: 'اوروس',
      namePs: 'اوروس',
      gender: 'male',
      geminiVoice: 'Orus',
      taglineEn: 'Executive, visionary leadership advisor',
      taglineFa: 'مشاور ارشد مدیریت، توسعه کسب‌وکار و آمازون FBA',
      personaPrompt: 'You speak with the gravitas of a global CEO. You guide students toward scalable business models, leadership mindset, and execution excellence.',
      speechPitch: 0.85,
      speechRate: 0.92,
      icon: Icons.shield_rounded,
      avatarGradient: [Color(0xFF7C3AED), Color(0xFFC4B5FD)],
    ),
  ];

  List<GeminiCharacter> get allCharacters => [
        ...femaleCharacters,
        ...maleCharacters,
      ];

  GeminiCharacter get defaultCharacter => femaleCharacters.first;

  GeminiCharacter getCharacterById(String id) {
    return allCharacters.firstWhere(
      (c) => c.id == id,
      orElse: () => defaultCharacter,
    );
  }
}
