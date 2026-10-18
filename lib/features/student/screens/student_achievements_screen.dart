import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/services/language_service.dart';
import '../../../core/widgets/circular_country_flag.dart';
import 'certificates_screen.dart';
import 'certificates_detail_screen.dart';

/// 19-Language Dictionary for Achievements & Leaderboard Screen
class _AchievementStrings {
  static String get(String key, String langCode, {Map<String, String>? params}) {
    final Map<String, Map<String, String>> dict = {
      'en': {
        'pageTitle': 'Achievements & Hall of Fame',
        'subtitle': 'Global student rankings, milestones & verified credentials',
        'tabLeaderboard': 'Leaderboard',
        'tabBadges': 'Badges & Honors',
        'tabCertificates': 'Certificates',
        'myRank': 'Your Rank',
        'totalXp': 'Total Points',
        'globalRank': 'Global Rank #{rank}',
        'league': 'League',
        'diamondLeague': 'Diamond League',
        'goldLeague': 'Gold League',
        'silverLeague': 'Silver League',
        'bronzeLeague': 'Bronze League',
        'nextTier': 'Next Tier: {tier} ({points} XP needed)',
        'maxTier': 'Highest Academic Rank Achieved! 👑',
        'podiumTop3': 'Top Academic Scholars',
        'rankList': 'Global Ranking Board',
        'you': 'YOU',
        'scholar': 'Scholar',
        'unlocked': 'Unlocked ✓',
        'locked': 'Locked 🔒',
        'milestonesTitle': 'Academic Milestones',
        'milestonesSubtitle': 'Unlock badges as you complete courses and excel in exams',
        'specialAwards': 'Special Academic Honors',
        'specialAwardsDesc': 'Official recognitions awarded by faculty and administration',
        'noAwardsYet': 'No special awards granted yet. Keep excelling in your courses!',
        'viewCertificate': 'View & Download Certificate',
        'certificateId': 'ID: {id}',
        'issuedDate': 'Issued: {date}',
        'noCertificates': 'No Verified Certificates Yet',
        'noCertificatesDesc': 'Complete accredited courses and pass final exams to earn official verified certificates.',
        'exploreCourses': 'Explore Accredited Courses',
        // Milestone titles & descriptions
        'mFirstStepTitle': 'First Step of Knowledge',
        'mFirstStepDesc': 'Enrolled in Safi Academy and started your academic journey',
        'mQuizMasterTitle': 'Quiz Master (500 XP)',
        'mQuizMasterDesc': 'Earned 500+ points by completing lessons and scoring high on quizzes',
        'mRisingStarTitle': 'Rising Star (1,000 XP)',
        'mRisingStarDesc': 'Reached Silver tier with consistent learning and high test scores',
        'mFacultyReadyTitle': 'Faculty Candidacy (2,000 XP)',
        'mFacultyReadyDesc': 'Earned 2,000+ points! You are now eligible to apply as an Instructor',
        'mGrandScholarTitle': 'Grand Scholar (5,000 XP)',
        'mGrandScholarDesc': 'Attained the prestigious Diamond tier in Safi Academy Hall of Fame',
        'mCertifiedTitle': 'Certified Graduate',
        'mCertifiedDesc': 'Earned at least one official verified course completion certificate',
      },
      'fa': {
        'pageTitle': 'تالار افتخارات و رتبه‌بندی',
        'subtitle': 'لیدربورد نخبگان جهانی، نشان‌های افتخار و سرتیفیکت‌های رسمی',
        'tabLeaderboard': 'لیدربورد نخبگان',
        'tabBadges': 'نشان‌ها و مدال‌ها',
        'tabCertificates': 'سرتیفیکت‌ها',
        'myRank': 'رتبه شما',
        'totalXp': 'مجموع امتیازات',
        'globalRank': 'رتبه جهانی #{rank}',
        'league': 'لیگ علمی',
        'diamondLeague': 'لیگ الماس (نخبگان برتر)',
        'goldLeague': 'لیگ طلایی',
        'silverLeague': 'لیگ نقره‌ای',
        'bronzeLeague': 'لیگ برنزی',
        'nextTier': 'لیگ بعدی: {tier} ({points} امتیاز نیاز است)',
        'maxTier': 'شما به بالاترین رده علمی رسیده‌اید! 👑',
        'podiumTop3': 'سکوی ۳ نخبه برتر آکادمی',
        'rankList': 'جدول رتبه‌بندی کل شاگردان',
        'you': 'شما',
        'scholar': 'شاگرد رسمی',
        'unlocked': 'کسب شده ✓',
        'locked': 'قفل 🔒',
        'milestonesTitle': 'سلسله مراتب دستاوردهای علمی',
        'milestonesSubtitle': 'با پیشرفت در درس‌ها و کوئیزها مدال‌های علمی را باز کنید',
        'specialAwards': 'نشان‌های افتخار ویژه',
        'specialAwardsDesc': 'تقدیرنامه‌های رسمی اهدا شده از سوی مدیریت و هیئت علمی',
        'noAwardsYet': 'هنوز نشان ویژه‌ای ثبت نشده است. با تلاش بیشتر نشان‌های افتخار را کسب کنید!',
        'viewCertificate': 'مشاهده و دانلود سرتیفیکت',
        'certificateId': 'کد سرتیفیکت: {id}',
        'issuedDate': 'تاریخ صدور: {date}',
        'noCertificates': 'هنوز سرتیفیکتی دریافت نکرده‌اید',
        'noCertificatesDesc': 'دوره‌های آموزشی را تکمیل نموده و در امتحانات نهایی نمره قبولی بگیرید تا سرتیفیکت رسمی دریافت کنید.',
        'exploreCourses': 'مشاهده دوره‌های آموزشی',
        'mFirstStepTitle': 'آغاز مسیر دانش',
        'mFirstStepDesc': 'ثبت نام در سافی آکادمی و شروع یادگیری نخستین کورس',
        'mQuizMasterTitle': 'فاتح آزمون‌ها (۵۰۰ امتیاز)',
        'mQuizMasterDesc': 'کسب ۵۰۰ امتیاز از طریق شرکت فعال در کوئیزها و درس‌ها',
        'mRisingStarTitle': 'ستاره نوظهور (۱۰۰۰ امتیاز)',
        'mRisingStarDesc': 'ورود به لیگ نقره‌ای با ثبت نمرات عالی و استمرار در مطالعه',
        'mFacultyReadyTitle': 'واجد شرایط تدریس (۲۰۰۰ امتیاز)',
        'mFacultyReadyDesc': 'کسب بیش از ۲۰۰۰ امتیاز! اکنون واجد شرایط درخواست استادی هستید',
        'mGrandScholarTitle': 'استاد بزرگ آکادمی (۵۰۰۰ امتیاز)',
        'mGrandScholarDesc': 'ورود افتخارآمیز به بالاترین سطح نخبگان در لیگ الماس',
        'mCertifiedTitle': 'فارغ‌التحصیل رسمی',
        'mCertifiedDesc': 'دریافت حداقل یک سرتیفیکت معتبر و پایان دوره رسمی',
      },
      'ps': {
        'pageTitle': 'د ویاړونو تالار او درجه بندي',
        'subtitle': 'د نړیوالو مخکښو زده کوونکو درجه بندي او رسمي سندونه',
        'tabLeaderboard': 'د غوره والي جدول',
        'tabBadges': 'نښانونه او مډالونه',
        'tabCertificates': 'سرټیفیکټونه',
        'myRank': 'ستاسو مقام',
        'totalXp': 'ټولې نمرې',
        'globalRank': 'نړیوال مقام #{rank}',
        'league': 'علمي لیګ',
        'diamondLeague': 'د الماس لیګ',
        'goldLeague': 'د سرو زرو لیګ',
        'silverLeague': 'د سپینو زرو لیګ',
        'bronzeLeague': 'د برونزو لیګ',
        'nextTier': 'راتلونکی لیګ: {tier} ({points} نمرې پاتې دي)',
        'maxTier': 'تاسو لوړ علمي مقام ته رسیدلي یاست! 👑',
        'podiumTop3': 'د اکاډمۍ ۳ مخکښ زده کوونکي',
        'rankList': 'د ټولو زده کوونکو درجه بندي',
        'you': 'تاسو',
        'scholar': 'رسمي زده کوونکی',
        'unlocked': 'ترلاسه شو ✓',
        'locked': 'قفل 🔒',
        'milestonesTitle': 'علمي پړاوونه او لاسته راوړنې',
        'milestonesSubtitle': 'د درسونو په بشپړولو سره ځانګړي مډالونه ترلاسه کړئ',
        'specialAwards': 'ځانګړي افتخاري مډالونه',
        'specialAwardsDesc': 'د اکاډمۍ د ادارې لخوا رسمي ډالۍ شوي ویاړونه',
        'noAwardsYet': 'تراوسه کوم ځانګړی نښان نشته. خپلو هڅو ته دوام ورکړئ!',
        'viewCertificate': 'د سرټیفیکټ لیدل او کښته کول',
        'certificateId': 'د سند شمیره: {id}',
        'issuedDate': 'د ورکړې نیټه: {date}',
        'noCertificates': 'تراوسه کوم رسمي سرټیفیکټ نشته',
        'noCertificatesDesc': 'کورسونه په بریا سره پای ته ورسوئ ترڅو رسمي سرټیفیکټ ترلاسه کړئ.',
        'exploreCourses': 'کورسونه وګورئ',
        'mFirstStepTitle': 'د علم پیل',
        'mFirstStepDesc': 'په سافي اکاډمۍ کې نوم لیکنه او د لومړي درس پیل',
        'mQuizMasterTitle': 'د آزموینو مخکښ (۵۰۰ نمرې)',
        'mQuizMasterDesc': 'په آزموینو کې د بریالیتوب له لارې د ۵۰۰ نمرو لاسته راوړل',
        'mRisingStarTitle': 'ځلیدونکی ستوری (۱۰۰۰ نمرې)',
        'mRisingStarDesc': 'د سپینو زرو لیګ ته ننوتل',
        'mFacultyReadyTitle': 'د تدریس شرایط (۲۰۰۰ نمرې)',
        'mFacultyReadyDesc': 'د ۲۰۰۰ نمرو پوره کول او د تدریس غوښتنلیک شرایط',
        'mGrandScholarTitle': 'لوی عالم (۵۰۰۰ نمرې)',
        'mGrandScholarDesc': 'د الماس لوړ لیګ ته ننوتل',
        'mCertifiedTitle': 'فارغ شوی زده کوونکی',
        'mCertifiedDesc': 'د یو معتبر کورس د سند ترلاسه کول',
      },
      'ar': {
        'pageTitle': 'قاعة الشرف والمتصدرين',
        'subtitle': 'تصنيف الطلاب عالمياً، الشارات والشهادات المعتمدة',
        'tabLeaderboard': 'لوحة المتصدرين',
        'tabBadges': 'الشارات والأوسمة',
        'tabCertificates': 'الشهادات',
        'myRank': 'ترتيبك',
        'totalXp': 'مجموع النقاط',
        'globalRank': 'الترتيب العالمي #{rank}',
        'league': 'الدوري الأكاديمي',
        'diamondLeague': 'دوري الماس',
        'goldLeague': 'دوري الذهب',
        'silverLeague': 'دوري الفضة',
        'bronzeLeague': 'دوري البرونز',
        'nextTier': 'المستوى التالي: {tier} (متبقي {points} نقطة)',
        'maxTier': 'لقد بلغت أعلى تصنيف أكاديمي! 👑',
        'podiumTop3': 'منصة الشرف للمتفوقين الثلاثة',
        'rankList': 'قائمة الترتيب العام',
        'you': 'أنت',
        'scholar': 'طالب معتمد',
        'unlocked': 'مكتسب ✓',
        'locked': 'مقفل 🔒',
        'milestonesTitle': 'محطات الإنجاز الأكاديمي',
        'milestonesSubtitle': 'افتح الأوسمة والشارات بإكمال الدروس والاختبارات',
        'specialAwards': 'الأوسمة الشرفية الخاصة',
        'specialAwardsDesc': 'تكريمات رسمية من إدارة الأكاديمية وهيئة التدريس',
        'noAwardsYet': 'لا توجد أوسمة خاصة بعد. استمر في تفوقك!',
        'viewCertificate': 'عرض وتحميل الشهادة',
        'certificateId': 'رمز الشهادة: {id}',
        'issuedDate': 'تاريخ الإصدار: {date}',
        'noCertificates': 'لا توجد شهادات حتى الآن',
        'noCertificatesDesc': 'أكمل المساقات واجتز الاختبارات النهائية للحصول على الشهادات المعتمدة.',
        'exploreCourses': 'استكشف المساقات',
        'mFirstStepTitle': 'الخطوة الأولى',
        'mFirstStepDesc': 'التسجيل في الأكاديمية والبدء في مسيرة المعرفة',
        'mQuizMasterTitle': 'فارس الاختبارات (٥٠٠ نقطة)',
        'mQuizMasterDesc': 'كسب ٥٠٠ نقطة من الدروس والاختبارات',
        'mRisingStarTitle': 'نجم صاعد (١٠٠٠ نقطة)',
        'mRisingStarDesc': 'الوصول إلى الدوري الفضي بالاجتهاد المستمر',
        'mFacultyReadyTitle': 'مؤهل للتدريس (٢٠٠٠ نقطة)',
        'mFacultyReadyDesc': 'تجاوزت ٢٠٠٠ نقطة! مؤهل الآن لتقديم طلب الانضمام لهيئة التدريس',
        'mGrandScholarTitle': 'أستاذ كبير (٥٠٠٠ نقطة)',
        'mGrandScholarDesc': 'الوصول لدوري الماس الأرفع في الأكاديمية',
        'mCertifiedTitle': 'خريج معتمد',
        'mCertifiedDesc': 'الحصول على شهادة معتمدة واحدة على الأقل',
      },
    };

    final lang = dict.containsKey(langCode) ? langCode : 'en';
    String str = dict[lang]?[key] ?? dict['en']?[key] ?? key;

    if (params != null) {
      params.forEach((k, v) {
        str = str.replaceAll('{$k}', v);
      });
    }
    return str;
  }
}

/// Official Dynamic Award Item from student_awards table
class AwardItem {
  final String id;
  final String title;
  final String description;
  final String iconUrl;
  final String awardedAt;

  AwardItem({
    required this.id,
    required this.title,
    required this.description,
    required this.iconUrl,
    required this.awardedAt,
  });

  factory AwardItem.fromJson(Map<String, dynamic> json) {
    final awardObj = json['awards'];
    final awardDetails =
        awardObj is List ? (awardObj.isNotEmpty ? awardObj[0] : null) : awardObj;

    return AwardItem(
      id: json['id']?.toString() ?? '',
      title: awardDetails?['title'] ?? 'Special Honor',
      description: awardDetails?['description'] ?? 'Awarded for outstanding academic dedication.',
      iconUrl: awardDetails?['icon_url'] ?? '🎖️',
      awardedAt: json['awarded_at'] ?? '',
    );
  }
}

/// Leaderboard Profile Item
class LeaderboardStudent {
  final String id;
  final String fullName;
  final String? avatarUrl;
  final int totalScore;
  final String country;
  final String role;
  final int rank;
  final bool isCurrentUser;

  LeaderboardStudent({
    required this.id,
    required this.fullName,
    this.avatarUrl,
    required this.totalScore,
    required this.country,
    required this.role,
    required this.rank,
    required this.isCurrentUser,
  });
}

class StudentAchievementsScreen extends StatefulWidget {
  const StudentAchievementsScreen({super.key});

  @override
  State<StudentAchievementsScreen> createState() => _StudentAchievementsScreenState();
}

class _StudentAchievementsScreenState extends State<StudentAchievementsScreen>
    with SingleTickerProviderStateMixin {
  final supabase = Supabase.instance.client;

  bool _isLoading = true;
  int _totalScore = 0;
  int _userRank = 1;
  String _myFullName = 'Safi Scholar';
  String? _myAvatarUrl;
  String _myCountry = 'AF';

  List<LeaderboardStudent> _leaderboardList = [];
  List<CertificateItem> _certificates = [];
  List<AwardItem> _awards = [];

  late TabController _tabController;

  // Modern UI Colors
  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color brandSecondary = Color(0xFF5A49E0);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color surfaceWhite = Color(0xFFF8FAFC);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color goldAccent = Color(0xFFFFB800);
  static const Color silverAccent = Color(0xFF94A3B8);
  static const Color bronzeAccent = Color(0xFFEA580C);
  static const Color emeraldGreen = Color(0xFF10B981);
  static const Color diamondBlue = Color(0xFF0EA5E9);

  String _s(String key, {Map<String, String>? params}) {
    final lang = LanguageService.instance.currentLanguage.code;
    return _AchievementStrings.get(key, lang, params: params);
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        HapticFeedback.selectionClick();
      }
    });
    _fetchAllData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _fetchAllData() async {
    setState(() => _isLoading = true);
    await Future.wait([
      _fetchUserProfileAndRank(),
      _fetchLeaderboard(),
      _fetchCertificates(),
      _fetchAwards(),
    ]);
    if (mounted) setState(() => _isLoading = false);
  }

  Future<void> _fetchUserProfileAndRank() async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) return;

      final profile = await supabase
          .from('profiles')
          .select('first_name, last_name, avatar_url, total_score, country')
          .eq('id', user.id)
          .maybeSingle();

      if (profile != null) {
        final fName = profile['first_name']?.toString() ?? '';
        final lName = profile['last_name']?.toString() ?? '';
        _myFullName = (fName.isEmpty && lName.isEmpty)
            ? (user.email?.split('@').first ?? 'Safi Scholar')
            : '$fName $lName'.trim();
        _myAvatarUrl = profile['avatar_url']?.toString();
        _myCountry = profile['country']?.toString() ?? 'AF';
        _totalScore = (profile['total_score'] ?? 0) as int;

        // Compute exact rank by querying count of students with higher total_score
        final higherCount = await supabase
            .from('profiles')
            .count(CountOption.exact)
            .eq('role', 'student')
            .gt('total_score', _totalScore);

        _userRank = higherCount + 1;
      }
    } catch (e) {
      debugPrint("Error fetching profile rank: $e");
    }
  }

  Future<void> _fetchLeaderboard() async {
    try {
      final user = supabase.auth.currentUser;
      final currentUserId = user?.id;

      final res = await supabase
          .from('profiles')
          .select('id, first_name, last_name, avatar_url, total_score, country, role')
          .eq('role', 'student')
          .order('total_score', ascending: false)
          .limit(100);

      final List<LeaderboardStudent> list = [];
      int rankIndex = 1;
      for (int i = 0; i < res.length; i++) {
        final row = res[i];
        final role = (row['role'] ?? 'student').toString().toLowerCase().trim();
        // Strictly exclude any teachers, admins, instructors, or non-students
        if (role == 'teacher' ||
            role == 'admin' ||
            role == 'super_admin' ||
            role == 'instructor' ||
            role != 'student') {
          continue;
        }

        final fName = row['first_name']?.toString() ?? '';
        final lName = row['last_name']?.toString() ?? '';
        final name = (fName.isEmpty && lName.isEmpty) ? 'Scholar $rankIndex' : '$fName $lName'.trim();
        final score = (row['total_score'] ?? 0) as int;
        final rowId = row['id']?.toString() ?? '';

        list.add(
          LeaderboardStudent(
            id: rowId,
            fullName: name,
            avatarUrl: row['avatar_url']?.toString(),
            totalScore: score,
            country: row['country']?.toString() ?? 'AF',
            role: 'student',
            rank: rankIndex++,
            isCurrentUser: rowId == currentUserId,
          ),
        );
      }

      if (mounted) {
        setState(() => _leaderboardList = list);
      }
    } catch (e) {
      debugPrint("Error fetching leaderboard: $e");
    }
  }

  Future<void> _fetchCertificates() async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) return;

      final certData = await supabase
          .from("certificates")
          .select("id, certificate_code, issue_date, certificate_url, courses(title)")
          .eq("student_id", user.id)
          .order("issue_date", ascending: false);

      final List<CertificateItem> items = [];
      for (final c in certData) {
        final courseObj = c['courses'];
        final courseTitle = (courseObj is Map
                ? courseObj['title']
                : (courseObj is List && courseObj.isNotEmpty ? courseObj[0]['title'] : null)) ??
            'Safi Academy Course';

        items.add(
          CertificateItem(
            id: c['id']?.toString() ?? '',
            courseTitle: courseTitle,
            certificateCode: c['certificate_code'] ?? 'SAF-CERT',
            issueDate: c['issue_date'] ?? '',
            certificateUrl: c['certificate_url'],
            studentName: _myFullName,
          ),
        );
      }

      if (mounted) {
        setState(() => _certificates = items);
      }
    } catch (e) {
      debugPrint("Error fetching certificates: $e");
    }
  }

  Future<void> _fetchAwards() async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) return;

      final awardData = await supabase
          .from("student_awards")
          .select("id, awarded_at, awards(title, description, icon_url)")
          .eq("student_id", user.id)
          .order("awarded_at", ascending: false);

      if (mounted) {
        setState(() {
          _awards = awardData.map((item) => AwardItem.fromJson(item)).toList();
        });
      }
    } catch (e) {
      debugPrint("Error fetching awards: $e");
    }
  }

  // League calculation
  String get _currentLeagueName {
    if (_totalScore >= 5000) return _s('diamondLeague');
    if (_totalScore >= 2500) return _s('goldLeague');
    if (_totalScore >= 1000) return _s('silverLeague');
    return _s('bronzeLeague');
  }

  Color get _currentLeagueColor {
    if (_totalScore >= 5000) return diamondBlue;
    if (_totalScore >= 2500) return goldAccent;
    if (_totalScore >= 1000) return silverAccent;
    return bronzeAccent;
  }

  String get _currentLeagueIcon {
    if (_totalScore >= 5000) return '💎';
    if (_totalScore >= 2500) return '🥇';
    if (_totalScore >= 1000) return '🥈';
    return '🥉';
  }

  String get _nextTierInfo {
    if (_totalScore >= 5000) return _s('maxTier');
    if (_totalScore >= 2500) {
      final diff = 5000 - _totalScore;
      return _s('nextTier', params: {'tier': _s('diamondLeague'), 'points': '$diff'});
    }
    if (_totalScore >= 1000) {
      final diff = 2500 - _totalScore;
      return _s('nextTier', params: {'tier': _s('goldLeague'), 'points': '$diff'});
    }
    final diff = 1000 - _totalScore;
    return _s('nextTier', params: {'tier': _s('silverLeague'), 'points': '$diff'});
  }

  double get _nextTierProgress {
    if (_totalScore >= 5000) return 1.0;
    if (_totalScore >= 2500) return (_totalScore - 2500) / 2500;
    if (_totalScore >= 1000) return (_totalScore - 1000) / 1500;
    return _totalScore / 1000;
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        backgroundColor: surfaceWhite,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(color: brandPrimary, strokeWidth: 2.5),
              const SizedBox(height: 14),
              Text(
                context.l10n.loading,
                style: const TextStyle(
                  color: textGrey,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: surfaceWhite,
      body: SafeArea(
        child: RefreshIndicator(
          color: brandPrimary,
          onRefresh: _fetchAllData,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isTablet = constraints.maxWidth >= 750;
              final maxContentWidth = isTablet ? 1200.0 : 800.0;

              return NestedScrollView(
                headerSliverBuilder: (context, innerBoxIsScrolled) {
                  return [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(
                          isTablet ? 24 : 16,
                          12,
                          isTablet ? 24 : 16,
                          12,
                        ),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: BoxConstraints(maxWidth: maxContentWidth),
                            child: Column(
                              children: [
                                // 1 & 2. TOP HERO BANNER & USER STANDING
                                if (isTablet)
                                  IntrinsicHeight(
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.stretch,
                                      children: [
                                        Expanded(
                                          flex: 5,
                                          child: _buildHeroHeader(),
                                        ),
                                        const SizedBox(width: 16),
                                        Expanded(
                                          flex: 5,
                                          child: _buildUserStandingCard(),
                                        ),
                                      ],
                                    ),
                                  )
                                else ...[
                                  _buildHeroHeader(),
                                  const SizedBox(height: 16),
                                  _buildUserStandingCard(),
                                ],
                                const SizedBox(height: 16),
                                // 3. SEGMENTED TAB BAR
                                ConstrainedBox(
                                  constraints: BoxConstraints(
                                    maxWidth: isTablet ? 600 : double.infinity,
                                  ),
                                  child: _buildTabBar(),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ];
                },
                body: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: maxContentWidth),
                    child: TabBarView(
                      controller: _tabController,
                      physics: const BouncingScrollPhysics(),
                      children: [
                        // TAB 1: LEADERBOARD & PODIUM
                        _buildLeaderboardTab(),
                        // TAB 2: BADGES & HONORS
                        _buildBadgesTab(),
                        // TAB 3: VERIFIED CERTIFICATES
                        _buildCertificatesTab(),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  // ===========================================================================
  // 1. TOP HERO HEADER BANNER
  // ===========================================================================
  Widget _buildHeroHeader() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 360;
        return Container(
          padding: EdgeInsets.all(isNarrow ? 14 : 20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [brandPrimary, brandSecondary],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: brandPrimary.withValues(alpha: 0.3),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(isNarrow ? 10 : 12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.emoji_events_rounded,
                  color: Colors.white,
                  size: isNarrow ? 24 : 28,
                ),
              ),
              SizedBox(width: isNarrow ? 12 : 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _s('pageTitle'),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: isNarrow ? 16 : 18,
                        fontWeight: FontWeight.w900,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _s('subtitle'),
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.88),
                        fontSize: isNarrow ? 10.5 : 11.5,
                        height: 1.35,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ===========================================================================
  // 2. USER STANDING & LEAGUE STATUS CARD
  // ===========================================================================
  Widget _buildUserStandingCard() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 370;
        final avatarRadius = isNarrow ? 21.0 : 24.0;

        return Container(
          padding: EdgeInsets.all(isNarrow ? 14 : 18),
          decoration: BoxDecoration(
            color: cardSurface,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: cardBorder, width: 1.2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  // Avatar with League ring
                  Container(
                    padding: const EdgeInsets.all(2.5),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: _currentLeagueColor, width: 2.5),
                    ),
                    child: CircleAvatar(
                      radius: avatarRadius,
                      backgroundColor: surfaceWhite,
                      backgroundImage: (_myAvatarUrl != null && _myAvatarUrl!.isNotEmpty)
                          ? NetworkImage(_myAvatarUrl!)
                          : null,
                      child: (_myAvatarUrl == null || _myAvatarUrl!.isEmpty)
                          ? Text(
                              _myFullName.isNotEmpty ? _myFullName[0].toUpperCase() : 'S',
                              style: TextStyle(
                                fontSize: avatarRadius * 0.75,
                                fontWeight: FontWeight.w900,
                                color: _currentLeagueColor,
                              ),
                            )
                          : null,
                    ),
                  ),
                  SizedBox(width: isNarrow ? 10 : 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                _myFullName,
                                style: TextStyle(
                                  color: textDark,
                                  fontSize: isNarrow ? 13.5 : 15,
                                  fontWeight: FontWeight.w900,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 6),
                            CircularCountryFlag(countryCode: _myCountry, size: 16),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Row(
                          children: [
                            Text(_currentLeagueIcon, style: TextStyle(fontSize: isNarrow ? 12 : 13)),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                _currentLeagueName,
                                style: TextStyle(
                                  color: _currentLeagueColor,
                                  fontSize: isNarrow ? 11 : 12,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Rank & XP Pills
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: isNarrow ? 8 : 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: brandPrimary.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          _s('globalRank', params: {'rank': '$_userRank'}),
                          style: TextStyle(
                            color: brandPrimary,
                            fontSize: isNarrow ? 10 : 11,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.bolt_rounded, color: goldAccent, size: 16),
                          Text(
                            "$_totalScore XP",
                            style: TextStyle(
                              color: textDark,
                              fontSize: isNarrow ? 11 : 12,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 14),
              // League Progress Bar
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: _nextTierProgress.clamp(0.0, 1.0),
                  backgroundColor: cardBorder,
                  valueColor: AlwaysStoppedAnimation<Color>(_currentLeagueColor),
                  minHeight: 6,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      _nextTierInfo,
                      style: TextStyle(
                        color: textGrey,
                        fontSize: isNarrow ? 9.5 : 10,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    "${(_nextTierProgress * 100).toInt()}%",
                    style: TextStyle(
                      color: _currentLeagueColor,
                      fontSize: isNarrow ? 10 : 10.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  // ===========================================================================
  // 3. SEGMENTED TAB BAR
  // ===========================================================================
  Widget _buildTabBar() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 360;
        return Container(
          height: isNarrow ? 44 : 46,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: cardSurface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: cardBorder),
          ),
          child: TabBar(
            controller: _tabController,
            indicator: BoxDecoration(
              color: brandPrimary,
              borderRadius: BorderRadius.circular(12),
            ),
            indicatorSize: TabBarIndicatorSize.tab,
            dividerColor: Colors.transparent,
            labelColor: Colors.white,
            unselectedLabelColor: textGrey,
            labelPadding: const EdgeInsets.symmetric(horizontal: 4),
            labelStyle: TextStyle(
              fontSize: isNarrow ? 10.5 : 11.5,
              fontWeight: FontWeight.w900,
            ),
            unselectedLabelStyle: TextStyle(
              fontSize: isNarrow ? 10 : 11,
              fontWeight: FontWeight.bold,
            ),
            tabs: [
              Tab(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.leaderboard_rounded, size: isNarrow ? 14 : 16),
                      const SizedBox(width: 4),
                      Text(_s('tabLeaderboard')),
                    ],
                  ),
                ),
              ),
              Tab(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.military_tech_rounded, size: isNarrow ? 14 : 16),
                      const SizedBox(width: 4),
                      Text(_s('tabBadges')),
                    ],
                  ),
                ),
              ),
              Tab(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.workspace_premium_rounded, size: isNarrow ? 14 : 16),
                      const SizedBox(width: 4),
                      Text(_s('tabCertificates')),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ===========================================================================
  // TAB 1: LEADERBOARD & PODIUM
  // ===========================================================================
  Widget _buildLeaderboardTab() {
    if (_leaderboardList.isEmpty) {
      return Center(
        child: Text(
          "Leaderboard is currently synchronizing...",
          style: const TextStyle(color: textGrey, fontSize: 13),
        ),
      );
    }

    final top3 = _leaderboardList.take(3).toList();
    final remaining = _leaderboardList.skip(3).toList();

    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 360;
        final hPadding = isNarrow ? 12.0 : 16.0;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.fromLTRB(hPadding, 8, hPadding, 80),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // THE TOP 3 PODIUM
              if (top3.isNotEmpty) ...[
                _buildPodiumSection(top3),
                const SizedBox(height: 24),
              ],

              // RANKING BOARD TITLE
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      _s('rankList'),
                      style: TextStyle(
                        color: textDark,
                        fontSize: isNarrow ? 14 : 15,
                        fontWeight: FontWeight.w900,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: brandPrimary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      "Top ${_leaderboardList.length}",
                      style: const TextStyle(
                        color: brandPrimary,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // LIST OF REMAINING STUDENTS (RANK 4+)
              if (constraints.maxWidth >= 700)
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: remaining.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 10,
                    mainAxisExtent: 72,
                  ),
                  itemBuilder: (context, idx) {
                    final student = remaining[idx];
                    return _buildRankTile(student);
                  },
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: remaining.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 8),
                  itemBuilder: (context, idx) {
                    final student = remaining[idx];
                    return _buildRankTile(student);
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPodiumSection(List<LeaderboardStudent> top3) {
    LeaderboardStudent? rank1 = top3.isNotEmpty ? top3[0] : null;
    LeaderboardStudent? rank2 = top3.length > 1 ? top3[1] : null;
    LeaderboardStudent? rank3 = top3.length > 2 ? top3[2] : null;

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final isNarrow = width < 360;
        final isTablet = width >= 600;

        final double p1Height = isTablet ? 160 : (isNarrow ? 115 : 140);
        final double p2Height = isTablet ? 125 : (isNarrow ? 90 : 110);
        final double p3Height = isTablet ? 105 : (isNarrow ? 75 : 90);

        final double r1Avatar = isTablet ? 36 : (isNarrow ? 26 : 32);
        final double r2Avatar = isTablet ? 30 : (isNarrow ? 22 : 26);
        final double r3Avatar = isTablet ? 28 : (isNarrow ? 20 : 24);

        return Container(
          padding: EdgeInsets.fromLTRB(isNarrow ? 8 : 12, 18, isNarrow ? 8 : 12, 16),
          decoration: BoxDecoration(
            color: cardSurface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: cardBorder, width: 1.2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.02),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              Text(
                _s('podiumTop3'),
                style: const TextStyle(
                  color: textDark,
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 18),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Rank 2 (Silver)
                  if (rank2 != null)
                    Expanded(
                      child: _buildPodiumPillar(
                        student: rank2,
                        rank: 2,
                        pillarHeight: p2Height,
                        pillarColor: silverAccent,
                        avatarRadius: r2Avatar,
                        isNarrow: isNarrow,
                      ),
                    )
                  else
                    const Expanded(child: SizedBox()),

                  // Rank 1 (Gold - Center)
                  if (rank1 != null)
                    Expanded(
                      child: _buildPodiumPillar(
                        student: rank1,
                        rank: 1,
                        pillarHeight: p1Height,
                        pillarColor: goldAccent,
                        avatarRadius: r1Avatar,
                        isChampion: true,
                        isNarrow: isNarrow,
                      ),
                    )
                  else
                    const Expanded(child: SizedBox()),

                  // Rank 3 (Bronze)
                  if (rank3 != null)
                    Expanded(
                      child: _buildPodiumPillar(
                        student: rank3,
                        rank: 3,
                        pillarHeight: p3Height,
                        pillarColor: bronzeAccent,
                        avatarRadius: r3Avatar,
                        isNarrow: isNarrow,
                      ),
                    )
                  else
                    const Expanded(child: SizedBox()),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPodiumPillar({
    required LeaderboardStudent student,
    required int rank,
    required double pillarHeight,
    required Color pillarColor,
    required double avatarRadius,
    bool isChampion = false,
    bool isNarrow = false,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Crown for Rank 1
        if (isChampion) ...[
          Text('👑', style: TextStyle(fontSize: isNarrow ? 20 : 24)),
          const SizedBox(height: 2),
        ],
        // Avatar with medal border
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              padding: const EdgeInsets.all(2.5),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: pillarColor, width: isChampion ? 3 : 2),
                boxShadow: [
                  BoxShadow(
                    color: pillarColor.withValues(alpha: 0.25),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: CircleAvatar(
                radius: avatarRadius,
                backgroundColor: surfaceWhite,
                backgroundImage: (student.avatarUrl != null && student.avatarUrl!.isNotEmpty)
                    ? NetworkImage(student.avatarUrl!)
                    : null,
                child: (student.avatarUrl == null || student.avatarUrl!.isEmpty)
                    ? Text(
                        student.fullName.isNotEmpty ? student.fullName[0].toUpperCase() : 'S',
                        style: TextStyle(
                          fontSize: avatarRadius * 0.7,
                          fontWeight: FontWeight.w900,
                          color: pillarColor,
                        ),
                      )
                    : null,
              ),
            ),
            // Rank Number Badge
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: pillarColor,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1.5),
              ),
              child: Text(
                '$rank',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: isNarrow ? 8.5 : 10,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),

        // Name
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: Text(
            student.fullName,
            style: TextStyle(
              color: textDark,
              fontSize: isChampion ? (isNarrow ? 11.5 : 12.5) : (isNarrow ? 10.5 : 11.5),
              fontWeight: FontWeight.w900,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 2),

        // Country & XP
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularCountryFlag(countryCode: student.country, size: 12),
                const SizedBox(width: 4),
                Text(
                  "${student.totalScore} XP",
                  style: TextStyle(
                    color: pillarColor,
                    fontSize: isNarrow ? 9.5 : 10.5,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),

        // 3D Pillar Pedestal
        Container(
          height: pillarHeight,
          width: double.infinity,
          margin: EdgeInsets.symmetric(horizontal: isNarrow ? 3 : 6),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                pillarColor.withValues(alpha: 0.25),
                pillarColor.withValues(alpha: 0.08),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            border: Border.all(color: pillarColor.withValues(alpha: 0.3)),
          ),
          child: Center(
            child: Text(
              '#$rank',
              style: TextStyle(
                color: pillarColor,
                fontSize: isNarrow ? 17 : 20,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRankTile(LeaderboardStudent student) {
    final isMe = student.isCurrentUser;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: isMe ? brandPrimary.withValues(alpha: 0.08) : cardSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isMe ? brandPrimary : cardBorder,
          width: isMe ? 1.5 : 1.0,
        ),
      ),
      child: Row(
        children: [
          // Rank Badge
          Container(
            constraints: const BoxConstraints(minWidth: 28),
            alignment: Alignment.center,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                "#${student.rank}",
                style: TextStyle(
                  color: isMe ? brandPrimary : textGrey,
                  fontSize: 13,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),

          // Avatar
          CircleAvatar(
            radius: 18,
            backgroundColor: surfaceWhite,
            backgroundImage: (student.avatarUrl != null && student.avatarUrl!.isNotEmpty)
                ? NetworkImage(student.avatarUrl!)
                : null,
            child: (student.avatarUrl == null || student.avatarUrl!.isEmpty)
                ? Text(
                    student.fullName.isNotEmpty ? student.fullName[0].toUpperCase() : 'S',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                      color: brandPrimary,
                    ),
                  )
                : null,
          ),
          const SizedBox(width: 12),

          // Name and Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        student.fullName,
                        style: TextStyle(
                          color: textDark,
                          fontSize: 13,
                          fontWeight: isMe ? FontWeight.w900 : FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (isMe) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: brandPrimary,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          _s('you'),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    CircularCountryFlag(countryCode: student.country, size: 12),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        _s('scholar'),
                        style: const TextStyle(color: textGrey, fontSize: 10),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),

          // Score Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: surfaceWhite,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: cardBorder),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.bolt_rounded, color: goldAccent, size: 15),
                const SizedBox(width: 3),
                Text(
                  "${student.totalScore} XP",
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ===========================================================================
  // TAB 2: BADGES & HONORS
  // ===========================================================================
  Widget _buildBadgesTab() {
    // Built-in Milestones connected to current score & certificates
    final milestones = [
      _MilestoneData(
        icon: '🌟',
        title: _s('mFirstStepTitle'),
        desc: _s('mFirstStepDesc'),
        requiredXp: 0,
        isUnlocked: true,
        progress: 1.0,
      ),
      _MilestoneData(
        icon: '🎯',
        title: _s('mQuizMasterTitle'),
        desc: _s('mQuizMasterDesc'),
        requiredXp: 500,
        isUnlocked: _totalScore >= 500,
        progress: (_totalScore / 500).clamp(0.0, 1.0),
      ),
      _MilestoneData(
        icon: '🚀',
        title: _s('mRisingStarTitle'),
        desc: _s('mRisingStarDesc'),
        requiredXp: 1000,
        isUnlocked: _totalScore >= 1000,
        progress: (_totalScore / 1000).clamp(0.0, 1.0),
      ),
      _MilestoneData(
        icon: '👑',
        title: _s('mFacultyReadyTitle'),
        desc: _s('mFacultyReadyDesc'),
        requiredXp: 2000,
        isUnlocked: _totalScore >= 2000,
        progress: (_totalScore / 2000).clamp(0.0, 1.0),
      ),
      _MilestoneData(
        icon: '💎',
        title: _s('mGrandScholarTitle'),
        desc: _s('mGrandScholarDesc'),
        requiredXp: 5000,
        isUnlocked: _totalScore >= 5000,
        progress: (_totalScore / 5000).clamp(0.0, 1.0),
      ),
      _MilestoneData(
        icon: '📜',
        title: _s('mCertifiedTitle'),
        desc: _s('mCertifiedDesc'),
        requiredXp: 1, // certificate count
        isUnlocked: _certificates.isNotEmpty,
        progress: _certificates.isNotEmpty ? 1.0 : 0.0,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 360;
        final isTablet = constraints.maxWidth >= 700;
        final hPadding = isNarrow ? 12.0 : 16.0;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.fromLTRB(hPadding, 8, hPadding, 80),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // SPECIAL AWARDS FROM DATABASE IF PRESENT
              if (_awards.isNotEmpty) ...[
                Text(
                  _s('specialAwards'),
                  style: TextStyle(
                    color: textDark,
                    fontSize: isNarrow ? 14 : 15,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _s('specialAwardsDesc'),
                  style: const TextStyle(color: textGrey, fontSize: 11),
                ),
                const SizedBox(height: 12),
                LayoutBuilder(
                  builder: (context, gridConstraints) {
                    final gridWidth = gridConstraints.maxWidth;
                    final crossAxisCount = gridWidth >= 900 ? 4 : (gridWidth >= 600 ? 3 : (gridWidth < 340 ? 1 : 2));
                    final childAspectRatio = gridWidth >= 650
                        ? 1.15
                        : (gridWidth < 340 ? 2.5 : (gridWidth < 380 ? 0.86 : 0.95));

                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: childAspectRatio,
                      ),
                      itemCount: _awards.length,
                      itemBuilder: (context, idx) {
                        final award = _awards[idx];
                        return Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: cardSurface,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: cardBorder),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.02),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: goldAccent.withValues(alpha: 0.12),
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                child: Text(award.iconUrl, style: const TextStyle(fontSize: 22)),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                award.title,
                                style: const TextStyle(
                                  color: textDark,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w900,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 3),
                              Text(
                                award.description,
                                style: const TextStyle(color: textGrey, fontSize: 9.5),
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
                const SizedBox(height: 24),
              ],

              // MILESTONES TITLE
              Text(
                _s('milestonesTitle'),
                style: TextStyle(
                  color: textDark,
                  fontSize: isNarrow ? 14 : 15,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _s('milestonesSubtitle'),
                style: const TextStyle(color: textGrey, fontSize: 11),
              ),
              const SizedBox(height: 14),

              // MILESTONE CARDS
              if (isTablet)
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: milestones.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 12,
                    mainAxisExtent: 115,
                  ),
                  itemBuilder: (context, idx) {
                    final m = milestones[idx];
                    return _buildMilestoneTile(m);
                  },
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: milestones.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 10),
                  itemBuilder: (context, idx) {
                    final m = milestones[idx];
                    return _buildMilestoneTile(m);
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMilestoneTile(_MilestoneData m) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: m.isUnlocked ? cardSurface : surfaceWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: m.isUnlocked ? emeraldGreen.withValues(alpha: 0.4) : cardBorder,
          width: 1.2,
        ),
        boxShadow: m.isUnlocked
            ? [
                BoxShadow(
                  color: emeraldGreen.withValues(alpha: 0.05),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Row(
        children: [
          // Emoji Container
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: m.isUnlocked
                  ? emeraldGreen.withValues(alpha: 0.12)
                  : cardBorder.withValues(alpha: 0.5),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              m.icon,
              style: TextStyle(
                fontSize: 22,
                color: m.isUnlocked ? null : Colors.grey,
              ),
            ),
          ),
          const SizedBox(width: 14),

          // Details & Progress
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        m.title,
                        style: TextStyle(
                          color: m.isUnlocked ? textDark : textGrey,
                          fontSize: 13,
                          fontWeight: FontWeight.w900,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: (m.isUnlocked ? emeraldGreen : textGrey).withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        m.isUnlocked ? _s('unlocked') : _s('locked'),
                        style: TextStyle(
                          color: m.isUnlocked ? emeraldGreen : textGrey,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  m.desc,
                  style: const TextStyle(color: textGrey, fontSize: 10.5, height: 1.3),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: m.progress,
                    backgroundColor: cardBorder,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      m.isUnlocked ? emeraldGreen : brandPrimary,
                    ),
                    minHeight: 4.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ===========================================================================
  // TAB 3: VERIFIED CERTIFICATES
  // ===========================================================================
  Widget _buildCertificatesTab() {
    if (_certificates.isEmpty) {
      return Center(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: brandPrimary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.workspace_premium_rounded,
                  color: brandPrimary,
                  size: 48,
                ),
              ),
              const SizedBox(height: 18),
              Text(
                _s('noCertificates'),
                style: const TextStyle(
                  color: textDark,
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Text(
                _s('noCertificatesDesc'),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: textGrey,
                  fontSize: 11.5,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 360;
        final isTablet = constraints.maxWidth >= 700;
        final hPadding = isNarrow ? 12.0 : 16.0;

        if (isTablet) {
          return GridView.builder(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.fromLTRB(hPadding, 8, hPadding, 80),
            itemCount: _certificates.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              mainAxisExtent: 155,
            ),
            itemBuilder: (context, idx) {
              final cert = _certificates[idx];
              return _buildCertificateCard(cert, isNarrow);
            },
          );
        }

        return ListView.separated(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.fromLTRB(hPadding, 8, hPadding, 80),
          itemCount: _certificates.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, idx) {
            final cert = _certificates[idx];
            return _buildCertificateCard(cert, isNarrow);
          },
        );
      },
    );
  }

  Widget _buildCertificateCard(CertificateItem cert, bool isNarrow) {
    return Container(
      padding: EdgeInsets.all(isNarrow ? 12 : 16),
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: cardBorder, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: emeraldGreen.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.verified_rounded,
                  color: emeraldGreen,
                  size: 24,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      cert.courseTitle,
                      style: TextStyle(
                        color: textDark,
                        fontSize: isNarrow ? 13 : 14,
                        fontWeight: FontWeight.w900,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _s('certificateId', params: {'id': cert.certificateCode}),
                      style: TextStyle(
                        color: textGrey,
                        fontSize: isNarrow ? 9.5 : 10.5,
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(color: cardBorder, height: 1),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, bottomConstraints) {
              final isCompact = bottomConstraints.maxWidth < 360;
              if (isCompact) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      _s('issuedDate', params: {'date': cert.issueDate.split('T').first}),
                      style: const TextStyle(
                        color: textGrey,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: brandPrimary,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: const Icon(Icons.open_in_new_rounded, size: 14),
                        label: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            _s('viewCertificate'),
                            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                          ),
                        ),
                        onPressed: () {
                          HapticFeedback.lightImpact();
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CertificateDetailScreen(certificate: cert),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                );
              }
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      _s('issuedDate', params: {'date': cert.issueDate.split('T').first}),
                      style: const TextStyle(
                        color: textGrey,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: brandPrimary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.open_in_new_rounded, size: 14),
                    label: Text(
                      _s('viewCertificate'),
                      style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                    ),
                    onPressed: () {
                      HapticFeedback.lightImpact();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CertificateDetailScreen(certificate: cert),
                        ),
                      );
                    },
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _MilestoneData {
  final String icon;
  final String title;
  final String desc;
  final int requiredXp;
  final bool isUnlocked;
  final double progress;

  _MilestoneData({
    required this.icon,
    required this.title,
    required this.desc,
    required this.requiredXp,
    required this.isUnlocked,
    required this.progress,
  });
}