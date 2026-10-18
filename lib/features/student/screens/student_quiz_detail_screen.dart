import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/services/language_service.dart';

// ============================================================================
// 🌍 MULTILINGUAL STRINGS FOR SMART EXAM ROOM (19 LANGUAGES)
// ============================================================================

class _ExamStrings {
  static const Map<String, Map<String, String>> _dict = {
    'en': {
      'examPaper': 'Official Exam Paper',
      'mcqQuestion': '4-Choice MCQ',
      'descriptiveQuestion': 'Descriptive Essay',
      'pts': 'pts',
      'answered': 'Answered',
      'unanswered': 'Unanswered',
      'questionNav': 'Questions',
      'writeDescriptiveAnswer': 'Write your detailed, analytical essay answer here...',
      'wordCount': '{words} words • {chars} characters',
      'clearAnswer': 'Clear Answer',
      'submitExamPaper': 'SUBMIT EXAM PAPER',
      'previous': 'Previous',
      'next': 'Next',
      'unansweredWarning': 'You have {count} unanswered question(s). Are you sure you want to finalize and submit?',
      'reviewQuestions': 'Review Questions',
      'confirmSubmit': 'Submit Anyway',
      'submittingPaper': 'Securing & submitting answers...',
      'examSubmittedTitle': 'Exam Paper Submitted!',
      'examSubmittedDesc': 'Your multiple-choice questions have been auto-graded. Descriptive answers were sent to faculty for manual grading.',
      'returnToCenter': 'Return to Exam Center',
      'exitConfirmTitle': 'Exit Exam Session?',
      'exitConfirmDesc': 'Are you sure you want to leave? Your progress is saved in this session, but the paper has not been submitted yet.',
      'stay': 'Stay & Continue',
      'exit': 'Exit Exam',
      'timeRemaining': 'Time Remaining',
      'chanceBadge': 'CHANCE EXAM • RETAKE',
      'regularBadge': 'OFFICIAL EXAM',
      'scoreEarned': 'MCQ Score Earned',
      'awaitingReview': 'Awaiting Teacher Review for Essay Questions',
      'passMark': 'Pass Mark',
      'gradeEarned': 'Grade',
      'congratulations': 'Congratulations! You Passed!',
      'needChanceExam': 'Score below pass mark. You are eligible for a Chance Exam.',
      'takeChanceNow': 'Take Chance Exam Now',
      'preparingExam': 'SYNCHRONIZING EXAM PAPER & QUESTIONS...',
      'optionA': 'A',
      'optionB': 'B',
      'optionC': 'C',
      'optionD': 'D',
    },
    'fa': {
      'examPaper': 'ورقه رسمی آزمون',
      'mcqQuestion': 'سوال ۴ جوابه',
      'descriptiveQuestion': 'سوال تشریحی',
      'pts': 'نمره',
      'answered': 'پاسخ داده شده',
      'unanswered': 'بی‌پاسخ',
      'questionNav': 'فهرست سوالات',
      'writeDescriptiveAnswer': 'پاسخ تشریحی، تحلیلی و توضیحات کامل خود را با دقت در این کادر بنویسید...',
      'wordCount': '{words} کلمه • {chars} حرف',
      'clearAnswer': 'پاک کردن پاسخ',
      'submitExamPaper': 'پایان و ارسال ورقه امتحان',
      'previous': 'سوال قبلی',
      'next': 'سوال بعدی',
      'unansweredWarning': 'شما تعداد {count} سوال را بدون پاسخ رها کرده‌اید. آیا از ارسال ورقه اطمینان دارید؟',
      'reviewQuestions': 'بازبینی سوالات',
      'confirmSubmit': 'تأیید و ارسال نهایی',
      'submittingPaper': 'در حال ثبت امن و ارسال پاسخ‌ها به پایگاه داده...',
      'examSubmittedTitle': 'ورقه امتحانی با موفقیت ثبت شد!',
      'examSubmittedDesc': 'پاسخ‌های ۴ جوابه فوراً تصحیح شدند. سوالات تشریحی جهت بررسی دقیق به استاد مربوطه ارسال گردید.',
      'returnToCenter': 'بازگشت به مرکز آزمون',
      'exitConfirmTitle': 'خروج از جلسه آزمون؟',
      'exitConfirmDesc': 'آیا مطمئن هستید که می‌خواهید جلسه آزمون را ترک کنید؟ پاسخ‌های شما تا این لحظه باقی مانده اما ورقه هنوز ثبت نهایی نشده است.',
      'stay': 'ماندن در آزمون',
      'exit': 'خروج از آزمون',
      'timeRemaining': 'زمان باقی‌مانده',
      'chanceBadge': 'امتحان چانس • دور دوم',
      'regularBadge': 'امتحان اصلی صنف',
      'scoreEarned': 'نمره کسب شده از سوالات تستی',
      'awaitingReview': 'در انتظار تصحیح و نمره‌دهی سوالات تشریحی توسط استاد',
      'passMark': 'نمره قبولی',
      'gradeEarned': 'گرید علمی',
      'congratulations': 'تبریک! آزمون را با موفقیت پاس کردید.',
      'needChanceExam': 'نمره کمتر از حد قبولی است. شما واجد شرایط شرکت در امتحان چانس هستید.',
      'takeChanceNow': 'ورود به امتحان چانس',
      'preparingExam': 'در حال بارگذاری سوالات ۴ جوابه و تشریحی...',
      'optionA': 'الف',
      'optionB': 'ب',
      'optionC': 'ج',
      'optionD': 'د',
    },
    'ps': {
      'examPaper': 'د آزموینې رسمي پاڼه',
      'mcqQuestion': 'څلور ځوابه پوښتنه',
      'descriptiveQuestion': 'تشریحي پوښتنه',
      'pts': 'نمرې',
      'answered': 'ځواب شوي',
      'unanswered': 'پاتې',
      'questionNav': 'د پوښتنو لړۍ',
      'writeDescriptiveAnswer': 'خپل تشریحي ځواب په بشپړ ډول دلته ولیکئ...',
      'wordCount': '{words} کلمې • {chars} توري',
      'clearAnswer': 'ځواب پاکول',
      'submitExamPaper': 'د آزموینې پاڼه وسپارئ',
      'previous': 'مخکنۍ',
      'next': 'راتلونکې',
      'unansweredWarning': 'تاسو {count} پوښتنې بې ځوابه پریښې دي. آیا غواړئ آزموینه پای ته ورسوئ؟',
      'reviewQuestions': 'پوښتنې کتل',
      'confirmSubmit': 'هو، وسپارئ',
      'submittingPaper': 'ځوابونه ثبت او لیږل کیږي...',
      'examSubmittedTitle': 'د آزموینې پاڼه په بریا وسپارل شوه!',
      'examSubmittedDesc': 'څلور ځوابه پوښتنې سملاسي چک شوې او تشریحي پوښتنې استاد ته واستول شوې.',
      'returnToCenter': 'د آزموینو مرکز ته ورتګ',
      'exitConfirmTitle': 'له آزموینې وتل؟',
      'exitConfirmDesc': 'آیا ډاډه یاست چې له آزموینې وځئ؟ ستاسو ورقه لا نه ده بشپړه شوې.',
      'stay': 'پاتې کیدل',
      'exit': 'وتل',
      'timeRemaining': 'پاتې وخت',
      'chanceBadge': 'د چانس آزموینه • دویم پړاو',
      'regularBadge': 'اصلي آزموینه',
      'scoreEarned': 'د تستی پوښتنو نمرې',
      'awaitingReview': 'د تشریحي پوښتنو د کتنې په تمه',
      'passMark': 'د بریا نمره',
      'gradeEarned': 'درجه',
      'congratulations': 'مبارک شه! تاسو آزموینه پاس کړه.',
      'needChanceExam': 'نمرې ټیټې دي، تاسو کولی شئ په چانس آزموینه کې برخه واخلئ.',
      'takeChanceNow': 'چانس آزموینې ته تلل',
      'preparingExam': 'پوښتنې راوستل کیږي...',
      'optionA': 'الف',
      'optionB': 'ب',
      'optionC': 'ج',
      'optionD': 'د',
    },
    'ar': {
      'examPaper': 'ورقة الاختبار الرسمية',
      'mcqQuestion': 'سؤال اختيار من متعدد',
      'descriptiveQuestion': 'سؤال مقالي',
      'pts': 'درجة',
      'answered': 'تمت الإجابة',
      'unanswered': 'غير مجاب',
      'questionNav': 'قائمة الأسئلة',
      'writeDescriptiveAnswer': 'اكتب إجابتك المقالية والتحليلية المفصلة هنا...',
      'wordCount': '{words} كلمة • {chars} حرف',
      'clearAnswer': 'مسح الإجابة',
      'submitExamPaper': 'إنهاء وتسليم ورقة الاختبار',
      'previous': 'السابق',
      'next': 'التالي',
      'unansweredWarning': 'لديك {count} سؤال لم تجب عليه. هل أنت متأكد من التسليم النهائي؟',
      'reviewQuestions': 'مراجعة الأسئلة',
      'confirmSubmit': 'تأكيد التسليم',
      'submittingPaper': 'جارٍ تسجيل الإجابات في قاعدة البيانات...',
      'examSubmittedTitle': 'تم تسليم ورقة الاختبار بنجاح!',
      'examSubmittedDesc': 'تم تصحيح الأسئلة الاختيارية فوراً، وأرسلت المقالية للأستاذ للتقييم.',
      'returnToCenter': 'العودة لمركز الاختبارات',
      'exitConfirmTitle': 'الخروج من جلسة الاختبار؟',
      'exitConfirmDesc': 'هل أنت متأكد من الخروج؟ لم يتم تسليم ورقة الاختبار بعد.',
      'stay': 'البقاء والاستمرار',
      'exit': 'الخروج',
      'timeRemaining': 'الوقت المتبقي',
      'chanceBadge': 'اختبار فرصة • دور ثانٍ',
      'regularBadge': 'اختبار أساسي',
      'scoreEarned': 'درجة الأسئلة الاختيارية',
      'awaitingReview': 'بانتظار تصحيح الأسئلة المقالية من قبل الأستاذ',
      'passMark': 'درجة النجاح',
      'gradeEarned': 'التقدير',
      'congratulations': 'تهانينا! لقد اجتزت الاختبار بنجاح.',
      'needChanceExam': 'الدرجة دون مستوى النجاح. يمكنك الدخول في اختبار الفرصة.',
      'takeChanceNow': 'دخول اختبار الفرصة الآن',
      'preparingExam': 'جارٍ إعداد الأسئلة الاختيارية والمقالية...',
      'optionA': 'أ',
      'optionB': 'ب',
      'optionC': 'ج',
      'optionD': 'د',
    },
    'ru': {
      'examPaper': 'Официальный экзаменационный лист',
      'mcqQuestion': 'Тестовый вопрос (4 варианта)',
      'descriptiveQuestion': 'Развернутый ответ (Эссе)',
      'pts': 'баллов',
      'answered': 'Отвечено',
      'unanswered': 'Пропущено',
      'questionNav': 'Навигатор вопросов',
      'writeDescriptiveAnswer': 'Напишите подробный развернутый ответ здесь...',
      'wordCount': '{words} слов • {chars} знаков',
      'clearAnswer': 'Очистить',
      'submitExamPaper': 'СДАТЬ ЭКЗАМЕНАЦИОННУЮ РАБОТУ',
      'previous': 'Назад',
      'next': 'Далее',
      'unansweredWarning': 'У вас осталось {count} неотвеченных вопросов. Сдать работу?',
      'reviewQuestions': 'Проверить вопросы',
      'confirmSubmit': 'Все равно сдать',
      'submittingPaper': 'Сохранение и отправка ответов...',
      'examSubmittedTitle': 'Экзамен успешно сдан!',
      'examSubmittedDesc': 'Тестовые вопросы проверены автоматически, эссе направлено преподавателю.',
      'returnToCenter': 'В центр экзаменов',
      'exitConfirmTitle': 'Покинуть экзамен?',
      'exitConfirmDesc': 'Вы уверены? Ваши ответы сохранены, но работа еще не отправлена.',
      'stay': 'Продолжить',
      'exit': 'Выйти',
      'timeRemaining': 'Осталось времени',
      'chanceBadge': 'ПЕРЕСДАЧА • 2-Й ЭТАП',
      'regularBadge': 'ОСНОВНОЙ ЭКЗАМЕН',
      'scoreEarned': 'Баллы за тест',
      'awaitingReview': 'Ожидается проверка эссе преподавателем',
      'passMark': 'Проходной балл',
      'gradeEarned': 'Оценка',
      'congratulations': 'Поздравляем! Вы успешно сдали экзамен.',
      'needChanceExam': 'Балл ниже проходного. Вам доступна пересдача (Chance Exam).',
      'takeChanceNow': 'Сдать пересдачу сейчас',
      'preparingExam': 'Синхронизация вопросов экзамена...',
      'optionA': 'A',
      'optionB': 'B',
      'optionC': 'C',
      'optionD': 'D',
    },
    'tr': {
      'examPaper': 'Resmi Sınav Kağıdı',
      'mcqQuestion': '4 Şıklı Çoktan Seçmeli',
      'descriptiveQuestion': 'Klasik Yazılı Soru',
      'pts': 'puan',
      'answered': 'Cevaplandı',
      'unanswered': 'Boş',
      'questionNav': 'Soru Listesi',
      'writeDescriptiveAnswer': 'Detaylı ve analitik cevabınızı buraya yazınız...',
      'wordCount': '{words} kelime • {chars} karakter',
      'clearAnswer': 'Cevabı Temizle',
      'submitExamPaper': 'SINAVI BİTİR VE GÖNDER',
      'previous': 'Önceki',
      'next': 'Sonraki',
      'unansweredWarning': '{count} adet boş sorunuz var. Sınavı tamamlamak istiyor musunuz?',
      'reviewQuestions': 'Soruları İncele',
      'confirmSubmit': 'Yine de Gönder',
      'submittingPaper': 'Cevaplar güvenle kaydediliyor...',
      'examSubmittedTitle': 'Sınav Başarıyla Gönderildi!',
      'examSubmittedDesc': 'Çoktan seçmeli sorular otomatik okundu, klasik sorular eğitmene iletildi.',
      'returnToCenter': 'Sınav Merkezine Dön',
      'exitConfirmTitle': 'Sınavdan Çıkılsın mı?',
      'exitConfirmDesc': 'Çıkmak istediğinize emin misiniz? Sınav kağıdınız henüz teslim edilmedi.',
      'stay': 'Devam Et',
      'exit': 'Çık',
      'timeRemaining': 'Kalan Süre',
      'chanceBadge': 'BÜTÜNLEME • 2. ŞANS',
      'regularBadge': 'RESMİ SINAV',
      'scoreEarned': 'Test Puanı',
      'awaitingReview': 'Klasik sorular öğretmen incelemesinde',
      'passMark': 'Geçme Notu',
      'gradeEarned': 'Harf Notu',
      'congratulations': 'Tebrikler! Sınavı başarıyla geçtiniz.',
      'needChanceExam': 'Geçme notunun altındasınız. Bütünleme (şans) sınavına girebilirsiniz.',
      'takeChanceNow': 'Bütünlemeye Başla',
      'preparingExam': 'Sınav soruları yükleniyor...',
      'optionA': 'A',
      'optionB': 'B',
      'optionC': 'C',
      'optionD': 'D',
    },
  };

  static String get(String langCode, String key, {Map<String, String>? params}) {
    final lang = _dict.containsKey(langCode) ? langCode : 'en';
    String str = _dict[lang]?[key] ?? _dict['en']?[key] ?? key;
    if (params != null) {
      params.forEach((k, v) => str = str.replaceAll('{$k}', v));
    }
    return str;
  }
}

// ============================================================================
// 🧠 QUESTION ITEM MODEL
// ============================================================================

class QuestionItem {
  final String id;
  final String questionText;
  final String? questionType; // "multiple_choice", "descriptive"
  final int points;
  final String? optionA;
  final String? optionB;
  final String? optionC;
  final String? optionD;
  final String? correctOption;

  QuestionItem({
    required this.id,
    required this.questionText,
    this.questionType,
    required this.points,
    this.optionA,
    this.optionB,
    this.optionC,
    this.optionD,
    this.correctOption,
  });

  factory QuestionItem.fromJson(Map<String, dynamic> json) {
    return QuestionItem(
      id: json['id']?.toString() ?? '',
      questionText: json['question_text'] ?? '',
      questionType: json['question_type']?.toString(),
      points: (json['points'] ?? 10) as int,
      optionA: json['option_a'],
      optionB: json['option_b'],
      optionC: json['option_c'],
      optionD: json['option_d'],
      correctOption: json['correct_option']?.toString().trim().toUpperCase(),
    );
  }

  // Differentiate between 4-choice and descriptive questions
  bool get isDescriptive {
    if (questionType != null && questionType!.isNotEmpty) {
      return questionType == 'descriptive';
    }
    final textLower = questionText.toLowerCase();
    final hasNoOptions = (optionA == null || optionA!.trim().isEmpty || optionA!.toLowerCase().contains('descriptive')) &&
        (optionB == null || optionB!.trim().isEmpty || optionB!.toLowerCase().contains('descriptive')) &&
        (optionC == null || optionC!.trim().isEmpty || optionC!.toLowerCase().contains('descriptive')) &&
        (optionD == null || optionD!.trim().isEmpty || optionD!.toLowerCase().contains('descriptive'));

    return hasNoOptions || textLower.contains('تشریحی') || textLower.contains('descriptive');
  }

  bool get isMultipleChoice => !isDescriptive;

  List<Map<String, String>> get choiceOptions {
    if (isDescriptive) return [];
    final List<Map<String, String>> list = [];
    if (optionA != null && optionA!.trim().isNotEmpty) {
      list.add({'key': 'A', 'text': optionA!});
    }
    if (optionB != null && optionB!.trim().isNotEmpty) {
      list.add({'key': 'B', 'text': optionB!});
    }
    if (optionC != null && optionC!.trim().isNotEmpty) {
      list.add({'key': 'C', 'text': optionC!});
    }
    if (optionD != null && optionD!.trim().isNotEmpty) {
      list.add({'key': 'D', 'text': optionD!});
    }
    return list;
  }
}

// ============================================================================
// 🌟 SMART EXAM DETAIL SCREEN
// ============================================================================

class StudentQuizDetailScreen extends StatefulWidget {
  final String quizId;
  const StudentQuizDetailScreen({super.key, required this.quizId});

  @override
  State<StudentQuizDetailScreen> createState() => _StudentQuizDetailScreenState();
}

class _StudentQuizDetailScreenState extends State<StudentQuizDetailScreen> {
  final supabase = Supabase.instance.client;
  final ScrollController _scrollController = ScrollController();
  final Map<String, TextEditingController> _descriptiveControllers = {};

  bool _isLoading = true;
  bool _isSubmitting = false;
  bool _isSubmitted = false;

  Map<String, dynamic>? _quizInfo;
  List<QuestionItem> _questions = [];
  int _currentQuestionIndex = 0;

  // Answers Map: questionId -> studentAnswer
  final Map<String, String> _selectedAnswers = {};

  // Submission results
  int _earnedMcqPoints = 0;
  int _totalPossibleMcqPoints = 0;
  bool _hasDescriptive = false;
  bool _isPassed = false;
  String _calculatedGrade = 'A';

  // Live Timer (25 Minutes)
  Timer? _examTimer;
  int _secondsLeft = 25 * 60;

  // Coursee Luxury Tokens
  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color surfaceWhite = Color(0xFFF8F9FE);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textMuted = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color amberGold = Color(0xFFF59E0B);
  static const Color emeraldActive = Color(0xFF10B981);
  static const Color crimsonAlert = Color(0xFFEF4444);

  @override
  void initState() {
    super.initState();
    _fetchQuizAndQuestions();
    _startTimer();
  }

  @override
  void dispose() {
    _examTimer?.cancel();
    _scrollController.dispose();
    for (var c in _descriptiveControllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _startTimer() {
    _examTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft > 0) {
        setState(() => _secondsLeft--);
      } else {
        _examTimer?.cancel();
        _handleSubmitExam(isAutoSubmit: true);
      }
    });
  }

  String get _formattedTime {
    final minutes = _secondsLeft ~/ 60;
    final seconds = _secondsLeft % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  Future<void> _fetchQuizAndQuestions() async {
    setState(() => _isLoading = true);
    try {
      // 1. Fetch Quiz Header
      final quizData = await supabase
          .from('quizzes')
          .select('''
            id,
            title,
            passing_score,
            quiz_type,
            courses(id, title, category, instructor_name)
          ''')
          .eq('id', widget.quizId)
          .single();

      _quizInfo = quizData;

      // 2. Fetch Quiz Questions
      final questionsData = await supabase
          .from('quiz_questions')
          .select('''
            id,
            question_text,
            question_type,
            points,
            option_a,
            option_b,
            option_c,
            option_d,
            correct_option
          ''')
          .eq('quiz_id', widget.quizId)
          .order('created_at', ascending: true);

      final List<QuestionItem> items =
          (questionsData as List).map((q) => QuestionItem.fromJson(q)).toList();

      for (var item in items) {
        if (item.isDescriptive) {
          _descriptiveControllers[item.id] = TextEditingController();
        }
      }

      if (mounted) {
        setState(() {
          _questions = items;
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading exam paper: $e');
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _handleSubmitExam({bool isAutoSubmit = false}) async {
    final user = supabase.auth.currentUser;
    if (user == null || _quizInfo == null) return;

    final lang = LanguageService.instance.currentLanguage.code;

    // Collect descriptive controller texts
    for (var entry in _descriptiveControllers.entries) {
      if (entry.value.text.trim().isNotEmpty) {
        _selectedAnswers[entry.key] = entry.value.text.trim();
      }
    }

    // Check unanswered questions
    if (!isAutoSubmit) {
      final unansweredCount = _questions
          .where((q) =>
              !_selectedAnswers.containsKey(q.id) ||
              _selectedAnswers[q.id]!.trim().isEmpty)
          .length;

      if (unansweredCount > 0) {
        final confirm = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            backgroundColor: cardSurface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
            ),
            title: Text(
              _ExamStrings.get(lang, 'unanswered'),
              style: const TextStyle(
                color: textDark,
                fontSize: 16,
                fontWeight: FontWeight.w900,
              ),
            ),
            content: Text(
              _ExamStrings.get(lang, 'unansweredWarning',
                  params: {'count': '$unansweredCount'}),
              style: const TextStyle(
                color: textMuted,
                fontSize: 12,
                height: 1.4,
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(
                  _ExamStrings.get(lang, 'reviewQuestions'),
                  style: const TextStyle(
                    color: textMuted,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: brandPrimary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(
                  _ExamStrings.get(lang, 'confirmSubmit'),
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
        );
        if (confirm != true) return;
      }
    }

    setState(() => _isSubmitting = true);
    _examTimer?.cancel();

    try {
      int earnedMcqPoints = 0;
      int totalMcqPoints = 0;
      bool hasDescriptive = false;

      // Grade Multiple Choice questions
      for (var q in _questions) {
        if (q.isMultipleChoice) {
          totalMcqPoints += q.points;
          final answer = _selectedAnswers[q.id]?.trim().toUpperCase();
          final correct = q.correctOption?.trim().toUpperCase();
          if (answer != null && answer == correct) {
            earnedMcqPoints += q.points;
          }
        } else {
          hasDescriptive = true;
        }
      }

      final passingScore = (_quizInfo?['passing_score'] ?? 50) as int;
      final calculatedPassed = earnedMcqPoints >= passingScore;
      final finalStatus = hasDescriptive ? 'pending_review' : 'graded';

      // Grade classification
      String grade = 'A';
      if (earnedMcqPoints >= 90) {
        grade = 'A+';
      } else if (earnedMcqPoints >= 80) {
        grade = 'A';
      } else if (earnedMcqPoints >= 70) {
        grade = 'B';
      } else if (earnedMcqPoints >= 60) {
        grade = 'C';
      } else {
        grade = 'F';
      }

      // 1. Insert into quiz_attempts
      final attemptRes = await supabase
          .from('quiz_attempts')
          .insert({
            'quiz_id': widget.quizId,
            'student_id': user.id,
            'score': earnedMcqPoints,
            'is_passed': calculatedPassed,
            'status': finalStatus,
            'letter_grade': hasDescriptive ? null : grade,
          })
          .select('id')
          .single();

      final attemptId = attemptRes['id'];

      // 2. Insert individual question answers into quiz_student_answers
      final List<Map<String, dynamic>> answersPayload = [];
      for (var q in _questions) {
        final answerText = _selectedAnswers[q.id]?.trim() ?? 'No Answer';
        bool? isCorrect;
        int pointsEarned = 0;

        if (q.isMultipleChoice) {
          final isMatch = answerText.toUpperCase() ==
              (q.correctOption?.trim().toUpperCase() ?? '');
          isCorrect = isMatch;
          pointsEarned = isMatch ? q.points : 0;
        } else {
          isCorrect = null;
          pointsEarned = 0; // Teacher will grade
        }

        answersPayload.add({
          'attempt_id': attemptId,
          'question_id': q.id,
          'student_answer_text': answerText,
          'points_earned': pointsEarned,
          'is_correct': isCorrect,
        });
      }

      await supabase.from('quiz_student_answers').insert(answersPayload);

      if (mounted) {
        setState(() {
          _earnedMcqPoints = earnedMcqPoints;
          _totalPossibleMcqPoints = totalMcqPoints;
          _hasDescriptive = hasDescriptive;
          _isPassed = calculatedPassed;
          _calculatedGrade = grade;
          _isSubmitted = true;
          _isSubmitting = false;
        });
      }
    } catch (e) {
      debugPrint('Failed to submit exam paper: $e');
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  void _scrollToQuestion(int index) {
    setState(() => _currentQuestionIndex = index);
    if (_scrollController.hasClients) {
      final target = (index * 260.0)
          .clamp(0.0, _scrollController.position.maxScrollExtent);
      _scrollController.animateTo(
        target,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: LanguageService.instance.localeNotifier,
      builder: (context, currentLocale, _) {
        final lang = currentLocale.languageCode;
        final isRtl = LanguageService.isRtl(lang);

        if (_isLoading) {
          return Directionality(
            textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
            child: Scaffold(
              backgroundColor: surfaceWhite,
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircularProgressIndicator(
                      color: brandPrimary,
                      strokeWidth: 2.5,
                    ),
                    const SizedBox(height: 14),
                    Text(
                      _ExamStrings.get(lang, 'preparingExam'),
                      style: const TextStyle(
                        color: textMuted,
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        if (_isSubmitted) {
          return Directionality(
            textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
            child: _buildSuccessView(lang, isRtl),
          );
        }

        final answeredCount = _selectedAnswers.values
            .where((v) => v.trim().isNotEmpty)
            .length;
        final progressRatio = _questions.isNotEmpty
            ? answeredCount / _questions.length
            : 0.0;
        final screenWidth = MediaQuery.of(context).size.width;
        final isTablet = screenWidth >= 800;

        return Directionality(
          textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
          child: Scaffold(
            backgroundColor: surfaceWhite,
            body: SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: isTablet
                      ? Column(
                          children: [
                            // 1. DISTRACTION-FREE EXAM HEADER & COUNTDOWN TIMER
                            _buildExamHeader(
                                lang, answeredCount, progressRatio),

                            // 2. SPLIT WORKSPACE: LEFT QUESTION NAVIGATOR + RIGHT QUESTIONS FEED
                            Expanded(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Left Navigator Sidebar
                                  SizedBox(
                                    width: 300,
                                    child: _buildTabletNavigatorSidebar(
                                        lang, isRtl, answeredCount),
                                  ),
                                  const VerticalDivider(
                                    width: 1,
                                    thickness: 1,
                                    color: cardBorder,
                                  ),
                                  // Right Questions Feed
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Expanded(
                                          child: _questions.isNotEmpty
                                              ? ListView.separated(
                                                  controller: _scrollController,
                                                  padding:
                                                      const EdgeInsets.fromLTRB(
                                                          20, 16, 20, 30),
                                                  physics:
                                                      const BouncingScrollPhysics(),
                                                  itemCount: _questions.length,
                                                  separatorBuilder: (_, _) =>
                                                      const SizedBox(
                                                          height: 18),
                                                  itemBuilder:
                                                      (context, index) {
                                                    final q = _questions[index];
                                                    return _buildQuestionCard(
                                                        q, index, lang, isRtl);
                                                  },
                                                )
                                              : const SizedBox.shrink(),
                                        ),
                                        _buildBottomActionBar(lang, isRtl),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            // 1. DISTRACTION-FREE EXAM HEADER & COUNTDOWN TIMER
                            _buildExamHeader(
                                lang, answeredCount, progressRatio),

                            // 2. INTERACTIVE QUESTION NAVIGATION STRIP
                            _buildQuestionNavStrip(),

                            // 3. MAIN QUESTION CARDS FEED
                            Expanded(
                              child: _questions.isNotEmpty
                                  ? ListView.separated(
                                      controller: _scrollController,
                                      padding: const EdgeInsets.fromLTRB(
                                          16, 12, 16, 30),
                                      physics: const BouncingScrollPhysics(),
                                      itemCount: _questions.length,
                                      separatorBuilder: (_, _) =>
                                          const SizedBox(height: 18),
                                      itemBuilder: (context, index) {
                                        final q = _questions[index];
                                        return _buildQuestionCard(
                                            q, index, lang, isRtl);
                                      },
                                    )
                                  : const SizedBox.shrink(),
                            ),

                            // 4. PERSISTENT SUBMIT & ACTION BAR
                            _buildBottomActionBar(lang, isRtl),
                          ],
                        ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // ============================================================================
  // ⏱️ 1. EXAM HEADER WITH LIVE COUNTDOWN TIMER
  // ============================================================================

  Widget _buildExamHeader(String lang, int answeredCount, double progressRatio) {
    final quizTitle = _quizInfo?['title']?.toString() ?? 'Final Exam';
    final isChance =
        (_quizInfo?['quiz_type'] ?? '').toString().toLowerCase() == 'chance';
    final isWarningTimer = _secondsLeft <= 180; // Under 3 mins

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
      decoration: const BoxDecoration(
        color: cardSurface,
        border: Border(
          bottom: BorderSide(color: cardBorder, width: 1.2),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Exit confirmation button
              GestureDetector(
                onTap: () => _showExitConfirmation(lang),
                child: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: surfaceWhite,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: cardBorder),
                  ),
                  child: const Icon(
                    Icons.close_rounded,
                    color: textDark,
                    size: 18,
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Title and Chance Tag
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            quizTitle,
                            style: const TextStyle(
                              color: textDark,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w900,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (isChance) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: amberGold.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              'CHANCE ⚡',
                              style: TextStyle(
                                color: amberGold,
                                fontSize: 8.5,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${_ExamStrings.get(lang, 'answered')}: $answeredCount / ${_questions.length}',
                      style: const TextStyle(
                        color: textMuted,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),

              // Live Countdown Timer Badge
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: isWarningTimer
                      ? crimsonAlert.withValues(alpha: 0.12)
                      : brandPrimary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isWarningTimer ? crimsonAlert : brandPrimary,
                    width: 1.2,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.timer_rounded,
                      size: 15,
                      color: isWarningTimer ? crimsonAlert : brandPrimary,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      _formattedTime,
                      style: TextStyle(
                        color: isWarningTimer ? crimsonAlert : brandPrimary,
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Linear Progress Bar
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progressRatio.clamp(0.0, 1.0),
              backgroundColor: cardBorder,
              valueColor: const AlwaysStoppedAnimation<Color>(brandPrimary),
              minHeight: 5,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================================
  // 🧭 2. QUESTION QUICK NAVIGATION STRIP
  // ============================================================================

  Widget _buildQuestionNavStrip() {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: const BoxDecoration(
        color: surfaceWhite,
        border: Border(
          bottom: BorderSide(color: cardBorder, width: 1),
        ),
      ),
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: _questions.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, idx) {
          final q = _questions[idx];
          final isAnswered = _selectedAnswers.containsKey(q.id) &&
              _selectedAnswers[q.id]!.trim().isNotEmpty;
          final isCurrent = _currentQuestionIndex == idx;

          return GestureDetector(
            onTap: () => _scrollToQuestion(idx),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isAnswered
                    ? emeraldActive
                    : (isCurrent ? brandPrimary : cardSurface),
                border: Border.all(
                  color: isCurrent
                      ? brandPrimary
                      : (isAnswered ? emeraldActive : cardBorder),
                  width: 1.5,
                ),
                boxShadow: isCurrent
                    ? [
                        BoxShadow(
                          color: brandPrimary.withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ]
                    : null,
              ),
              alignment: Alignment.center,
              child: Text(
                '${idx + 1}',
                style: TextStyle(
                  color: (isAnswered || isCurrent) ? Colors.white : textDark,
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTabletNavigatorSidebar(
      String lang, bool isRtl, int answeredCount) {
    return Container(
      color: cardSurface,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: brandPrimary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.grid_view_rounded,
                  color: brandPrimary,
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _ExamStrings.get(lang, 'questionNav'),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                        color: textDark,
                      ),
                    ),
                    Text(
                      '${_ExamStrings.get(lang, 'answered')}: $answeredCount / ${_questions.length}',
                      style: const TextStyle(
                        fontSize: 11,
                        color: textMuted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Question Grid
          Expanded(
            child: GridView.builder(
              physics: const BouncingScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 1,
              ),
              itemCount: _questions.length,
              itemBuilder: (context, idx) {
                final q = _questions[idx];
                final isAnswered = _selectedAnswers.containsKey(q.id) &&
                    _selectedAnswers[q.id]!.trim().isNotEmpty;
                final isCurrent = _currentQuestionIndex == idx;

                return GestureDetector(
                  onTap: () => _scrollToQuestion(idx),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: isAnswered
                          ? emeraldActive
                          : (isCurrent ? brandPrimary : surfaceWhite),
                      border: Border.all(
                        color: isCurrent
                            ? brandPrimary
                            : (isAnswered ? emeraldActive : cardBorder),
                        width: 1.5,
                      ),
                      boxShadow: isCurrent
                          ? [
                              BoxShadow(
                                color: brandPrimary.withValues(alpha: 0.3),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ]
                          : null,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '${idx + 1}',
                      style: TextStyle(
                        color: (isAnswered || isCurrent)
                            ? Colors.white
                            : textDark,
                        fontSize: 13,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          // Legend
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: surfaceWhite,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: cardBorder),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(
                        color: emeraldActive,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _ExamStrings.get(lang, 'answered'),
                      style: const TextStyle(
                        fontSize: 11,
                        color: textDark,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: cardSurface,
                        shape: BoxShape.circle,
                        border: Border.all(color: cardBorder, width: 1.5),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _ExamStrings.get(lang, 'unanswered'),
                      style: const TextStyle(
                        fontSize: 11,
                        color: textMuted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================================
  // 📝 3. QUESTION CARD (MULTIPLE CHOICE VS DESCRIPTIVE ESSAY)
  // ============================================================================

  Widget _buildQuestionCard(
      QuestionItem q, int index, String lang, bool isRtl) {
    final isDescriptive = q.isDescriptive;
    final options = q.choiceOptions;
    final currentAnswer = _selectedAnswers[q.id];

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: cardBorder, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.025),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Question Header: Index, Format Tag, Points
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Index Circle
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: brandPrimary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(
                    color: brandPrimary,
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const SizedBox(width: 8),

              // Format Badge (4-Choice vs Descriptive)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: isDescriptive
                      ? amberGold.withValues(alpha: 0.12)
                      : const Color(0xFF6366F1).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isDescriptive
                          ? Icons.edit_note_rounded
                          : Icons.format_list_bulleted_rounded,
                      size: 13,
                      color: isDescriptive
                          ? const Color(0xFFD97706)
                          : const Color(0xFF4F46E5),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      isDescriptive
                          ? _ExamStrings.get(lang, 'descriptiveQuestion')
                          : _ExamStrings.get(lang, 'mcqQuestion'),
                      style: TextStyle(
                        color: isDescriptive
                            ? const Color(0xFFD97706)
                            : const Color(0xFF4F46E5),
                        fontSize: 9.5,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),

              // Points Pill
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3.5),
                decoration: BoxDecoration(
                  color: surfaceWhite,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: cardBorder),
                ),
                child: Text(
                  '${q.points} ${_ExamStrings.get(lang, 'pts')}',
                  style: const TextStyle(
                    color: textMuted,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Question Prompt Text
          Text(
            q.questionText,
            style: const TextStyle(
              color: textDark,
              fontSize: 14.5,
              fontWeight: FontWeight.w900,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 16),

          // Render Options or Descriptive Essay Input
          if (isDescriptive) ...[
            _buildDescriptiveInput(q, lang),
          ] else ...[
            ...options.map((opt) {
              final optKey = opt['key']!;
              final optText = opt['text']!;
              final isSelected = currentAnswer == optKey;

              return _buildChoiceOptionTile(
                qId: q.id,
                letter: optKey,
                text: optText,
                isSelected: isSelected,
              );
            }),
          ],
        ],
      ),
    );
  }

  // ============================================================================
  // 🔘 4-CHOICE OPTION TILE (A, B, C, D)
  // ============================================================================

  Widget _buildChoiceOptionTile({
    required String qId,
    required String letter,
    required String text,
    required bool isSelected,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GestureDetector(
        onTap: () {
          HapticFeedback.lightImpact();
          setState(() {
            _selectedAnswers[qId] = letter;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: isSelected
                ? brandPrimary.withValues(alpha: 0.08)
                : surfaceWhite,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? brandPrimary : cardBorder,
              width: isSelected ? 1.5 : 1.2,
            ),
          ),
          child: Row(
            children: [
              // Letter Badge (A, B, C, D)
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: isSelected ? brandPrimary : cardSurface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isSelected ? brandPrimary : cardBorder,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  letter,
                  style: TextStyle(
                    color: isSelected ? Colors.white : textDark,
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Option Text
              Expanded(
                child: Text(
                  text,
                  style: TextStyle(
                    color: isSelected ? brandPrimary : textDark,
                    fontSize: 12.5,
                    fontWeight:
                        isSelected ? FontWeight.w800 : FontWeight.w600,
                    height: 1.35,
                  ),
                ),
              ),

              // Selection Radio Indicator
              Icon(
                isSelected
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: isSelected ? brandPrimary : textMuted,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================================
  // ✍️ DESCRIPTIVE ESSAY INPUT (WITH WORD COUNTER)
  // ============================================================================

  Widget _buildDescriptiveInput(QuestionItem q, String lang) {
    final controller = _descriptiveControllers[q.id];
    final text = controller?.text ?? '';
    final words = text.trim().isEmpty ? 0 : text.trim().split(RegExp(r'\s+')).length;
    final chars = text.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: surfaceWhite,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: cardBorder, width: 1.4),
          ),
          child: TextField(
            controller: controller,
            maxLines: 6,
            minLines: 4,
            style: const TextStyle(
              color: textDark,
              fontSize: 13,
              fontWeight: FontWeight.w500,
              height: 1.5,
            ),
            onChanged: (val) {
              setState(() {
                _selectedAnswers[q.id] = val;
              });
            },
            decoration: InputDecoration(
              hintText: _ExamStrings.get(lang, 'writeDescriptiveAnswer'),
              hintStyle: const TextStyle(
                color: textMuted,
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
              ),
              contentPadding: const EdgeInsets.all(16),
              border: InputBorder.none,
            ),
          ),
        ),
        const SizedBox(height: 6),

        // Live Counter & Clear Button
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _ExamStrings.get(lang, 'wordCount', params: {
                'words': '$words',
                'chars': '$chars',
              }),
              style: const TextStyle(
                color: textMuted,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (text.isNotEmpty)
              GestureDetector(
                onTap: () {
                  controller?.clear();
                  setState(() {
                    _selectedAnswers.remove(q.id);
                  });
                },
                child: Text(
                  _ExamStrings.get(lang, 'clearAnswer'),
                  style: const TextStyle(
                    color: crimsonAlert,
                    fontSize: 10.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }

  // ============================================================================
  // 🚀 4. PERSISTENT SUBMIT & ACTION BAR
  // ============================================================================

  Widget _buildBottomActionBar(String lang, bool isRtl) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: cardSurface,
        border: Border(
          top: BorderSide(color: cardBorder, width: 1.2),
        ),
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: brandPrimary,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          onPressed: _isSubmitting ? null : () => _handleSubmitExam(),
          child: _isSubmitting
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2.5,
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.send_rounded, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      _ExamStrings.get(lang, 'submitExamPaper'),
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  // ============================================================================
  // 🎉 5. SUBMISSION RESULT & VICTORY SCREEN
  // ============================================================================

  Widget _buildSuccessView(String lang, bool isRtl) {
    final passingScore = (_quizInfo?['passing_score'] ?? 50) as int;
    final isChanceEligible = !_isPassed && !_hasDescriptive;

    return Scaffold(
      backgroundColor: surfaceWhite,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            physics: const BouncingScrollPhysics(),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Celebration Icon
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: _isPassed
                        ? emeraldActive.withValues(alpha: 0.12)
                        : brandPrimary.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _isPassed
                        ? Icons.workspace_premium_rounded
                        : Icons.assignment_turned_in_rounded,
                    size: 52,
                    color: _isPassed ? emeraldActive : brandPrimary,
                  ),
                ),
                const SizedBox(height: 18),

                // Title
                Text(
                  _ExamStrings.get(lang, 'examSubmittedTitle'),
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),

                // Description
                Text(
                  _ExamStrings.get(lang, 'examSubmittedDesc'),
                  style: const TextStyle(
                    color: textMuted,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    height: 1.45,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),

                // Result Summary Card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: cardSurface,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: cardBorder),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.03),
                        blurRadius: 14,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // MCQ Score
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _ExamStrings.get(lang, 'scoreEarned'),
                            style: const TextStyle(
                              color: textDark,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            '$_earnedMcqPoints / $_totalPossibleMcqPoints',
                            style: const TextStyle(
                              color: brandPrimary,
                              fontSize: 15,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                      const Divider(color: cardBorder, height: 20),

                      // Pass Mark
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _ExamStrings.get(lang, 'passMark'),
                            style: const TextStyle(
                              color: textMuted,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '$passingScore%',
                            style: const TextStyle(
                              color: textDark,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      if (_hasDescriptive) ...[
                        const Divider(color: cardBorder, height: 20),
                        Row(
                          children: [
                            const Icon(
                              Icons.pending_actions_rounded,
                              size: 16,
                              color: amberGold,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                _ExamStrings.get(lang, 'awaitingReview'),
                                style: const TextStyle(
                                  color: Color(0xFFD97706),
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ] else ...[
                        const Divider(color: cardBorder, height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _ExamStrings.get(lang, 'gradeEarned'),
                              style: const TextStyle(
                                color: textDark,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: _isPassed
                                    ? emeraldActive.withValues(alpha: 0.12)
                                    : crimsonAlert.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                _calculatedGrade,
                                style: TextStyle(
                                  color: _isPassed
                                      ? emeraldActive
                                      : crimsonAlert,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],

                      if (isChanceEligible) ...[
                        const Divider(color: cardBorder, height: 20),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: amberGold.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                                color: amberGold.withValues(alpha: 0.3)),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.bolt_rounded,
                                color: amberGold,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  _ExamStrings.get(lang, 'needChanceExam'),
                                  style: const TextStyle(
                                    color: Color(0xFFB45309),
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 28),

                // Return to Exam Center Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: brandPrimary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      _ExamStrings.get(lang, 'returnToCenter'),
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showExitConfirmation(String lang) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: cardSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),
        title: Text(
          _ExamStrings.get(lang, 'exitConfirmTitle'),
          style: const TextStyle(
            color: textDark,
            fontSize: 16,
            fontWeight: FontWeight.w900,
          ),
        ),
        content: Text(
          _ExamStrings.get(lang, 'exitConfirmDesc'),
          style: const TextStyle(
            color: textMuted,
            fontSize: 12,
            height: 1.4,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              _ExamStrings.get(lang, 'stay'),
              style: const TextStyle(
                color: brandPrimary,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context);
            },
            child: Text(
              _ExamStrings.get(lang, 'exit'),
              style: const TextStyle(
                color: crimsonAlert,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}