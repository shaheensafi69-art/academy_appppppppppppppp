import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/services/language_service.dart';
import 'student_quiz_detail_screen.dart';

// ============================================================================
// 🌍 MULTILINGUAL STRINGS FOR STUDENT QUIZZES & EXAMS DASHBOARD (19 LANGUAGES)
// ============================================================================

class _QuizStrings {
  static const Map<String, Map<String, String>> _dict = {
    'en': {
      'examinationCenter': 'Examination & Testing Center',
      'centerSubtitle': 'Official academic exams, midterms, finals & chance tests',
      'totalExams': 'Total Exams',
      'passed': 'Passed',
      'chanceExams': 'Chance Exams',
      'pending': 'Pending',
      'searchHint': 'Search exams by title, course or instructor...',
      'allExams': 'All Exams',
      'regularExams': 'Regular Exams',
      'chanceTab': 'Chance Exams ⚡',
      'completedTab': 'Completed & Graded',
      'passMark': 'Pass Mark',
      'descriptiveAndMCQ': 'MCQ & Descriptive',
      'mcqOnly': '4-Choice MCQ',
      'descriptiveOnly': 'Descriptive Essay',
      'startExam': 'Start Exam',
      'takeChanceExam': 'Take Chance Exam ⚡',
      'viewResults': 'View Grade',
      'statusPassed': 'Passed Officially',
      'statusFailed': 'Failed - Chance Needed',
      'underReview': 'Awaiting Teacher Review',
      'grade': 'Grade',
      'noExamsFound': 'No exams found matching your filter.',
      'loadingExams': 'SYNCHRONIZING EXAMINATION PAPERS...',
      'chanceBadge': 'CHANCE EXAM • RETAKE',
      'regularBadge': 'OFFICIAL EXAM',
      'instructor': 'Instructor',
      'reviewNotice': 'Descriptive answers sent to faculty for manual evaluation',
    },
    'fa': {
      'examinationCenter': 'مرکز امتحانات و ارزیابی نهایی',
      'centerSubtitle': 'آزمون‌های رسمی، میان‌ترم، پایان‌ترم و امتحانات چانس آکادمی',
      'totalExams': 'کل آزمون‌ها',
      'passed': 'پاس شده',
      'chanceExams': 'امتحان چانس',
      'pending': 'در انتظار',
      'searchHint': 'جستجوی آزمون با عنوان، نام دوره یا استاد...',
      'allExams': 'همه آزمون‌ها',
      'regularExams': 'امتحانات اصلی',
      'chanceTab': 'امتحانات چانس ⚡',
      'completedTab': 'تصحیح شده و کارنامه',
      'passMark': 'نمره قبولی',
      'descriptiveAndMCQ': 'تستی ۴ جوابه و تشریحی',
      'mcqOnly': 'سوالات ۴ جوابه',
      'descriptiveOnly': 'سوالات تشریحی',
      'startExam': 'شروع آزمون',
      'takeChanceExam': 'شرکت در امتحان چانس ⚡',
      'viewResults': 'مشاهده کارنامه',
      'statusPassed': 'پاس شده رسمی ✅',
      'statusFailed': 'ناکام - نیاز به چانس ❌',
      'underReview': 'در انتظار تصحیح استاد ⏳',
      'grade': 'گرید نهایی',
      'noExamsFound': 'هیچ آزمونی در این بخش یافت نشد.',
      'loadingExams': 'در حال بارگذاری دفاتر امتحانی و آزمون‌ها...',
      'chanceBadge': 'امتحان چانس • دور دوم',
      'regularBadge': 'امتحان اصلی صنف',
      'instructor': 'استاد صنف',
      'reviewNotice': 'پاسخ‌های تشریحی جهت بررسی دقیق به استاد مربوطه ارجاع شده است',
    },
    'ps': {
      'examinationCenter': 'د آزموینو او ارزونې مرکز',
      'centerSubtitle': 'د اکاډمۍ رسمي آزموینې، منځنۍ، وروستۍ او د چانس آزموینې',
      'totalExams': 'ټولې آزموینې',
      'passed': 'کامیاب شوي',
      'chanceExams': 'د چانس آزموینې',
      'pending': 'پاتې آزموینې',
      'searchHint': 'آزموینه د کورس یا استاد په نوم وپلټئ...',
      'allExams': 'ټولې آزموینې',
      'regularExams': 'اصلي آزموینې',
      'chanceTab': 'د چانس آزموینې ⚡',
      'completedTab': 'بشپړ شوي او پایلې',
      'passMark': 'د بریا نمره',
      'descriptiveAndMCQ': 'څلور ځوابه او تشریحي',
      'mcqOnly': 'څلور ځوابه سوالونه',
      'descriptiveOnly': 'تشریحي پوښتنې',
      'startExam': 'آزموینه پیل کړئ',
      'takeChanceExam': 'په چانس آزموینه کې ګډون ⚡',
      'viewResults': 'کارنامه کتل',
      'statusPassed': 'کامیاب شوی ✅',
      'statusFailed': 'ناکام - چانس ته اړتیا ❌',
      'underReview': 'د استاد کتنې ته انتظار ⏳',
      'grade': 'وروستۍ نمره',
      'noExamsFound': 'په دې برخه کې کومه آزموینه ونه موندل شوه.',
      'loadingExams': 'د آزموینو پاڼې راوستل کیږي...',
      'chanceBadge': 'د چانس آزموینه • دویم پړاو',
      'regularBadge': 'د ټولګي اصلي آزموینه',
      'instructor': 'استاد',
      'reviewNotice': 'تشریحي ځوابونه استاد ته د کتنې لپاره استول شوي دي',
    },
    'ar': {
      'examinationCenter': 'مركز الاختبارات والتقييم الأكاديمي',
      'centerSubtitle': 'الاختبارات الرسمية والنهائية واختبارات الدور الثاني (الفرصة)',
      'totalExams': 'إجمالي الامتحانات',
      'passed': 'ناجح',
      'chanceExams': 'امتحانات الفرصة',
      'pending': 'قيد الانتظار',
      'searchHint': 'ابحث عن الامتحانات باسم الدورة أو المحاضر...',
      'allExams': 'جميع الامتحانات',
      'regularExams': 'الامتحانات الأساسية',
      'chanceTab': 'امتحانات الفرصة ⚡',
      'completedTab': 'المكتملة والنتائج',
      'passMark': 'درجة النجاح',
      'descriptiveAndMCQ': 'اختيارات ومقالي',
      'mcqOnly': 'اختيار من متعدد',
      'descriptiveOnly': 'أسئلة مقالية',
      'startExam': 'بدء الاختبار',
      'takeChanceExam': 'دخول اختبار الفرصة ⚡',
      'viewResults': 'عرض النتيجة',
      'statusPassed': 'ناجح معتمد ✅',
      'statusFailed': 'راسب - بحاجة لفرصة ❌',
      'underReview': 'بانتظار تصحيح الأستاذ ⏳',
      'grade': 'التقدير',
      'noExamsFound': 'لم يتم العثور على امتحانات في هذا القسم.',
      'loadingExams': 'جارٍ تحميل دفاتر الامتحانات والأسئلة...',
      'chanceBadge': 'اختبار فرصة • دور ثانٍ',
      'regularBadge': 'اختبار أساسي',
      'instructor': 'المحاضر',
      'reviewNotice': 'تم إرسال الإجابات المقالية للأستاذ للتقييم اليدوي',
    },
    'ru': {
      'examinationCenter': 'Центр экзаменов и тестирования',
      'centerSubtitle': 'Официальные экзамены, итоговые тесты и пересдачи (Chance)',
      'totalExams': 'Всего тестов',
      'passed': 'Сдано',
      'chanceExams': 'Пересдачи',
      'pending': 'Ожидают',
      'searchHint': 'Поиск тестов по курсу или преподавателю...',
      'allExams': 'Все тесты',
      'regularExams': 'Основные',
      'chanceTab': 'Пересдачи ⚡',
      'completedTab': 'Завершенные',
      'passMark': 'Проходной балл',
      'descriptiveAndMCQ': 'Тесты и эссе',
      'mcqOnly': 'Тестовые вопросы',
      'descriptiveOnly': 'Развернутые ответы',
      'startExam': 'Начать экзамен',
      'takeChanceExam': 'Сдать пересдачу ⚡',
      'viewResults': 'Посмотреть оценку',
      'statusPassed': 'Успешно сдан ✅',
      'statusFailed': 'Не сдан - нужен шанс ❌',
      'underReview': 'На проверке у учителя ⏳',
      'grade': 'Оценка',
      'noExamsFound': 'В этом разделе тестов не найдено.',
      'loadingExams': 'Загрузка экзаменационных материалов...',
      'chanceBadge': 'ПЕРЕСДАЧА • 2-Й ЭТАП',
      'regularBadge': 'ОСНОВНОЙ ЭКЗАМЕН',
      'instructor': 'Преподаватель',
      'reviewNotice': 'Развернутые ответы переданы преподавателю на проверку',
    },
    'tr': {
      'examinationCenter': 'Sınav ve Değerlendirme Merkezi',
      'centerSubtitle': 'Resmi akademik sınavlar, finaller ve bütünleme (şans) sınavları',
      'totalExams': 'Toplam Sınav',
      'passed': 'Geçti',
      'chanceExams': 'Bütünleme',
      'pending': 'Beklemede',
      'searchHint': 'Kurs veya eğitmene göre sınav ara...',
      'allExams': 'Tüm Sınavlar',
      'regularExams': 'Ana Sınavlar',
      'chanceTab': 'Bütünleme ⚡',
      'completedTab': 'Tamamlananlar',
      'passMark': 'Geçme Notu',
      'descriptiveAndMCQ': 'Çoktan Seçmeli & Klasik',
      'mcqOnly': 'Çoktan Seçmeli',
      'descriptiveOnly': 'Klasik Yazılı',
      'startExam': 'Sınava Başla',
      'takeChanceExam': 'Bütünlemeye Gir ⚡',
      'viewResults': 'Sonucu Gör',
      'statusPassed': 'Başarıyla Geçti ✅',
      'statusFailed': 'Kaldı - Bütünleme Gerekli ❌',
      'underReview': 'Öğretmen Değerlendirmesinde ⏳',
      'grade': 'Harf Notu',
      'noExamsFound': 'Bu kategoride sınav bulunamadı.',
      'loadingExams': 'Sınav kağıtları yükleniyor...',
      'chanceBadge': 'BÜTÜNLEME • 2. ŞANS',
      'regularBadge': 'RESMİ SINAV',
      'instructor': 'Eğitmen',
      'reviewNotice': 'Klasik cevaplar değerlendirme için eğitmene iletildi',
    },
  };

  static String get(String langCode, String key) {
    final lang = _dict.containsKey(langCode) ? langCode : 'en';
    return _dict[lang]?[key] ?? _dict['en']?[key] ?? key;
  }
}

// ============================================================================
// 📋 QUIZ ITEM MODEL
// ============================================================================

class QuizItem {
  final String id;
  final String courseId;
  final String courseName;
  final String? courseThumbnail;
  final String instructorName;
  final String title;
  final String quizType; // "regular", "chance"
  final int passingScore;
  final String status; // "ready", "pending_review", "graded"
  final double? score;
  final String? letterGrade;
  final bool? isPassed;
  final String? attemptedAt;
  final String? teacherFeedback;

  QuizItem({
    required this.id,
    required this.courseId,
    required this.courseName,
    this.courseThumbnail,
    required this.instructorName,
    required this.title,
    required this.quizType,
    required this.passingScore,
    required this.status,
    this.score,
    this.letterGrade,
    this.isPassed,
    this.attemptedAt,
    this.teacherFeedback,
  });

  bool get isChance => quizType.toLowerCase() == 'chance';
}

// ============================================================================
// 🌟 STUDENT QUIZZES DASHBOARD SCREEN
// ============================================================================

class StudentQuizzesScreen extends StatefulWidget {
  const StudentQuizzesScreen({super.key});

  @override
  State<StudentQuizzesScreen> createState() => _StudentQuizzesScreenState();
}

class _StudentQuizzesScreenState extends State<StudentQuizzesScreen> {
  final supabase = Supabase.instance.client;
  final TextEditingController _searchController = TextEditingController();

  bool _isLoading = true;
  String _selectedFilter = 'all'; // "all", "regular", "chance", "completed"
  String _searchQuery = '';

  List<QuizItem> _allQuizzes = [];

  final Map<String, int> _stats = {
    'total': 0,
    'passed': 0,
    'chance': 0,
    'pending': 0,
  };

  // Luxury Brand Tokens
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
    _fetchQuizzesData();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _fetchQuizzesData() async {
    setState(() => _isLoading = true);

    try {
      final user = supabase.auth.currentUser;
      final userId = user?.id;

      // 1. Fetch all active quizzes joined with course & class group metadata
      final quizzesRes = await supabase
          .from('quizzes')
          .select('''
            id,
            title,
            passing_score,
            quiz_type,
            class_group_id,
            course_id,
            is_active,
            created_at,
            courses(id, title, category, thumbnail_url, instructor_name),
            class_groups(id, class_name)
          ''')
          .eq('is_active', true)
          .order('created_at', ascending: false);

      final List<dynamic> rawQuizzes = (quizzesRes as List<dynamic>?) ?? [];

      // 2. Fetch user's previous attempts for all quizzes
      List<dynamic> userAttempts = [];
      if (userId != null) {
        final attemptsRes = await supabase
            .from('quiz_attempts')
            .select('''
              id,
              quiz_id,
              score,
              is_passed,
              status,
              letter_grade,
              attempted_at,
              teacher_general_feedback
            ''')
            .eq('student_id', userId)
            .order('attempted_at', ascending: false);

        userAttempts = (attemptsRes as List<dynamic>?) ?? [];
      }

      int passedCount = 0;
      int chanceCount = 0;
      int pendingCount = 0;
      final List<QuizItem> parsedList = [];

      for (var q in rawQuizzes) {
        final qId = q['id']?.toString() ?? '';
        final qType = (q['quiz_type'] ?? 'regular').toString().toLowerCase();

        // Course details
        final courseObj = q['courses'];
        final courseData = courseObj is List
            ? (courseObj.isNotEmpty ? courseObj[0] : null)
            : courseObj;

        final courseName = courseData?['title']?.toString() ??
            q['class_groups']?['class_name']?.toString() ??
            'Safi Academy Course';

        final courseThumb = courseData?['thumbnail_url']?.toString();
        final instructor =
            courseData?['instructor_name']?.toString() ?? 'Faculty Mentor';

        // Check if student attempted this quiz
        dynamic attempt;
        try {
          attempt = userAttempts.firstWhere((a) => a['quiz_id'] == qId);
        } catch (_) {
          attempt = null;
        }

        String status = 'ready';
        double? score;
        String? letterGrade;
        bool? isPassed;
        String? attemptedAt;
        String? teacherFeedback;

        if (attempt != null) {
          final rawStatus = (attempt['status'] ?? 'pending_review').toString();
          score = ((attempt['score'] ?? 0) as num).toDouble();
          isPassed = attempt['is_passed'] as bool?;
          letterGrade = attempt['letter_grade']?.toString();
          attemptedAt = attempt['attempted_at']?.toString();
          teacherFeedback = attempt['teacher_general_feedback']?.toString();

          if (rawStatus == 'graded') {
            status = 'graded';
            if (isPassed == true) {
              passedCount++;
            }
          } else {
            status = 'pending_review';
          }
        } else {
          status = 'ready';
          pendingCount++;
        }

        if (qType == 'chance') {
          chanceCount++;
        }

        parsedList.add(
          QuizItem(
            id: qId,
            courseId: q['course_id']?.toString() ?? '',
            courseName: courseName,
            courseThumbnail: courseThumb,
            instructorName: instructor,
            title: q['title'] ?? 'Official Course Exam',
            quizType: qType,
            passingScore: (q['passing_score'] ?? 50) as int,
            status: status,
            score: score,
            letterGrade: letterGrade,
            isPassed: isPassed,
            attemptedAt: attemptedAt,
            teacherFeedback: teacherFeedback,
          ),
        );
      }

      if (mounted) {
        setState(() {
          _allQuizzes = parsedList;
          _stats['total'] = parsedList.length;
          _stats['passed'] = passedCount;
          _stats['chance'] = chanceCount;
          _stats['pending'] = pendingCount;
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading quizzes: $e');
      if (mounted) setState(() => _isLoading = false);
    }
  }

  List<QuizItem> _getFilteredQuizzes() {
    final query = _searchQuery.trim().toLowerCase();
    return _allQuizzes.where((quiz) {
      final matchesQuery = query.isEmpty ||
          quiz.title.toLowerCase().contains(query) ||
          quiz.courseName.toLowerCase().contains(query) ||
          quiz.instructorName.toLowerCase().contains(query);

      final matchesFilter = switch (_selectedFilter) {
        'regular' => !quiz.isChance,
        'chance' => quiz.isChance,
        'completed' => quiz.status == 'graded' || quiz.status == 'pending_review',
        _ => true,
      };

      return matchesQuery && matchesFilter;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: LanguageService.instance.localeNotifier,
      builder: (context, currentLocale, _) {
        final lang = currentLocale.languageCode;
        final isRtl = LanguageService.isRtl(lang);
        final filteredList = _getFilteredQuizzes();
        final screenWidth = MediaQuery.of(context).size.width;
        final isTablet = screenWidth >= 750;

        return Directionality(
          textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
          child: Scaffold(
            backgroundColor: surfaceWhite,
            body: _isLoading
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CircularProgressIndicator(
                          color: brandPrimary,
                          strokeWidth: 2.5,
                        ),
                        const SizedBox(height: 14),
                        Text(
                          _QuizStrings.get(lang, 'loadingExams'),
                          style: const TextStyle(
                            color: textMuted,
                            fontSize: 10,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ],
                    ),
                  )
                : RefreshIndicator(
                    color: brandPrimary,
                    backgroundColor: Colors.white,
                    onRefresh: _fetchQuizzesData,
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(
                        parent: BouncingScrollPhysics(),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // 1. ROYAL CURVED HEADER WITH SEARCH
                          _buildCurvedHeader(lang, isRtl),

                          const SizedBox(height: 16),

                          Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 1200),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // 2. PERFORMANCE & CHANCE EXAM METRICS
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16),
                                    child: _buildMetricsGrid(lang, isRtl),
                                  ),

                                  const SizedBox(height: 18),

                                  // 3. SEGMENTED FILTER CHIPS
                                  _buildFilterChipsRow(lang, isRtl),

                                  const SizedBox(height: 16),

                                  // 4. LIST / GRID OF EXAMS
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16),
                                    child: filteredList.isNotEmpty
                                        ? (isTablet
                                            ? GridView.builder(
                                                shrinkWrap: true,
                                                physics:
                                                    const NeverScrollableScrollPhysics(),
                                                gridDelegate:
                                                    SliverGridDelegateWithFixedCrossAxisCount(
                                                  crossAxisCount:
                                                      screenWidth >= 1100
                                                          ? 3
                                                          : 2,
                                                  mainAxisExtent: 230,
                                                  crossAxisSpacing: 14,
                                                  mainAxisSpacing: 14,
                                                ),
                                                itemCount: filteredList.length,
                                                itemBuilder: (context, index) {
                                                  final quiz =
                                                      filteredList[index];
                                                  return _buildQuizCard(
                                                      quiz, lang, isRtl);
                                                },
                                              )
                                            : ListView.separated(
                                                shrinkWrap: true,
                                                physics:
                                                    const NeverScrollableScrollPhysics(),
                                                itemCount: filteredList.length,
                                                separatorBuilder: (_, _) =>
                                                    const SizedBox(height: 14),
                                                itemBuilder: (context, index) {
                                                  final quiz =
                                                      filteredList[index];
                                                  return _buildQuizCard(
                                                      quiz, lang, isRtl);
                                                },
                                              ))
                                        : _buildEmptyState(lang),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 80),
                        ],
                      ),
                    ),
                  ),
          ),
        );
      },
    );
  }

  // ============================================================================
  // 💎 1. CURVED ROYAL HEADER
  // ============================================================================

  Widget _buildCurvedHeader(String lang, bool isRtl) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF3B28CC),
            Color(0xFF6C5CE7),
            Color(0xFF8B5CF6),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(34),
          bottomRight: Radius.circular(34),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x3D6C5CE7),
            blurRadius: 26,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Action Row
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.3),
                          width: 1,
                        ),
                      ),
                      child: const Icon(
                        Icons.arrow_back_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _QuizStrings.get(lang, 'examinationCenter'),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -0.3,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _QuizStrings.get(lang, 'centerSubtitle'),
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.8),
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.3),
                        width: 1,
                      ),
                    ),
                    child: const Icon(
                      Icons.military_tech_rounded,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // Floating Luxury Search Pill
              Container(
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 16,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 14),
                    const Icon(
                      Icons.search_rounded,
                      color: brandPrimary,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        onChanged: (val) {
                          setState(() => _searchQuery = val.trim());
                        },
                        style: const TextStyle(
                          color: textDark,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                        ),
                        decoration: InputDecoration(
                          hintText: _QuizStrings.get(lang, 'searchHint'),
                          hintStyle: const TextStyle(
                            color: textMuted,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                    if (_searchQuery.isNotEmpty)
                      IconButton(
                        icon: const Icon(
                          Icons.close_rounded,
                          color: textMuted,
                          size: 16,
                        ),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                      ),
                    const SizedBox(width: 6),
                  ],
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

  // ============================================================================
  // 📊 2. PERFORMANCE & CHANCE EXAM METRICS
  // ============================================================================

  Widget _buildMetricsGrid(String lang, bool isRtl) {
    return Row(
      children: [
        Expanded(
          child: _buildMetricTile(
            title: _QuizStrings.get(lang, 'totalExams'),
            value: '${_stats['total']}',
            icon: Icons.quiz_rounded,
            color: brandPrimary,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildMetricTile(
            title: _QuizStrings.get(lang, 'passed'),
            value: '${_stats['passed']}',
            icon: Icons.verified_rounded,
            color: emeraldActive,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildMetricTile(
            title: _QuizStrings.get(lang, 'chanceExams'),
            value: '${_stats['chance']}',
            icon: Icons.bolt_rounded,
            color: amberGold,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildMetricTile(
            title: _QuizStrings.get(lang, 'pending'),
            value: '${_stats['pending']}',
            icon: Icons.hourglass_top_rounded,
            color: const Color(0xFF0EA5E9),
          ),
        ),
      ],
    );
  }

  Widget _buildMetricTile({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: cardBorder, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 15, color: color),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w900,
              color: textDark,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: const TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w700,
              color: textMuted,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // ============================================================================
  // ⚡ 3. SEGMENTED FILTER CHIPS (REGULAR & CHANCE TAB)
  // ============================================================================

  Widget _buildFilterChipsRow(String lang, bool isRtl) {
    final filters = [
      {'id': 'all', 'label': _QuizStrings.get(lang, 'allExams')},
      {'id': 'regular', 'label': _QuizStrings.get(lang, 'regularExams')},
      {'id': 'chance', 'label': _QuizStrings.get(lang, 'chanceTab')},
      {'id': 'completed', 'label': _QuizStrings.get(lang, 'completedTab')},
    ];

    return SizedBox(
      height: 40,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: filters.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final f = filters[index];
          final fId = f['id'] as String;
          final isSelected = _selectedFilter == fId;
          final isChanceTab = fId == 'chance';

          return GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              setState(() => _selectedFilter = fId);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                gradient: isSelected
                    ? LinearGradient(
                        colors: isChanceTab
                            ? [const Color(0xFFF59E0B), const Color(0xFFD97706)]
                            : [const Color(0xFF8B5CF6), brandPrimary],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : null,
                color: isSelected ? null : cardSurface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected
                      ? (isChanceTab ? amberGold : brandPrimary)
                      : cardBorder,
                  width: 1.2,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: (isChanceTab ? amberGold : brandPrimary)
                              .withValues(alpha: 0.25),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ]
                    : null,
              ),
              child: Center(
                child: Text(
                  f['label'] as String,
                  style: TextStyle(
                    color: isSelected ? Colors.white : textDark,
                    fontSize: 11.5,
                    fontWeight:
                        isSelected ? FontWeight.w900 : FontWeight.w700,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ============================================================================
  // 📝 4. EXAM CARD COMPONENT (SUPPORTING CHANCE & DESCRIPTIVE/MCQ LOGIC)
  // ============================================================================

  Widget _buildQuizCard(QuizItem quiz, String lang, bool isRtl) {
    final isChance = quiz.isChance;
    final isGraded = quiz.status == 'graded';
    final isPendingReview = quiz.status == 'pending_review';
    final isPassed = quiz.isPassed ?? false;

    // Border highlights
    Color borderColor = cardBorder;
    if (isGraded) {
      borderColor = isPassed
          ? emeraldActive.withValues(alpha: 0.4)
          : crimsonAlert.withValues(alpha: 0.4);
    } else if (isChance) {
      borderColor = amberGold.withValues(alpha: 0.45);
    }

    return Container(
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: borderColor, width: 1.4),
        boxShadow: [
          BoxShadow(
            color: isChance
                ? amberGold.withValues(alpha: 0.08)
                : Colors.black.withValues(alpha: 0.025),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(22),
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => StudentQuizDetailScreen(quizId: quiz.id),
              ),
            ).then((_) => _fetchQuizzesData());
          },
          borderRadius: BorderRadius.circular(22),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Row: Course Pill & Badge (CHANCE vs REGULAR)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 9, vertical: 4),
                            decoration: BoxDecoration(
                              color: brandPrimary.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              quiz.courseName,
                              style: const TextStyle(
                                color: brandPrimary,
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),

                    // Exam Type Tag (CHANCE vs REGULAR)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 9, vertical: 4),
                      decoration: BoxDecoration(
                        gradient: isChance
                            ? const LinearGradient(
                                colors: [
                                  Color(0xFFF59E0B),
                                  Color(0xFFD97706)
                                ],
                              )
                            : null,
                        color: isChance
                            ? null
                            : brandPrimary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (isChance) ...[
                            const Icon(
                              Icons.bolt_rounded,
                              size: 11,
                              color: Colors.white,
                            ),
                            const SizedBox(width: 2),
                          ],
                          Text(
                            isChance
                                ? _QuizStrings.get(lang, 'chanceBadge')
                                : _QuizStrings.get(lang, 'regularBadge'),
                            style: TextStyle(
                              color: isChance ? Colors.white : brandPrimary,
                              fontSize: 9,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // Exam Title
                Text(
                  quiz.title,
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w900,
                    height: 1.3,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),

                // Instructor & Question Format Pill
                Row(
                  children: [
                    const Icon(
                      Icons.person_outline_rounded,
                      size: 13,
                      color: textMuted,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      quiz.instructorName,
                      style: const TextStyle(
                        color: textMuted,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 2.5),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0EA5E9).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        _QuizStrings.get(lang, 'descriptiveAndMCQ'),
                        style: const TextStyle(
                          color: Color(0xFF0284C7),
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // Bottom Result / Action Bar
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: surfaceWhite,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: cardBorder),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Status Label / Score
                      if (isGraded) ...[
                        Row(
                          children: [
                            Icon(
                              isPassed
                                  ? Icons.check_circle_rounded
                                  : Icons.cancel_rounded,
                              size: 16,
                              color:
                                  isPassed ? emeraldActive : crimsonAlert,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              isPassed
                                  ? _QuizStrings.get(lang, 'statusPassed')
                                  : _QuizStrings.get(lang, 'statusFailed'),
                              style: TextStyle(
                                color: isPassed ? emeraldActive : crimsonAlert,
                                fontSize: 11,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            if (quiz.letterGrade != null) ...[
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: cardSurface,
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(color: cardBorder),
                                ),
                                child: Text(
                                  '${quiz.letterGrade}',
                                  style: const TextStyle(
                                    color: textDark,
                                    fontSize: 9,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ] else if (isPendingReview) ...[
                        Row(
                          children: [
                            const Icon(
                              Icons.hourglass_bottom_rounded,
                              size: 15,
                              color: brandPrimary,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              _QuizStrings.get(lang, 'underReview'),
                              style: const TextStyle(
                                color: brandPrimary,
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ] else ...[
                        Text(
                          '${_QuizStrings.get(lang, 'passMark')}: ${quiz.passingScore}%',
                          style: const TextStyle(
                            color: textMuted,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],

                      // Action Button
                      if (quiz.status == 'ready') ...[
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                isChance ? amberGold : brandPrimary,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 9),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    StudentQuizDetailScreen(quizId: quiz.id),
                              ),
                            ).then((_) => _fetchQuizzesData());
                          },
                          child: Text(
                            isChance
                                ? _QuizStrings.get(lang, 'takeChanceExam')
                                : _QuizStrings.get(lang, 'startExam'),
                            style: const TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ] else ...[
                        OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: textDark,
                            side: const BorderSide(color: cardBorder),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    StudentQuizDetailScreen(quizId: quiz.id),
                              ),
                            ).then((_) => _fetchQuizzesData());
                          },
                          child: Text(
                            _QuizStrings.get(lang, 'viewResults'),
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(String lang) {
    return Container(
      padding: const EdgeInsets.all(36),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: cardBorder),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: brandPrimary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.assignment_turned_in_rounded,
              color: brandPrimary,
              size: 36,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            _QuizStrings.get(lang, 'noExamsFound'),
            style: const TextStyle(
              color: textDark,
              fontSize: 13,
              fontWeight: FontWeight.w800,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}