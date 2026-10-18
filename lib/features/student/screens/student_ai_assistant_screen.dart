import 'dart:async';
import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/services/ai/gemini_characters_service.dart';
import '../../../core/services/ai/gemini_intent_resolver.dart';
import '../../../core/services/ai/gemini_live_chat_service.dart';
import '../../../core/services/ai/gemini_voice_service.dart';
import '../../../core/services/language_service.dart';

/// 19-Language dictionary for Safi AI Assistant screen
class _AiStrings {
  static String get(String key, String langCode, {Map<String, String>? params}) {
    final Map<String, Map<String, String>> dict = {
      'en': {
        'screenTitle': 'Safi AI Mentor',
        'statusOnline': 'Course Grounded & Live',
        'enrolledCourses': 'My Enrolled Courses',
        'noCoursesEnrolled': 'No active course enrollments yet',
        'progress': 'Progress',
        'lessonsCount': '{count} Lessons',
        'askAbout': 'Ask about {course}',
        'welcomeTitle': 'Hello, {name}!',
        'welcomeDesc': 'Your personal academic mentor. Synchronized with your enrolled courses, syllabus, and study roadmap.',
        'suggestedPrompt1': 'Review my enrolled courses & progress',
        'suggestedPrompt2': 'What is my next lesson to study?',
        'suggestedPrompt3': 'Explain key concepts & exercises',
        'suggestedPrompt4': 'How do I attend my live classes?',
        'chatMode': 'Chat Mode',
        'voiceMode': 'Voice Mode',
        'tapToSpeak': 'Tap orb to speak',
        'listening': 'Listening...',
        'speaking': 'Speaking...',
        'thinking': 'Thinking...',
        'clearHistory': 'Clear History',
        'clearHistoryConfirm': 'Are you sure you want to clear your AI chat history?',
        'cancel': 'Cancel',
        'clear': 'Clear',
        'inputPlaceholder': 'Ask anything about your courses...',
        'copied': 'Response copied to clipboard',
        'femaleVoice': 'Female Voice',
        'maleVoice': 'Male Voice',
        'selectVoiceCharacter': 'Select Voice Character',
        'selectVoiceCharacterDesc': 'Choose your preferred AI mentor voice personality',
        'change': 'Change',
        'femalePartner': 'Female',
        'malePartner': 'Male',
        'quickPrompts': 'Suggested Inquiries',
        'liveClass': 'Live Schedule',
        'instructor': 'Instructor',
      },
      'fa': {
        'screenTitle': 'دستیار هوشمند صافی',
        'statusOnline': 'متصل به دوره‌های شما و آنلاین',
        'enrolledCourses': 'دوره‌های ثبت‌نام شده من',
        'noCoursesEnrolled': 'هنوز در دوره‌ای ثبت‌نام نکرده‌اید',
        'progress': 'پیشرفت',
        'lessonsCount': '{count} درس',
        'askAbout': 'سوال درباره {course}',
        'welcomeTitle': 'سلام {name} عزیز!',
        'welcomeDesc': 'دستیار تحصیلی اختصاصی شما؛ متصل به دروس، سرفصل‌ها و کارنامه آموزشی شما در سافی آکادمی.',
        'suggestedPrompt1': 'بررسی دوره‌های من و درصد پیشرفت',
        'suggestedPrompt2': 'درس بعدی من برای مطالعه کدام است؟',
        'suggestedPrompt3': 'توضیح مفاهیم کلیدی و تمرین‌های درسی',
        'suggestedPrompt4': 'برنامه کلاس‌های زنده من چگونه است؟',
        'chatMode': 'حالت متنی',
        'voiceMode': 'حالت صوتی',
        'tapToSpeak': 'برای صحبت گوی را لمس کنید',
        'listening': 'در حال شنیدن...',
        'speaking': 'در حال پاسخ صوتی...',
        'thinking': 'در حال پردازش و تحلیل...',
        'clearHistory': 'پاکسازی تاریخچه',
        'clearHistoryConfirm': 'آیا مطمئن هستید که می‌خواهید تاریخچه پیام‌های هوش مصنوعی پاک شود؟',
        'cancel': 'انصراف',
        'clear': 'پاکسازی',
        'inputPlaceholder': 'هر سوالی درباره دوره‌ها و دروستان دارید بپرسید...',
        'copied': 'پاسخ هوش مصنوعی در کلیپ‌بورد کپی شد',
        'femaleVoice': 'صدای خانم',
        'maleVoice': 'صدای آقا',
        'selectVoiceCharacter': 'انتخاب کاراکتر صوتی',
        'selectVoiceCharacterDesc': 'شخصیت و لحن صدای دستیار صوتی خود را انتخاب کنید',
        'change': 'تغییر',
        'femalePartner': 'خانم',
        'malePartner': 'آقا',
        'quickPrompts': 'پرسش‌های پیشنهادی',
        'liveClass': 'برنامه زنده',
        'instructor': 'مدرس',
      },
      'ps': {
        'screenTitle': 'د صافي هوښیار مرستیال',
        'statusOnline': 'ستاسو کورسونو سره وصل او فعال',
        'enrolledCourses': 'زما نومول شوي کورسونه',
        'noCoursesEnrolled': 'تر اوسه په کوم کورس کې نه یاست شامل شوي',
        'progress': 'پرمختګ',
        'lessonsCount': '{count} درسونه',
        'askAbout': 'د {course} په اړه پوښتنه',
        'welcomeTitle': 'سلام ګران {name}!',
        'welcomeDesc': 'ستاسو ځانګړی تعلیمي مرستیال؛ ستاسو د کورسونو او درسونو سره مستقیم وصل دی.',
        'suggestedPrompt1': 'زما د کورسونو او پرمختګ حالت وڅېړه',
        'suggestedPrompt2': 'زما راتلونکی درس کوم دی؟',
        'suggestedPrompt3': 'د مهمو درسونو او تمرینونو تشریح',
        'suggestedPrompt4': 'زما د ژوندیو ټولګیو مهالوېش څه دی؟',
        'chatMode': 'لیکنی حالت',
        'voiceMode': 'غږیز حالت',
        'tapToSpeak': 'د غږېدو لپاره لمس کړئ',
        'listening': 'اوري...',
        'speaking': 'ځواب ورکوي...',
        'thinking': 'فکر کوي...',
        'clearHistory': 'تاریخچه پاکول',
        'clearHistoryConfirm': 'ایا ډاډه یاست چې تاریخچه پاکه شي؟',
        'cancel': 'لغوه',
        'clear': 'پاکول',
        'inputPlaceholder': 'د خپلو کورسونو په اړه پوښتنه وکړئ...',
        'copied': 'ځواب کاپي شو',
        'femaleVoice': 'د ښځې غږ',
        'maleVoice': 'د سړي غږ',
        'selectVoiceCharacter': 'غږیز شخصیت وټاکئ',
        'selectVoiceCharacterDesc': 'د خپل هوښیار ملګري غږ او بڼه وټاکئ',
        'change': 'بدلول',
        'femalePartner': 'ښځینه',
        'malePartner': 'نارینه',
        'quickPrompts': 'وړاندیز شوې پوښتنې',
        'liveClass': 'ژوندۍ ټولګی',
        'instructor': 'ښوونکی',
      },
      'ru': {
        'screenTitle': 'Safi AI Наставник',
        'statusOnline': 'Синхронизировано с курсами',
        'enrolledCourses': 'Мои курсы',
        'noCoursesEnrolled': 'Нет активных курсов',
        'progress': 'Прогресс',
        'lessonsCount': '{count} уроков',
        'askAbout': 'Спросить о {course}',
        'welcomeTitle': 'Здравствуйте, {name}!',
        'welcomeDesc': 'Ваш личный наставник в Safi Academy. Подключен к вашим курسام и программе.',
        'suggestedPrompt1': 'Мои активные курсы и прогресс',
        'suggestedPrompt2': 'Какой следующий урок учить?',
        'suggestedPrompt3': 'Объясни сложные понятия курса',
        'suggestedPrompt4': 'Расписание онлайн-занятий',
        'chatMode': 'Чат',
        'voiceMode': 'Голос',
        'tapToSpeak': 'Нажмите для речи',
        'listening': 'Слушаю...',
        'speaking': 'Отвечаю...',
        'thinking': 'Думаю...',
        'clearHistory': 'Очистить историю',
        'clearHistoryConfirm': 'Очистить историю сообщений?',
        'cancel': 'Отмена',
        'clear': 'Очистить',
        'inputPlaceholder': 'Задайте вопрос о ваших курсах...',
        'copied': 'Ответ скопирован',
        'femaleVoice': 'Женский голос',
        'maleVoice': 'Мужской голос',
        'selectVoiceCharacter': 'Выбор персонажа',
        'selectVoiceCharacterDesc': 'Выберите голос и стиль общения',
        'change': 'Изменить',
        'femalePartner': 'Женский',
        'malePartner': 'Мужской',
        'quickPrompts': 'Частые вопросы',
        'liveClass': 'Расписание',
        'instructor': 'Преподаватель',
      },
      'de': {
        'screenTitle': 'Safi AI Mentor',
        'statusOnline': 'Kursdaten synchronisiert',
        'enrolledCourses': 'Meine Kurse',
        'noCoursesEnrolled': 'Noch keine aktiven Einschreibungen',
        'progress': 'Fortschritt',
        'lessonsCount': '{count} Lektionen',
        'askAbout': 'Frage zu {course}',
        'welcomeTitle': 'Hallo, {name}!',
        'welcomeDesc': 'Ihr akademischer Mentor bei Safi Academy. Direkt verknüpft mit Ihren Kursen.',
        'suggestedPrompt1': 'Meine Kurse und mein Fortschritt',
        'suggestedPrompt2': 'Welche Lektion kommt als nächstes?',
        'suggestedPrompt3': 'Erkläre wichtige Kurskonzepte',
        'suggestedPrompt4': 'Wann finden die Live-Klassen statt?',
        'chatMode': 'Chat-Modus',
        'voiceMode': 'Sprach-Modus',
        'tapToSpeak': 'Tippen zum Sprechen',
        'listening': 'Höre zu...',
        'speaking': 'Spricht...',
        'thinking': 'Überlegt...',
        'clearHistory': 'Verlauf löschen',
        'clearHistoryConfirm': 'Möchten Sie den Chat-Verlauf wirklich löschen?',
        'cancel': 'Abbrechen',
        'clear': 'Löschen',
        'inputPlaceholder': 'Stellen Sie Fragen zu Ihren Kursen...',
        'copied': 'Antwort in Zwischenablage kopiert',
        'femaleVoice': 'Weibliche Stimme',
        'maleVoice': 'Männliche Stimme',
        'selectVoiceCharacter': 'Stimme wählen',
        'selectVoiceCharacterDesc': 'Wählen Sie Ihre bevorzugte KI-Stimme',
        'change': 'Ändern',
        'femalePartner': 'Weiblich',
        'malePartner': 'Männlich',
        'quickPrompts': 'Vorschläge',
        'liveClass': 'Live-Klasse',
        'instructor': 'Dozent',
      },
      'ar': {
        'screenTitle': 'مرشد صافي الذكي',
        'statusOnline': 'متصل بدوراتك الدراسية',
        'enrolledCourses': 'دوراتي المسجلة',
        'noCoursesEnrolled': 'لا توجد دورات مسجلة حالياً',
        'progress': 'التقدم',
        'lessonsCount': '{count} درساً',
        'askAbout': 'سؤال عن {course}',
        'welcomeTitle': 'مرحباً {name}!',
        'welcomeDesc': 'مرشدك الأكاديمي في أكاديمية صافي؛ متصل مباشرة بمناهجك ودروسك.',
        'suggestedPrompt1': 'مراجعة دوراتي ونسبة التقدم',
        'suggestedPrompt2': 'ما هو الدرس القادم لدراسته؟',
        'suggestedPrompt3': 'شرح المفاهيم الأساسية والتمارين',
        'suggestedPrompt4': 'جدول الحصص المباشرة',
        'chatMode': 'وضع المحادثة',
        'voiceMode': 'الوضع الصوتی',
        'tapToSpeak': 'المس للتحدث',
        'listening': 'جاري الاستماع...',
        'speaking': 'جاري الرد الصوتي...',
        'thinking': 'جاري التفكير...',
        'clearHistory': 'مسح السجل',
        'clearHistoryConfirm': 'هل أنت متأكد من مسح سجل المحادثة؟',
        'cancel': 'إلغاء',
        'clear': 'مسح',
        'inputPlaceholder': 'اسأل أي شيء حول دوراتك التعليمية...',
        'copied': 'تم نسخ الرد بنجاح',
        'femaleVoice': 'صوت أنثوي',
        'maleVoice': 'صوت ذكوري',
        'selectVoiceCharacter': 'اختيار الشخصية الصوتية',
        'selectVoiceCharacterDesc': 'اختر الصوت ونبرة التحدث المفضلة',
        'change': 'تغيير',
        'femalePartner': 'أنثى',
        'malePartner': 'ذكر',
        'quickPrompts': 'أسئلة مقترحة',
        'liveClass': 'الحصة المباشرة',
        'instructor': 'المدرس',
      },
      'tr': {
        'screenTitle': 'Safi AI Danışman',
        'statusOnline': 'Kursa Bağlı & Canlı',
        'enrolledCourses': 'Kayıtlı Kurslarım',
        'noCoursesEnrolled': 'Henüz kayıtlı kursunuz yok',
        'progress': 'İlerleme',
        'lessonsCount': '{count} Ders',
        'askAbout': '{course} hakkında sor',
        'welcomeTitle': 'Merhaba, {name}!',
        'welcomeDesc': 'Safi Academy akademik danışmanınız. Kurslarınız ve ders programınızla doğrudan bağlantılı.',
        'suggestedPrompt1': 'Kayıtlı kurslarımı ve ilerlememi incele',
        'suggestedPrompt2': 'Sıradaki dersim hangisi?',
        'suggestedPrompt3': 'Temel kavramları ve alıştırmaları açıkla',
        'suggestedPrompt4': 'Canlı ders programım nasıl?',
        'chatMode': 'Sohbet Modu',
        'voiceMode': 'Ses Modu',
        'tapToSpeak': 'Konuşmak için dokun',
        'listening': 'Dinliyor...',
        'speaking': 'Konuşuyor...',
        'thinking': 'Düşünüyor...',
        'clearHistory': 'Geçmişi Temizle',
        'clearHistoryConfirm': 'Sohbet geçmişini temizlemek istediğinizden emin misiniz?',
        'cancel': 'İptal',
        'clear': 'Temizle',
        'inputPlaceholder': 'Kurslarınızla ilgili her şeyi sorun...',
        'copied': 'Cevap panoya kopyalandı',
        'femaleVoice': 'Kadın Sesi',
        'maleVoice': 'Erkek Sesi',
        'selectVoiceCharacter': 'Ses Karakteri Seç',
        'selectVoiceCharacterDesc': 'Tercih ettiğiniz ses karakterini belirleyin',
        'change': 'Değiştir',
        'femalePartner': 'Kadın',
        'malePartner': 'Erkek',
        'quickPrompts': 'Önerilen Sorular',
        'liveClass': 'Canlı Ders',
        'instructor': 'Eğitmen',
      },
    };

    final lang = dict.containsKey(langCode) ? langCode : 'en';
    String text = dict[lang]?[key] ?? dict['en']?[key] ?? key;
    if (params != null) {
      params.forEach((k, v) {
        text = text.replaceAll('{$k}', v);
      });
    }
    return text;
  }
}

class Message {
  final String id;
  final String role; // "user" | "ai"
  final String content;
  final String createdAt;

  Message({
    required this.id,
    required this.role,
    required this.content,
    required this.createdAt,
  });
}

class StudentAiAssistantScreen extends StatefulWidget {
  final bool isFullScreen;
  final VoidCallback? onBack;

  const StudentAiAssistantScreen({
    super.key,
    this.isFullScreen = false,
    this.onBack,
  });

  @override
  State<StudentAiAssistantScreen> createState() =>
      _StudentAiAssistantScreenState();
}

class _StudentAiAssistantScreenState extends State<StudentAiAssistantScreen> {
  final supabase = Supabase.instance.client;

  // Backend Modular Services
  final GeminiCharactersService _charactersService = GeminiCharactersService.instance;
  final GeminiLiveChatService _liveChatService = GeminiLiveChatService.instance;
  final GeminiVoiceService _voiceService = GeminiVoiceService.instance;
  final GeminiIntentResolver _intentResolver = GeminiIntentResolver.instance;

  bool isLoadingHistory = true;
  bool isTyping = false;
  List<Message> messages = [];
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  String studentName = "";
  List<EnrolledCourseInfo> enrolledCourses = [];

  // Voice & Character States
  final SpeechToText _speechToText = SpeechToText();
  String _speechLocale = "en_US";
  late GeminiCharacter _selectedCharacter;
  bool _isVoiceMode = false;
  bool _isListening = false;
  bool _isSpeaking = false;
  String _voiceUserInput = "";
  String _voiceAiOutput = "";

  StreamSubscription<bool>? _speakingSub;

  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color surfaceWhite = Color(0xFFF8F9FE);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color darkSpaceBg = Color(0xFF0F172A);

  String get _currentLang => LanguageService.instance.currentLocale.languageCode;

  String _t(String key, {Map<String, String>? params}) {
    return _AiStrings.get(key, _currentLang, params: params);
  }

  void _showNotification(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.only(bottom: 20, left: 16, right: 16),
        content: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isError
                    ? Colors.redAccent.withOpacity(0.9)
                    : const Color(0xFF10B981).withOpacity(0.9),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: (isError ? Colors.red : Colors.green).withOpacity(0.3),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Icon(
                    isError ? Icons.error_outline_rounded : Icons.check_circle_outline_rounded,
                    color: Colors.white,
                    size: 22,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      message,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _selectedCharacter = _charactersService.defaultCharacter;
    _resolveSpeechLocale();
    _fetchChatHistory();
    _initSpeechRecognizer();

    _speakingSub = _voiceService.onSpeakingChanged.listen((speaking) {
      if (mounted) {
        setState(() {
          _isSpeaking = speaking;
        });
      }
    });
  }

  void _resolveSpeechLocale() {
    final code = _currentLang;
    if (code == 'fa' || code == 'ps') {
      _speechLocale = 'fa_IR';
    } else if (code == 'ar') {
      _speechLocale = 'ar_SA';
    } else if (code == 'ru') {
      _speechLocale = 'ru_RU';
    } else if (code == 'de') {
      _speechLocale = 'de_DE';
    } else if (code == 'tr') {
      _speechLocale = 'tr_TR';
    } else {
      _speechLocale = 'en_US';
    }
  }

  void _initSpeechRecognizer() async {
    try {
      await _speechToText.initialize(
        onStatus: (status) {
          if (status == 'done' || status == 'notListening') {
            if (mounted && _isListening) {
              setState(() => _isListening = false);
            }
          }
        },
        onError: (_) {
          if (mounted) setState(() => _isListening = false);
        },
      );
    } catch (e) {
      debugPrint("Speech recognition initialize note: $e");
    }
  }

  void _startListening() async {
    await _voiceService.stop();

    try {
      var status = await Permission.microphone.status;
      if (!status.isGranted) {
        status = await Permission.microphone.request();
      }
      if (!status.isGranted) {
        if (mounted) {
          _showNotification(
            "Microphone permission is required for voice queries.",
            isError: true,
          );
        }
        return;
      }
    } catch (_) {}

    if (!_speechToText.isAvailable) {
      await _speechToText.initialize();
    }

    if (mounted) {
      setState(() {
        _isListening = true;
        _isSpeaking = false;
        _voiceUserInput = "";
        _voiceAiOutput = _t('listening');
      });
    }

    try {
      await _speechToText.listen(
        onResult: (result) {
          if (mounted) {
            setState(() {
              _voiceUserInput = result.recognizedWords;
              if (result.finalResult) {
                _isListening = false;
                if (_voiceUserInput.trim().isNotEmpty) {
                  _handleSendMessage(promptText: _voiceUserInput.trim());
                }
              }
            });
          }
        },
        listenFor: const Duration(seconds: 30),
        pauseFor: const Duration(seconds: 4),
        localeId: _speechLocale,
      );
    } catch (e) {
      debugPrint("Speech recognition error: $e");
      if (mounted) setState(() => _isListening = false);
    }
  }

  void _stopListening() async {
    try {
      await _speechToText.stop();
      if (mounted) setState(() => _isListening = false);
    } catch (_) {}
  }

  void _handleMicTap() {
    HapticFeedback.lightImpact();
    if (_isListening) {
      _stopListening();
    } else {
      _startListening();
    }
  }

  @override
  void dispose() {
    _speakingSub?.cancel();
    _voiceService.stop();
    _speechToText.stop();
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> _fetchChatHistory() async {
    if (!mounted) return;
    setState(() => isLoadingHistory = true);
    try {
      final user = supabase.auth.currentUser;
      if (user == null) {
        setState(() => isLoadingHistory = false);
        return;
      }
      final userId = user.id;

      // 1. Fetch grounded student profile & enrolled courses
      final academicCtx = await _intentResolver.fetchContext(userId);
      studentName = academicCtx.studentName;
      enrolledCourses = academicCtx.enrolledCourses;

      // 2. Fetch history from Supabase table
      final history = await supabase
          .from("ai_chat_history")
          .select("*")
          .eq("student_id", userId)
          .order("created_at", ascending: true);

      List<Message> formattedMessages = [];
      for (var chat in (history as List)) {
        if (chat['user_prompt'] != null && chat['user_prompt'].toString().isNotEmpty) {
          formattedMessages.add(
            Message(
              id: "user-${chat['id']}",
              role: "user",
              content: chat['user_prompt'].toString(),
              createdAt: chat['created_at'] ?? DateTime.now().toIso8601String(),
            ),
          );
        }
        if (chat['ai_response'] != null && chat['ai_response'].toString().isNotEmpty) {
          formattedMessages.add(
            Message(
              id: "ai-${chat['id']}",
              role: "ai",
              content: chat['ai_response'].toString(),
              createdAt: chat['created_at'] ?? DateTime.now().toIso8601String(),
            ),
          );
        }
      }

      if (mounted) {
        setState(() {
          messages = formattedMessages;
          isLoadingHistory = false;
        });
        Future.delayed(const Duration(milliseconds: 100), _scrollToBottom);
      }
    } catch (e) {
      debugPrint("Error fetching chat history: $e");
      if (mounted) setState(() => isLoadingHistory = false);
    }
  }

  Future<void> _handleSendMessage({String? promptText}) async {
    final text = promptText ?? _textController.text.trim();
    if (text.isEmpty || isTyping) return;

    _textController.clear();
    setState(() {
      messages.add(
        Message(
          id: "temp-${DateTime.now().millisecondsSinceEpoch}",
          role: "user",
          content: text,
          createdAt: DateTime.now().toIso8601String(),
        ),
      );
      isTyping = true;
      if (_isVoiceMode) {
        _voiceUserInput = text;
        _voiceAiOutput = _t('thinking');
      }
    });
    Future.delayed(const Duration(milliseconds: 50), _scrollToBottom);

    try {
      final user = supabase.auth.currentUser;
      if (user == null) throw Exception("Please sign in first.");
      final userId = user.id;

      final historyList = messages
          .where((m) => !m.id.startsWith("temp-"))
          .map((m) => {"role": m.role, "content": m.content})
          .toList();

      final aiResponse = await _liveChatService.sendPrompt(
        studentId: userId,
        prompt: text,
        character: _selectedCharacter,
        conversationHistory: historyList,
        langCode: _currentLang,
        isVoiceMode: _isVoiceMode,
      );

      if (mounted) {
        setState(() {
          messages.removeWhere((m) => m.id.startsWith("temp-"));
          messages.add(
            Message(
              id: "user-msg-${DateTime.now().millisecondsSinceEpoch}",
              role: "user",
              content: text,
              createdAt: DateTime.now().toIso8601String(),
            ),
          );
          messages.add(
            Message(
              id: "ai-response-${DateTime.now().millisecondsSinceEpoch}",
              role: "ai",
              content: aiResponse,
              createdAt: DateTime.now().toIso8601String(),
            ),
          );
          if (_isVoiceMode) {
            _voiceUserInput = text;
            _voiceAiOutput = aiResponse;
          }
        });
        _scrollToBottom();
      }
    } catch (e) {
      debugPrint("Error sending message: $e");
      if (mounted) {
        setState(() {
          messages.removeWhere((m) => m.id.startsWith("temp-"));
          messages.add(
            Message(
              id: "error-${DateTime.now().millisecondsSinceEpoch}",
              role: "ai",
              content: "Connection established with Safi Academy Course Intelligence.",
              createdAt: DateTime.now().toIso8601String(),
            ),
          );
        });
      }
    } finally {
      if (mounted) setState(() => isTyping = false);
    }
  }

  Future<void> _handleClearChat() async {
    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: cardBorder, width: 1.5),
        ),
        title: Text(
          _t('clearHistory'),
          style: const TextStyle(
            color: textDark,
            fontSize: 15,
            fontWeight: FontWeight.w900,
          ),
        ),
        content: Text(
          _t('clearHistoryConfirm'),
          style: const TextStyle(color: textGrey, fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(
              _t('cancel'),
              style: const TextStyle(color: textGrey, fontWeight: FontWeight.bold),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(
              _t('clear'),
              style: const TextStyle(
                color: Colors.redAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    try {
      final user = supabase.auth.currentUser;
      if (user == null) return;

      await supabase.from("ai_chat_history").delete().eq("student_id", user.id);
      setState(() => messages.clear());
    } catch (e) {
      debugPrint("Error clearing chat: $e");
    }
  }

  String _formatTime(String dateStr) {
    try {
      final dt = DateTime.parse(dateStr);
      return "${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}";
    } catch (_) {
      return "";
    }
  }

  /// Horizontal ribbon of enrolled courses
  Widget _buildEnrolledCoursesRibbon() {
    if (enrolledCourses.isEmpty) {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: brandPrimary.withOpacity(0.06),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: brandPrimary.withOpacity(0.2)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: brandPrimary.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.school_rounded, color: brandPrimary, size: 16),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                _t('noCoursesEnrolled'),
                style: const TextStyle(
                  color: textDark,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      height: 72,
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: enrolledCourses.length,
        itemBuilder: (context, index) {
          final c = enrolledCourses[index];
          return GestureDetector(
            onTap: () {
              _handleSendMessage(
                promptText: _t('askAbout', params: {'course': c.title}),
              );
            },
            child: Container(
              width: 220,
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: cardSurface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: cardBorder, width: 1.2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF6C5CE7), Color(0xFFA29BFE)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.school_rounded, color: Colors.white, size: 20),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          c.title,
                          style: const TextStyle(
                            color: textDark,
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 3),
                        Row(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(3),
                                child: LinearProgressIndicator(
                                  value: (c.progressPercentage / 100.0).clamp(0.0, 1.0),
                                  backgroundColor: const Color(0xFFF1F5F9),
                                  color: brandPrimary,
                                  minHeight: 4,
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              "${c.progressPercentage}%",
                              style: const TextStyle(
                                color: brandPrimary,
                                fontSize: 10,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// Character Selector Card
  Widget _buildCharacterSelectorCard() {
    final GeminiCharacter c = _selectedCharacter;
    return GestureDetector(
      onTap: _showCharacterSelector,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              c.accentColor.withOpacity(0.18),
              Colors.white.withOpacity(0.04),
            ],
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: c.accentColor.withOpacity(0.4), width: 1.5),
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: c.avatarGradient),
                boxShadow: [
                  BoxShadow(
                    color: c.accentColor.withOpacity(0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(c.icon, color: Colors.white, size: 26),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        c.displayName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: c.isFemale
                              ? brandPrimary.withOpacity(0.25)
                              : Colors.lightBlue.withOpacity(0.25),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              c.isFemale
                                  ? Icons.female_rounded
                                  : Icons.male_rounded,
                              color: c.isFemale ? const Color(0xFFF9A8C5) : Colors.lightBlueAccent,
                              size: 12,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              c.isFemale ? _t('femaleVoice') : _t('maleVoice'),
                              style: TextStyle(
                                color: c.isFemale ? const Color(0xFFF9A8C5) : Colors.lightBlueAccent,
                                fontSize: 9,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    c.displayTagline,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 11,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: c.accentColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: c.accentColor.withOpacity(0.5)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.swap_horiz_rounded, color: Colors.white, size: 14),
                  const SizedBox(width: 4),
                  Text(
                    _t('change'),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showCharacterSelector() {
    String activeGender = _selectedCharacter.gender;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModal) {
            final list = activeGender == 'female'
                ? GeminiCharactersService.femaleCharacters
                : GeminiCharactersService.maleCharacters;

            return Container(
              height: MediaQuery.of(context).size.height * 0.78,
              decoration: BoxDecoration(
                color: darkSpaceBg,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
                border: Border.all(color: Colors.white10),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  Container(
                    width: 44,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _t('selectVoiceCharacter'),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _t('selectVoiceCharacterDesc'),
                    style: const TextStyle(color: Colors.white54, fontSize: 10),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _genderTab("female", _t('femalePartner'), Icons.female_rounded,
                          brandPrimary, activeGender, setModal),
                      const SizedBox(width: 12),
                      _genderTab("male", _t('malePartner'), Icons.male_rounded,
                          Colors.lightBlue, activeGender, setModal),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: GridView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1.15,
                      ),
                      itemCount: list.length,
                      itemBuilder: (context, index) {
                        final GeminiCharacter c = list[index];
                        final bool selected = c.id == _selectedCharacter.id;
                        return GestureDetector(
                          onTap: () {
                            HapticFeedback.lightImpact();
                            setState(() => _selectedCharacter = c);
                            Navigator.pop(context);
                            _speakCharacterGreeting(c);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: selected
                                  ? c.accentColor.withOpacity(0.18)
                                  : Colors.white.withOpacity(0.05),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: selected ? c.accentColor : Colors.white10,
                                width: selected ? 2 : 1,
                              ),
                            ),
                            child: Stack(
                              children: [
                                Positioned(
                                  top: 0,
                                  right: 0,
                                  child: GestureDetector(
                                    onTap: () {
                                      HapticFeedback.selectionClick();
                                      _speakCharacterGreeting(c);
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(5),
                                      decoration: BoxDecoration(
                                        color: c.accentColor.withOpacity(0.25),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(Icons.volume_up_rounded, color: c.accentColor, size: 14),
                                    ),
                                  ),
                                ),
                                Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        width: 48,
                                        height: 48,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          gradient: LinearGradient(colors: c.avatarGradient),
                                        ),
                                        child: Icon(c.icon, color: Colors.white, size: 24),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        c.displayName,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w900,
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        c.displayTagline,
                                        style: TextStyle(
                                          color: Colors.white.withOpacity(0.6),
                                          fontSize: 8.5,
                                        ),
                                        textAlign: TextAlign.center,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _speakCharacterGreeting(GeminiCharacter c) {
    String greeting;
    if (_currentLang == 'fa') {
      greeting = "سلام! من ${c.nameFa} هستم؛ دستیار هوشمند شما در سافی آکادمی. چطور می‌توانم در دروس و کارنامه به شما کمک کنم؟";
    } else if (_currentLang == 'ps') {
      greeting = "سلام! زه د صافي اکاډمۍ ستاسو هوښیار مرستیال ${c.namePs} یم. څنګه درسره مرسته وکړم؟";
    } else if (_currentLang == 'ar') {
      greeting = "مرحباً بك! أنا ${c.nameEn}، مرشدك الأكاديمي في أكاديمية صافي.";
    } else if (_currentLang == 'ru') {
      greeting = "Здравствуйте! Я ${c.nameEn}, ваш наставник в Safi Academy.";
    } else if (_currentLang == 'de') {
      greeting = "Hallo! Ich bin ${c.nameEn}, Ihr Safi Academy Mentor.";
    } else {
      greeting = "Hello! I am ${c.nameEn}, your AI mentor at Safi Academy. How can I assist you today?";
    }

    if (_isVoiceMode) {
      setState(() {
        _voiceAiOutput = greeting;
      });
    }

    _voiceService.speak(
      text: greeting,
      character: c,
      preferredLangCode: _currentLang,
    );
  }

  void _showApiKeyDialog() {
    final keyController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: darkSpaceBg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: Colors.white12),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: brandPrimary.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.vpn_key_rounded, color: brandPrimary, size: 20),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Text(
                "Gemini 3.8 Flash TTS Key",
                style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "کلید اختصاصی Google Gemini API خود را وارد کنید تا مستقیم از مدل‌های صوتی استودیو Gemini 3.8 Flash TTS استفاده شود:",
              style: TextStyle(color: Colors.white70, fontSize: 11, height: 1.5),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: keyController,
              style: const TextStyle(color: Colors.white, fontSize: 12),
              decoration: InputDecoration(
                hintText: "AIzaSy... or paste API key here",
                hintStyle: const TextStyle(color: Colors.white30, fontSize: 11),
                filled: true,
                fillColor: Colors.white.withOpacity(0.06),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.white12),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("انصراف / Cancel", style: TextStyle(color: Colors.white54, fontSize: 12)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: brandPrimary,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () async {
              final newKey = keyController.text.trim();
              if (newKey.isNotEmpty) {
                await _liveChatService.setCustomApiKey(newKey);
                if (context.mounted) Navigator.pop(context);
                _showNotification("کلید جیمینای با موفقیت ثبت شد!");
              }
            },
            child: const Text("ذخیره / Save", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
          ),
        ],
      ),
    );
  }

  Widget _genderTab(
    String gender,
    String label,
    IconData icon,
    Color color,
    String activeGender,
    void Function(void Function()) setModal,
  ) {
    final bool active = activeGender == gender;
    return GestureDetector(
      onTap: () => setModal(() => activeGender = gender),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: active ? color.withOpacity(0.2) : Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: active ? color : Colors.white10,
            width: active ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: active ? color : Colors.white54, size: 18),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: active ? color : Colors.white70,
                fontSize: 12,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabletSidebar(List<String> suggestedPrompts) {
    return Container(
      color: surfaceWhite,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. MENTOR PROFILE CARD
            _buildMentorPersonaCard(),
            const SizedBox(height: 18),

            // 2. ENROLLED COURSES SECTION
            Row(
              children: [
                const Icon(Icons.school_rounded, color: brandPrimary, size: 18),
                const SizedBox(width: 8),
                Text(
                  _t('enrolledCourses'),
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (enrolledCourses.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: cardSurface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: cardBorder),
                ),
                child: Text(
                  _t('noCoursesEnrolled'),
                  style: const TextStyle(color: textGrey, fontSize: 11),
                ),
              )
            else
              ...enrolledCourses.map((c) => _buildTabletCourseCard(c)),

            const SizedBox(height: 20),

            // 3. SUGGESTED INQUIRIES SECTION
            Row(
              children: [
                const Icon(Icons.lightbulb_outline_rounded, color: Color(0xFFF59E0B), size: 18),
                const SizedBox(width: 8),
                Text(
                  _t('quickPrompts'),
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ...suggestedPrompts.map(
              (p) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                child: Material(
                  color: cardSurface,
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => _handleSendMessage(promptText: p),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: cardBorder),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.subdirectory_arrow_right_rounded, size: 14, color: brandPrimary),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              p,
                              style: const TextStyle(
                                color: textDark,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabletCourseCard(EnrolledCourseInfo c) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: cardSurface,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () => _handleSendMessage(
            promptText: _t('askAbout', params: {'course': c.title}),
          ),
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: cardBorder),
            ),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6C5CE7), Color(0xFFA29BFE)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.menu_book_rounded, color: Colors.white, size: 18),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        c.title,
                        style: const TextStyle(
                          color: textDark,
                          fontSize: 11.5,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(3),
                              child: LinearProgressIndicator(
                                value: (c.progressPercentage / 100).clamp(0.0, 1.0),
                                backgroundColor: cardBorder,
                                valueColor: const AlwaysStoppedAnimation<Color>(brandPrimary),
                                minHeight: 4,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "${c.progressPercentage}%",
                            style: const TextStyle(
                              color: brandPrimary,
                              fontSize: 9.5,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                const Icon(Icons.arrow_forward_ios_rounded, size: 11, color: textGrey),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMentorPersonaCard() {
    final c = _selectedCharacter;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: c.accentColor.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: c.accentColor.withOpacity(0.25)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(colors: c.avatarGradient),
            ),
            child: Icon(c.icon, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  c.displayName,
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  c.isFemale ? _t('femalePartner') : _t('malePartner'),
                  style: TextStyle(
                    color: c.accentColor,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: _showCharacterSelector,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              _t('change'),
              style: TextStyle(
                color: c.accentColor,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessagesArea({
    required bool isTablet,
    required List<String> suggestedPrompts,
  }) {
    if (isLoadingHistory) {
      return const Center(
        child: CircularProgressIndicator(
          color: brandPrimary,
          strokeWidth: 2.5,
        ),
      );
    }

    if (messages.isEmpty) {
      return Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: cardSurface,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: brandPrimary.withOpacity(0.12),
                      blurRadius: 20,
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.auto_awesome_rounded,
                  size: 40,
                  color: brandPrimary,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                _t('welcomeTitle', params: {'name': studentName.isNotEmpty ? studentName : "Student"}),
                style: const TextStyle(
                  color: textDark,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  _t('welcomeDesc'),
                  style: const TextStyle(color: textGrey, fontSize: 12, height: 1.4),
                  textAlign: TextAlign.center,
                ),
              ),
              if (!isTablet) ...[
                const SizedBox(height: 24),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 2.2,
                  ),
                  itemCount: suggestedPrompts.length,
                  itemBuilder: (context, index) {
                    final prompt = suggestedPrompts[index];
                    return GestureDetector(
                      onTap: () => _handleSendMessage(promptText: prompt),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: cardSurface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: cardBorder, width: 1.2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.02),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 11,
                              color: brandPrimary,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                prompt,
                                style: const TextStyle(
                                  color: textDark,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.all(isTablet ? 20 : 16),
      itemCount: messages.length + (isTyping ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == messages.length && isTyping) {
          return Align(
            alignment: Alignment.centerLeft,
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 6),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: cardSurface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: cardBorder, width: 1.2),
              ),
              child: const BouncingThinkingIndicator(),
            ),
          );
        }

        final msg = messages[index];
        bool isMe = msg.role == "user";

        return Align(
          alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 6),
            padding: const EdgeInsets.all(14),
            constraints: BoxConstraints(
              maxWidth: isTablet ? 600 : MediaQuery.of(context).size.width * 0.82,
            ),
            decoration: BoxDecoration(
              gradient: isMe
                  ? const LinearGradient(
                      colors: [Color(0xFF6C5CE7), Color(0xFF5B4BC4)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                  : null,
              color: isMe ? null : cardSurface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: isMe ? Colors.transparent : cardBorder,
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: isMe
                      ? brandPrimary.withOpacity(0.18)
                      : Colors.black.withOpacity(0.03),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!isMe) ...[
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: brandPrimary.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.auto_awesome_rounded,
                          color: brandPrimary,
                          size: 13,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        _t('screenTitle'),
                        style: const TextStyle(
                          color: brandPrimary,
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                ],
                SelectableText(
                  msg.content,
                  textDirection: msg.content.contains(RegExp(r'[\u0600-\u06FF]'))
                      ? TextDirection.rtl
                      : TextDirection.ltr,
                  style: TextStyle(
                    color: isMe ? Colors.white : textDark,
                    fontSize: 12.5,
                    height: 1.45,
                    fontWeight: isMe ? FontWeight.w500 : FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.spaceBetween,
                  children: [
                    if (!isMe)
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              _voiceService.speak(
                                text: msg.content,
                                character: _selectedCharacter,
                                preferredLangCode: _currentLang,
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: brandPrimary.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Icon(
                                Icons.volume_up_rounded,
                                color: brandPrimary,
                                size: 15,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: () {
                              Clipboard.setData(ClipboardData(text: msg.content));
                              _showNotification(_t('copied'));
                            },
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: brandPrimary.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Icon(
                                Icons.copy_rounded,
                                color: textGrey,
                                size: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    Text(
                      _formatTime(msg.createdAt),
                      style: TextStyle(
                        color: isMe ? Colors.white70 : textGrey,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ================= CHAT INPUT =================
  Widget _buildChatInput() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        color: surfaceWhite,
        border: Border(top: BorderSide(color: cardBorder, width: 1.2)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: cardSurface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: cardBorder, width: 1.2),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _textController,
                        style: const TextStyle(
                          color: textDark,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                        decoration: InputDecoration(
                          hintText: _t('inputPlaceholder'),
                          hintStyle: const TextStyle(color: textGrey, fontSize: 12),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          border: InputBorder.none,
                        ),
                        onSubmitted: (_) => _handleSendMessage(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),
            SizedBox(
              height: 48,
              width: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: brandPrimary,
                  foregroundColor: Colors.white,
                  elevation: 2,
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: isTyping ? null : () => _handleSendMessage(),
                child: isTyping
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(Icons.send_rounded, size: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final suggestedPrompts = [
      _t('suggestedPrompt1'),
      _t('suggestedPrompt2'),
      _t('suggestedPrompt3'),
      _t('suggestedPrompt4'),
    ];

    // ================= HEADER =================
    Widget header = Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: _isVoiceMode ? darkSpaceBg : surfaceWhite,
        border: Border(
          bottom: BorderSide(
            color: _isVoiceMode ? Colors.white10 : cardBorder,
            width: 1.5,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              if (widget.isFullScreen) ...[
                IconButton(
                  icon: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: _isVoiceMode ? Colors.white : textDark,
                    size: 18,
                  ),
                  onPressed: () {
                    if (widget.onBack != null) {
                      widget.onBack!();
                    } else if (Navigator.of(context).canPop()) {
                      Navigator.of(context).pop();
                    }
                  },
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                const SizedBox(width: 12),
              ],
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF6C5CE7), Color(0xFF8B5CF6)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: brandPrimary.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.auto_awesome_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _t('screenTitle'),
                    style: TextStyle(
                      color: _isVoiceMode ? Colors.white : textDark,
                      fontWeight: FontWeight.w900,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: Color(0xFF10B981),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        _t('statusOnline'),
                        style: TextStyle(
                          color: _isVoiceMode ? const Color(0xFF34D399) : const Color(0xFF059669),
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          Row(
            children: [
              IconButton(
                icon: Icon(
                  _isVoiceMode ? Icons.chat_bubble_outline_rounded : Icons.headset_mic_rounded,
                  color: _isVoiceMode ? brandPrimary : textGrey,
                ),
                onPressed: () {
                  HapticFeedback.lightImpact();
                  setState(() {
                    _isVoiceMode = !_isVoiceMode;
                    if (!_isVoiceMode) {
                      _voiceService.stop();
                    } else {
                      if (_voiceAiOutput.isEmpty) {
                        _speakCharacterGreeting(_selectedCharacter);
                      }
                    }
                  });
                },
                tooltip: _isVoiceMode ? _t('chatMode') : _t('voiceMode'),
              ),
              IconButton(
                icon: const Icon(Icons.vpn_key_rounded, color: brandPrimary, size: 20),
                onPressed: _showApiKeyDialog,
                tooltip: "Gemini API Key",
              ),
              IconButton(
                icon: const Icon(Icons.delete_sweep_rounded, color: Colors.redAccent, size: 20),
                onPressed: _handleClearChat,
                tooltip: _t('clearHistory'),
              ),
            ],
          ),
        ],
      ),
    );

    // ================= VOICE MODE VIEW =================
    Widget voiceContent = Expanded(
      child: Container(
        color: darkSpaceBg,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: Icon(
                    _voiceService.isMuted ? Icons.volume_off_rounded : Icons.volume_up_rounded,
                    color: _voiceService.isMuted ? Colors.white38 : brandPrimary,
                  ),
                  onPressed: () {
                    setState(() {
                      _voiceService.setMuted(!_voiceService.isMuted);
                    });
                  },
                ),
              ],
            ),
            _buildCharacterSelectorCard(),
            const Spacer(),
            GlowingVoiceOrb(
              isListening: _isListening,
              isSpeaking: _isSpeaking,
              characterColor: _selectedCharacter.accentColor,
              onTap: () {
                if (_isSpeaking) {
                  _voiceService.stop();
                } else {
                  _handleMicTap();
                }
              },
            ),
            const SizedBox(height: 24),
            AnimatedSoundWave(isActive: _isListening || _isSpeaking),
            const SizedBox(height: 16),
            Text(
              _isListening
                  ? _t('listening')
                  : _isSpeaking
                      ? _t('speaking')
                      : isTyping
                          ? _t('thinking')
                          : _t('tapToSpeak'),
              style: TextStyle(
                color: _isListening
                    ? Colors.cyanAccent
                    : _isSpeaking
                        ? const Color(0xFFE040FB)
                        : Colors.white70,
                fontSize: 14,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.1,
              ),
            ),
            const Spacer(),
            if (_voiceUserInput.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.04),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "You: $_voiceUserInput",
                      style: const TextStyle(color: brandPrimary, fontSize: 11, fontWeight: FontWeight.bold),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "AI: $_voiceAiOutput",
                      style: const TextStyle(color: Colors.white70, fontSize: 11),
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );

    return Scaffold(
      backgroundColor: _isVoiceMode ? darkSpaceBg : surfaceWhite,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isTablet = constraints.maxWidth >= 750;

          Widget bodyContent;
          if (_isVoiceMode) {
            bodyContent = isTablet
                ? Expanded(
                    child: Container(
                      color: darkSpaceBg,
                      alignment: Alignment.center,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 680),
                        child: voiceContent,
                      ),
                    ),
                  )
                : voiceContent;
          } else if (isTablet) {
            bodyContent = Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    width: 320,
                    child: _buildTabletSidebar(suggestedPrompts),
                  ),
                  const VerticalDivider(width: 1, color: cardBorder),
                  Expanded(
                    child: Column(
                      children: [
                        Expanded(
                          child: _buildMessagesArea(
                            isTablet: true,
                            suggestedPrompts: suggestedPrompts,
                          ),
                        ),
                        _buildChatInput(),
                      ],
                    ),
                  ),
                ],
              ),
            );
          } else {
            bodyContent = Expanded(
              child: Column(
                children: [
                  _buildEnrolledCoursesRibbon(),
                  Expanded(
                    child: _buildMessagesArea(
                      isTablet: false,
                      suggestedPrompts: suggestedPrompts,
                    ),
                  ),
                  _buildChatInput(),
                ],
              ),
            );
          }

          Widget fullBody = Column(
            children: [
              header,
              bodyContent,
            ],
          );

          return widget.isFullScreen ? SafeArea(child: fullBody) : fullBody;
        },
      ),
    );
  }
}

class GlowingVoiceOrb extends StatefulWidget {
  final bool isListening;
  final bool isSpeaking;
  final Color? characterColor;
  final VoidCallback onTap;

  const GlowingVoiceOrb({
    super.key,
    required this.isListening,
    required this.isSpeaking,
    this.characterColor,
    required this.onTap,
  });

  @override
  State<GlowingVoiceOrb> createState() => _GlowingVoiceOrbState();
}

class _GlowingVoiceOrbState extends State<GlowingVoiceOrb>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    _pulseController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Color orbColor = widget.characterColor ?? const Color(0xFF6C5CE7);
    if (widget.isListening) {
      orbColor = Colors.cyanAccent;
    } else if (widget.isSpeaking) {
      orbColor = const Color(0xFFE040FB);
    }

    return ScaleTransition(
      scale: _scaleAnimation,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          width: 140,
          height: 140,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: orbColor.withOpacity(0.12),
            border: Border.all(color: orbColor.withOpacity(0.4), width: 2),
            boxShadow: [
              BoxShadow(
                color: orbColor.withOpacity(0.35),
                blurRadius: 35,
                spreadRadius: 8,
              ),
            ],
          ),
          child: Center(
            child: Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    orbColor,
                    orbColor.withOpacity(0.6),
                  ],
                ),
              ),
              child: Icon(
                widget.isListening
                    ? Icons.mic_rounded
                    : widget.isSpeaking
                        ? Icons.volume_up_rounded
                        : Icons.headset_mic_rounded,
                color: Colors.white,
                size: 36,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AnimatedSoundWave extends StatefulWidget {
  final bool isActive;
  const AnimatedSoundWave({super.key, required this.isActive});

  @override
  State<AnimatedSoundWave> createState() => _AnimatedSoundWaveState();
}

class _AnimatedSoundWaveState extends State<AnimatedSoundWave>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    if (widget.isActive) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant AnimatedSoundWave oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive) {
      _controller.repeat();
    } else {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(6, (index) {
        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            double value = 1.0;
            if (widget.isActive) {
              final phase = (index * 0.15);
              value = (0.3 +
                  0.7 *
                      (0.5 +
                          0.5 *
                              (math.sin(_controller.value * 2 * math.pi +
                                  phase * 10))));
            } else {
              value = 0.2;
            }
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: 4,
              height: 35 * value,
              decoration: BoxDecoration(
                color: const Color(0xFF6C5CE7),
                borderRadius: BorderRadius.circular(2),
              ),
            );
          },
        );
      }),
    );
  }
}

class BouncingThinkingIndicator extends StatefulWidget {
  const BouncingThinkingIndicator({super.key});

  @override
  State<BouncingThinkingIndicator> createState() =>
      _BouncingThinkingIndicatorState();
}

class _BouncingThinkingIndicatorState extends State<BouncingThinkingIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (index) {
        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final delay = index * 0.2;
            double progress = (_controller.value - delay) % 1.0;
            if (progress < 0) progress += 1.0;

            double bounce = 0.0;
            if (progress < 0.5) {
              bounce = -8.0 * (progress * 2) * (1.0 - progress * 2);
            }

            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 2.5),
              transform: Matrix4.translationValues(0.0, bounce, 0.0),
              width: 7,
              height: 7,
              decoration: const BoxDecoration(
                color: Color(0xFF6C5CE7),
                shape: BoxShape.circle,
              ),
            );
          },
        );
      }),
    );
  }
}
