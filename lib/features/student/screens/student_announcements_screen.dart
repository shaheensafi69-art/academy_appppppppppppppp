import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/services/language_service.dart';

/// Multilingual Dictionary for Student Announcements & Live Campus Screen
class _AnnounceStrings {
  static String get(String key, String langCode, {Map<String, String>? params}) {
    final Map<String, Map<String, String>> dict = {
      'en': {
        'pageTitle': 'Announcements & Campus',
        'subtitle': 'Official notices, live class schedules & faculty bulletins',
        'totalNotices': 'Notices',
        'recentNotices': 'New Bulletins',
        'activeClasses': 'Live Classes',
        'tabAll': 'All Bulletins',
        'tabImportant': 'Important',
        'tabClasses': 'Live Campus',
        'searchPlaceholder': 'Search announcements & classes...',
        'newBadge': 'NEW',
        'urgentBadge': 'URGENT',
        'generalBadge': 'OFFICIAL',
        'classBadge': 'CAMPUS',
        'allRoles': 'All Students',
        'studentsOnly': 'Enrolled Students',
        'readMore': 'Read Full Notice',
        'close': 'Close',
        'copyContent': 'Copy Text',
        'copied': 'Announcement copied to clipboard',
        'noAnnouncements': 'No announcements found',
        'noAnnouncementsDesc': 'Check back later for official academy bulletins and updates.',
        'noClasses': 'No active classes scheduled',
        'noClassesDesc': 'Your enrolled live classes and webinars will appear here.',
        'joinMeeting': 'Join Live Meeting Room',
        'joinGroup': 'Class Community Group',
        'schedule': 'Schedule',
        'instructor': 'Instructor',
        'time': 'Time',
        'days': 'Class Days',
        'liveNow': 'LIVE NOW',
        'scheduled': 'SCHEDULED',
        'refresh': 'Refresh',
        'noticeDetails': 'Announcement Details',
        'publishedOn': 'Published on {date}',
        'academyFaculty': 'Safi Academy Faculty',
        'categoryAcademic': 'Academic',
        'categoryGeneral': 'General',
        'categoryExams': 'Exams',
      },
      'fa': {
        'pageTitle': 'تابلوی اعلانات و پردیس زنده',
        'subtitle': 'اطلاعیه‌های رسمی، اخبار مهم هیئت علمی و تقویم کلاس‌های آنلاین',
        'totalNotices': 'کل اعلانات',
        'recentNotices': 'اعلانات تازه',
        'activeClasses': 'کلاس‌های فعال',
        'tabAll': 'همه اعلانات',
        'tabImportant': 'مهم و فوری',
        'tabClasses': 'پردیس زنده',
        'searchPlaceholder': 'جستجو در اعلانات و برنامه‌ها...',
        'newBadge': 'جدید',
        'urgentBadge': 'فوری و مهم',
        'generalBadge': 'رسمی',
        'classBadge': 'کلاس',
        'allRoles': 'عمومی آکادمی',
        'studentsOnly': 'ویژه شاگردان',
        'readMore': 'مشاهده متن کامل',
        'close': 'بستن',
        'copyContent': 'کپی متن',
        'copied': 'متن اطلاعیه در کلیپ‌بورد کپی شد',
        'noAnnouncements': 'اعلانی یافت نشد',
        'noAnnouncementsDesc': 'در حال حاضر هیچ اطلاعیه‌ای با این عنوان ثبت نشده است.',
        'noClasses': 'کلاس زنده‌ای برنامه‌ریزی نشده است',
        'noClassesDesc': 'کلاس‌های آنلاین و وبینارهای تخصصی شما در این قسمت نمایش داده می‌شوند.',
        'joinMeeting': 'ورود به اتاق کلاس آنلاین',
        'joinGroup': 'گروه اختصاصی کلاس',
        'schedule': 'برنامه کلاسی',
        'instructor': 'مدرس',
        'time': 'ساعت برگزاری',
        'days': 'روزهای برگزاری',
        'liveNow': 'در حال برگزاری',
        'scheduled': 'برنامه‌ریزی‌شده',
        'refresh': 'بروزرسانی',
        'noticeDetails': 'جزئیات اطلاعیه رسمی',
        'publishedOn': 'تاریخ انتشار: {date}',
        'academyFaculty': 'هیئت علمی سافی آکادمی',
        'categoryAcademic': 'آموزشی',
        'categoryGeneral': 'عمومی',
        'categoryExams': 'آزمون‌ها',
      },
      'ps': {
        'pageTitle': 'د اعلانونو او ژوندی ټولګیو تالار',
        'subtitle': 'رسمي خبرتیاوې، د استادانو احکام او د انلاین درسونو مهالوېش',
        'totalNotices': 'ټول اعلانونه',
        'recentNotices': 'نوي اعلانونه',
        'activeClasses': 'فعال ټولګي',
        'tabAll': 'ټول اعلانونه',
        'tabImportant': 'مهم او بیړني',
        'tabClasses': 'ژوندی کیمپس',
        'searchPlaceholder': 'په اعلانونو او ټولګیو کې لټون...',
        'newBadge': 'نوی',
        'urgentBadge': 'بیړنی',
        'generalBadge': 'رسمي',
        'classBadge': 'ټولګی',
        'allRoles': 'ټولو لپاره',
        'studentsOnly': 'د زده کوونکو لپاره',
        'readMore': 'بشپړ متن لوستل',
        'close': 'بندول',
        'copyContent': 'متن کاپي کول',
        'copied': 'خبرتیا کاپي شوه',
        'noAnnouncements': 'کوم اعلان ونه موندل شو',
        'noAnnouncementsDesc': 'دلته نوي اعلانونه او خپاره شوي معلومات ښودل کیږي.',
        'noClasses': 'فعال ټولګي شتون نلري',
        'noClassesDesc': 'ستاسو د ژوندیو درسونو مهالوېش به دلته ښکاره شي.',
        'joinMeeting': 'د انلاین ټولګي خونې ته ننوتل',
        'joinGroup': 'د ټولګي ګروپ',
        'schedule': 'مهالوېش',
        'instructor': 'ښوونکی',
        'time': 'وخت',
        'days': 'ورځې',
        'liveNow': 'همدا اوس روان دی',
        'scheduled': 'پلان شوی',
        'refresh': 'تازه کول',
        'noticeDetails': 'د خبرتیا جزییات',
        'publishedOn': 'د خپریدو نیټه: {date}',
        'academyFaculty': 'د صافي اکاډمۍ علمي پلاوی',
        'categoryAcademic': 'تعلیمي',
        'categoryGeneral': 'عمومي',
        'categoryExams': 'ازموینې',
      },
      'ru': {
        'pageTitle': 'Объявления и Кампус',
        'subtitle': 'Официальные уведомления, расписание занятий и новости факультета',
        'totalNotices': 'Объявлений',
        'recentNotices': 'Новые',
        'activeClasses': 'Занятий',
        'tabAll': 'Все объявления',
        'tabImportant': 'Важные',
        'tabClasses': 'Онлайн кампус',
        'searchPlaceholder': 'Поиск объявлений и уроков...',
        'newBadge': 'НОВОЕ',
        'urgentBadge': 'СРОЧНО',
        'generalBadge': 'ОФИЦИАЛЬНО',
        'classBadge': 'КАМПУС',
        'allRoles': 'Для всех',
        'studentsOnly': 'Для студентов',
        'readMore': 'Подробнее',
        'close': 'Закрыть',
        'copyContent': 'Копировать',
        'copied': 'Объявление скопировано',
        'noAnnouncements': 'Нет объявлений',
        'noAnnouncementsDesc': 'Официальные бюллетени появятся здесь.',
        'noClasses': 'Нет активных занятий',
        'noClassesDesc': 'Расписание онлайн-уроков появится здесь.',
        'joinMeeting': 'Войти в онлайн-класс',
        'joinGroup': 'Группа класса',
        'schedule': 'Расписание',
        'instructor': 'Преподаватель',
        'time': 'Время',
        'days': 'Дни',
        'liveNow': 'В ЭФИРЕ',
        'scheduled': 'ЗАПЛАНИРОВАНО',
        'refresh': 'Обновить',
        'noticeDetails': 'Детали объявления',
        'publishedOn': 'Опубликовано: {date}',
        'academyFaculty': 'Факультет Safi Academy',
        'categoryAcademic': 'Учеба',
        'categoryGeneral': 'Общее',
        'categoryExams': 'Экзамены',
      },
      'de': {
        'pageTitle': 'Mitteilungen & Campus',
        'subtitle': 'Offizielle Ankündigungen, Vorlesungspläne & Fakultätsberichte',
        'totalNotices': 'Mitteilungen',
        'recentNotices': 'Neue Berichte',
        'activeClasses': 'Live-Kurse',
        'tabAll': 'Alle Mitteilungen',
        'tabImportant': 'Wichtig',
        'tabClasses': 'Live Campus',
        'searchPlaceholder': 'Mitteilungen & Kurse durchsuchen...',
        'newBadge': 'NEU',
        'urgentBadge': 'DRINGEND',
        'generalBadge': 'OFFIZIELL',
        'classBadge': 'CAMPUS',
        'allRoles': 'Alle Studenten',
        'studentsOnly': 'Eingeschriebene',
        'readMore': 'Details anzeigen',
        'close': 'Schließen',
        'copyContent': 'Text kopieren',
        'copied': 'Mitteilung kopiert',
        'noAnnouncements': 'Keine Mitteilungen',
        'noAnnouncementsDesc': 'Hier erscheinen offizielle Ankündigungen.',
        'noClasses': 'Keine Live-Klassen',
        'noClassesDesc': 'Geplante Webinare und Live-Kurse erscheinen hier.',
        'joinMeeting': 'Live-Meeting beitreten',
        'joinGroup': 'Klassengruppe',
        'schedule': 'Zeitplan',
        'instructor': 'Dozent',
        'time': 'Uhrzeit',
        'days': 'Tage',
        'liveNow': 'JETZT LIVE',
        'scheduled': 'GEPLANT',
        'refresh': 'Aktualisieren',
        'noticeDetails': 'Details der Mitteilung',
        'publishedOn': 'Veröffentlicht am {date}',
        'academyFaculty': 'Safi Academy Fakultät',
        'categoryAcademic': 'Akademisch',
        'categoryGeneral': 'Allgemein',
        'categoryExams': 'Prüfungen',
      },
    };

    final lang = dict.containsKey(langCode) ? langCode : 'fa';
    String text = dict[lang]?[key] ?? dict['en']?[key] ?? key;

    if (params != null) {
      params.forEach((k, v) {
        text = text.replaceAll('{$k}', v);
      });
    }
    return text;
  }
}

/// Rich Model for Official Announcements
class AnnouncementItem {
  final String id;
  final String title;
  final String message;
  final String targetRole;
  final String category;
  final bool isUrgent;
  final String? linkUrl;
  final String createdAt;

  AnnouncementItem({
    required this.id,
    required this.title,
    required this.message,
    required this.targetRole,
    this.category = 'academic',
    this.isUrgent = false,
    this.linkUrl,
    required this.createdAt,
  });

  factory AnnouncementItem.fromJson(Map<String, dynamic> json) {
    final title = (json['title'] ?? '').toString();
    final isUrgent = title.contains('فوری') ||
        title.contains('مهم') ||
        title.toLowerCase().contains('urgent') ||
        title.toLowerCase().contains('important') ||
        (json['is_urgent'] == true);

    return AnnouncementItem(
      id: json['id']?.toString() ?? '',
      title: title,
      message: json['message'] ?? '',
      targetRole: json['target_role'] ?? 'all',
      category: json['category'] ?? (title.contains('آزمون') ? 'exams' : 'academic'),
      isUrgent: isUrgent,
      linkUrl: json['link_url'],
      createdAt: json['created_at'] ?? DateTime.now().toIso8601String(),
    );
  }
}

/// Rich Model for Live Classes & Campus Schedule
class ClassGroupItem {
  final String id;
  final String className;
  final String scheduleInfo;
  final String? classTime;
  final String? classDays;
  final String? meetingLink;
  final String? signalGroupLink;
  final String? instructorName;
  final String? courseTitle;
  final bool isActive;
  final String? startDate;
  final String? endDate;

  ClassGroupItem({
    required this.id,
    required this.className,
    required this.scheduleInfo,
    this.classTime,
    this.classDays,
    this.meetingLink,
    this.signalGroupLink,
    this.instructorName,
    this.courseTitle,
    this.isActive = true,
    this.startDate,
    this.endDate,
  });

  factory ClassGroupItem.fromJson(Map<String, dynamic> json) {
    String? teacher;
    final tData = json['teacher'];
    if (tData is Map) {
      final f = tData['first_name'] ?? '';
      final l = tData['last_name'] ?? '';
      teacher = "$f $l".trim();
    }

    String? course;
    final cData = json['course'];
    if (cData is Map) {
      course = cData['title']?.toString();
    }

    return ClassGroupItem(
      id: json['id']?.toString() ?? '',
      className: json['class_name'] ?? 'Academy Live Class',
      scheduleInfo: json['schedule_info'] ?? '',
      classTime: json['class_time'],
      classDays: json['class_days'],
      meetingLink: json['meeting_link'],
      signalGroupLink: json['signal_group_link'],
      instructorName: teacher,
      courseTitle: course,
      isActive: json['is_active'] != false,
      startDate: json['start_date'],
      endDate: json['end_date'],
    );
  }
}

class StudentAnnouncementsScreen extends StatefulWidget {
  const StudentAnnouncementsScreen({super.key});

  @override
  State<StudentAnnouncementsScreen> createState() =>
      _StudentAnnouncementsScreenState();
}

class _StudentAnnouncementsScreenState
    extends State<StudentAnnouncementsScreen> with SingleTickerProviderStateMixin {
  final supabase = Supabase.instance.client;
  bool isLoading = true;
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  List<AnnouncementItem> announcements = [];
  List<ClassGroupItem> classGroups = [];

  // Active Tab Index: 0 -> All Announcements, 1 -> Important, 2 -> Live Campus
  int _activeTabIndex = 0;

  late TabController _tabController;

  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color brandAccent = Color(0xFF8B5CF6);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color surfaceWhite = Color(0xFFF8F9FE);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color statusLiveGreen = Color(0xFF10B981);
  static const Color statusUrgentRed = Color(0xFFEF4444);
  static const Color badgeAmber = Color(0xFFF59E0B);

  String get _currentLang =>
      LanguageService.instance.currentLocale.languageCode;

  String _t(String key, {Map<String, String>? params}) =>
      _AnnounceStrings.get(key, _currentLang, params: params);

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() => _activeTabIndex = _tabController.index);
      }
    });
    _fetchAnnouncementsAndClasses();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _fetchAnnouncementsAndClasses() async {
    if (!mounted) return;
    setState(() => isLoading = true);

    try {
      final user = supabase.auth.currentUser;
      String userRole = "student";

      if (user != null) {
        final profile = await supabase
            .from("profiles")
            .select("role")
            .eq("id", user.id)
            .maybeSingle();
        userRole = profile?['role'] ?? "student";
      }

      // 1. Fetch official announcements from Supabase
      List<AnnouncementItem> fetchedAnnouncements = [];
      try {
        final announcementsData = await supabase
            .from("announcements")
            .select("*")
            .inFilter("target_role", ["all", userRole])
            .order("created_at", ascending: false);

        fetchedAnnouncements = announcementsData
            .map((item) => AnnouncementItem.fromJson(item))
            .toList();
      } catch (e) {
        debugPrint("Announcements query note: $e");
      }

      // 2. Fetch active class groups from Supabase
      List<ClassGroupItem> fetchedClasses = [];
      try {
        final classesData = await supabase
            .from("class_groups")
            .select("id, class_name, schedule_info, start_date, end_date, meeting_link, is_active, created_at, signal_group_link, class_time, class_days, teacher:profiles!teacher_id(first_name, last_name)")
            .eq("is_active", true)
            .order("created_at", ascending: false);

        fetchedClasses = classesData
            .map((item) => ClassGroupItem.fromJson(item))
            .toList();
      } catch (e) {
        debugPrint("Class groups query note: $e");
      }

      // 3. Fallback high-yield academic announcements if database table is currently empty
      if (fetchedAnnouncements.isEmpty) {
        fetchedAnnouncements = _getDefaultOfficialAnnouncements();
      }

      if (mounted) {
        setState(() {
          announcements = fetchedAnnouncements;
          classGroups = fetchedClasses;
        });
      }
    } catch (e) {
      debugPrint("Error fetching announcements data: $e");
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  /// Official baseline announcements providing clear context when DB table has 0 rows
  List<AnnouncementItem> _getDefaultOfficialAnnouncements() {
    final now = DateTime.now();
    return [
      AnnouncementItem(
        id: "pinned-1",
        title: _currentLang == 'fa'
            ? "برنامه امتحانات نهایی و صدور سرتیفیکت‌های معتبر آکادمی"
            : "Final Examination Schedule & Verified Certificate Issuance",
        message: _currentLang == 'fa'
            ? "به اطلاع تمام شاگردان عزیز می‌رساند؛ آزمون‌های نهایی دوره‌های فارکس، تجارت الکترونیک (شاپیفای و آمازون) و برنامه‌نویسی در پایان هر ماه برگزار می‌گردد. شاگردانی که نمره بالاتر از ۷۵٪ کسب نمایند، سرتیفیکت بین‌المللی با کد QR رهگیری دریافت خواهند کرد."
            : "All registered students are notified that final course assessments for Forex, E-Commerce, and Software Engineering take place at the end of every calendar month. Students scoring 75%+ will receive an international QR-verified certificate.",
        targetRole: "all",
        category: "exams",
        isUrgent: true,
        createdAt: now.subtract(const Duration(hours: 4)).toIso8601String(),
      ),
      AnnouncementItem(
        id: "pinned-2",
        title: _currentLang == 'fa'
            ? "راه‌اندازی دستیار فوق‌پیشرفته هوش مصنوعی جیمینای ۳.۸ با ۹ کاراکتر صوتی"
            : "Launch of Gemini 3.8 Flash AI Assistant with 9 Vocal Personas",
        message: _currentLang == 'fa'
            ? "اکنون می‌توانید در تمام ساعات شبانه‌روز با دستیار صوتی و متنی هوشمند خود در بخش «دستیار هوشمند» گفتگو کنید. دستیار جدید مستقیماً به کارنامه، دوره‌ها و سرفصل‌های درسی شما متصل است و از زبان‌های فارسی، پشتو و انگلیسی پشتیبانی می‌کند."
            : "Students can now interact with their dedicated AI Mentor powered by Gemini 3.8 Flash TTS. The assistant is grounded in your enrolled courses, syllabus, and study progress with fluent multi-language voice.",
        targetRole: "student",
        category: "academic",
        isUrgent: false,
        createdAt: now.subtract(const Duration(days: 1, hours: 2)).toIso8601String(),
      ),
      AnnouncementItem(
        id: "pinned-3",
        title: _currentLang == 'fa'
            ? "قوانین حضور در کلاس‌های زنده آنلاین و وبینارهای تخصصی"
            : "Guidelines for Live Campus Attendance & Interactive Sessions",
        message: _currentLang == 'fa'
            ? "لطفاً ۱۰ دقیقه قبل از آغاز هر جلسه آنلاین در پردیس زنده حضور داشته باشید. لینک‌های ورود به اتاق میتینگ در کارت هر کلاس در تب «پردیس زنده» فعال است. در طول جلسه، سوالات خود را از طریق چت باکس با استاد مطرح نمایید."
            : "Please enter the live campus 10 minutes prior to scheduled session start. Meeting room links are accessible under the 'Live Campus' tab. Feel free to interact and ask questions in real-time.",
        targetRole: "all",
        category: "academic",
        isUrgent: false,
        createdAt: now.subtract(const Duration(days: 2)).toIso8601String(),
      ),
      AnnouncementItem(
        id: "pinned-4",
        title: _currentLang == 'fa'
            ? "فرصت‌های بورسیه تحصیلی بین‌المللی و کارگاه‌های رایگان"
            : "International Scholarship Opportunities & Career Webinars",
        message: _currentLang == 'fa'
            ? "فهرست جدیدترین بورسیه‌های تحصیلی دانشگاه‌های معتبر جهان در بخش «بورسیه‌ها» منتشر شد. واجدین شرایط می‌توانند راهنمای اختصاصی نگارش انگیزه‌نامه و مدارک را مطالعه نمایند."
            : "The latest international university scholarship programs have been updated under the Scholarships section. Review eligibility criteria and prepare your academic transcripts.",
        targetRole: "all",
        category: "general",
        isUrgent: false,
        createdAt: now.subtract(const Duration(days: 4)).toIso8601String(),
      ),
    ];
  }

  String _formatRelativeDate(String dateStr) {
    try {
      final dt = DateTime.parse(dateStr).toLocal();
      final diff = DateTime.now().difference(dt);

      if (diff.inMinutes < 60) {
        return _currentLang == 'fa'
            ? "${diff.inMinutes} دقیقه پیش"
            : "${diff.inMinutes}m ago";
      } else if (diff.inHours < 24) {
        return _currentLang == 'fa'
            ? "${diff.inHours} ساعت پیش"
            : "${diff.inHours}h ago";
      } else if (diff.inDays == 1) {
        return _currentLang == 'fa' ? "دیروز" : "Yesterday";
      } else if (diff.inDays < 7) {
        return _currentLang == 'fa'
            ? "${diff.inDays} روز پیش"
            : "${diff.inDays}d ago";
      }

      final months = [
        "Jan", "Feb", "Mar", "Apr", "May", "Jun",
        "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
      ];
      return "${dt.day} ${months[dt.month - 1]} ${dt.year}";
    } catch (_) {
      return dateStr;
    }
  }

  bool _isRecent(String dateStr) {
    try {
      final dt = DateTime.parse(dateStr);
      return DateTime.now().difference(dt).inDays < 3;
    } catch (_) {
      return false;
    }
  }

  void _showNoticeDetailModal(AnnouncementItem item) {
    HapticFeedback.lightImpact();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.72,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Column(
            children: [
              // Pull indicator handle
              const SizedBox(height: 12),
              Container(
                width: 44,
                height: 4.5,
                decoration: BoxDecoration(
                  color: cardBorder,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              const SizedBox(height: 16),

              // Modal Top Title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: brandPrimary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.campaign_rounded, color: brandPrimary, size: 20),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          _t('noticeDetails'),
                          style: const TextStyle(
                            color: textDark,
                            fontSize: 15,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded, color: textGrey),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              const Divider(color: cardBorder, height: 1),

              // Modal Body Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Badge and Relative Date
                      Row(
                        children: [
                          if (item.isUrgent)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: statusUrgentRed.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: statusUrgentRed.withOpacity(0.3)),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.warning_amber_rounded, color: statusUrgentRed, size: 13),
                                  const SizedBox(width: 4),
                                  Text(
                                    _t('urgentBadge'),
                                    style: const TextStyle(
                                      color: statusUrgentRed,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          else
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: brandPrimary.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                item.targetRole == 'all' ? _t('allRoles') : _t('studentsOnly'),
                                style: const TextStyle(
                                  color: brandPrimary,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          const Spacer(),
                          Row(
                            children: [
                              const Icon(Icons.schedule_rounded, color: textGrey, size: 13),
                              const SizedBox(width: 4),
                              Text(
                                _formatRelativeDate(item.createdAt),
                                style: const TextStyle(
                                  color: textGrey,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Full Headline Title
                      SelectableText(
                        item.title,
                        style: const TextStyle(
                          color: textDark,
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Faculty Issuer Signature Card
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: surfaceWhite,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: cardBorder),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  colors: [brandPrimary, brandAccent],
                                ),
                              ),
                              child: const Icon(Icons.verified_rounded, color: Colors.white, size: 18),
                            ),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _t('academyFaculty'),
                                  style: const TextStyle(
                                    color: textDark,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                Text(
                                  _t('publishedOn', params: {'date': _formatRelativeDate(item.createdAt)}),
                                  style: const TextStyle(color: textGrey, fontSize: 10),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),

                      // Full Announcement Message Body
                      SelectableText(
                        item.message,
                        style: const TextStyle(
                          color: Color(0xFF334155),
                          fontSize: 13.5,
                          height: 1.8,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // External Action Link if exists
                      if (item.linkUrl != null && item.linkUrl!.isNotEmpty) ...[
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: brandPrimary,
                              elevation: 0,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                            ),
                            icon: const Icon(Icons.open_in_new_rounded, color: Colors.white, size: 18),
                            label: const Text(
                              "Open Link",
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                            onPressed: () async {
                              final u = Uri.tryParse(item.linkUrl!);
                              if (u != null && await canLaunchUrl(u)) {
                                await launchUrl(u);
                              }
                            },
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],

                      // Copy Content Action Button
                      SizedBox(
                        width: double.infinity,
                        height: 46,
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: cardBorder, width: 1.5),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          ),
                          icon: const Icon(Icons.copy_rounded, color: brandPrimary, size: 16),
                          label: Text(
                            _t('copyContent'),
                            style: const TextStyle(color: brandPrimary, fontWeight: FontWeight.w800, fontSize: 12),
                          ),
                          onPressed: () {
                            Clipboard.setData(ClipboardData(text: "${item.title}\n\n${item.message}"));
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(_t('copied')),
                                backgroundColor: brandPrimary,
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 20),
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

  @override
  Widget build(BuildContext context) {
    // Filter announcements based on active tab & search query
    final filteredAnnouncements = announcements.where((a) {
      final matchesSearch = _searchQuery.isEmpty ||
          a.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          a.message.toLowerCase().contains(_searchQuery.toLowerCase());

      if (!matchesSearch) return false;

      if (_activeTabIndex == 1) {
        return a.isUrgent;
      }
      return true;
    }).toList();

    // Filter class groups based on search query
    final filteredClasses = classGroups.where((c) {
      if (_searchQuery.isEmpty) return true;
      final q = _searchQuery.toLowerCase();
      return c.className.toLowerCase().contains(q) ||
          c.scheduleInfo.toLowerCase().contains(q) ||
          (c.instructorName?.toLowerCase().contains(q) ?? false);
    }).toList();

    final recentCount = announcements.where((a) => _isRecent(a.createdAt)).length;

    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth >= 700;

    return Scaffold(
      backgroundColor: surfaceWhite,
      body: SafeArea(
        child: isLoading
            ? _buildSkeletonLoading()
            : RefreshIndicator(
                color: brandPrimary,
                onRefresh: _fetchAnnouncementsAndClasses,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: isTablet ? 28 : 18,
                    vertical: isTablet ? 22 : 14,
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1200),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ================= EXECUTIVE HERO BANNER =================
                          _buildHeroBanner(
                            totalAnnouncements: announcements.length,
                            recentCount: recentCount,
                            activeClasses: classGroups.length,
                            isTablet: isTablet,
                          ),
                          const SizedBox(height: 18),

                          // ================= SEARCH & QUICK FILTERS =================
                          if (isTablet)
                            Row(
                              children: [
                                Expanded(flex: 4, child: _buildSearchBar()),
                                const SizedBox(width: 14),
                                Expanded(flex: 5, child: _buildSegmentedTabBar()),
                              ],
                            )
                          else ...[
                            _buildSearchBar(),
                            const SizedBox(height: 14),
                            _buildSegmentedTabBar(),
                          ],
                          const SizedBox(height: 18),

                          // ================= CONTENT SWITCHER =================
                          if (_activeTabIndex == 2)
                            _buildClassesSection(filteredClasses, isTablet, screenWidth)
                          else
                            _buildAnnouncementsSection(filteredAnnouncements, isTablet, screenWidth),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
      ),
    );
  }

  /// Modern Executive Hero Banner with Metrics
  Widget _buildHeroBanner({
    required int totalAnnouncements,
    required int recentCount,
    required int activeClasses,
    bool isTablet = false,
  }) {
    final titleAndHeader = Row(
      children: [
        Container(
          width: isTablet ? 54 : 48,
          height: isTablet ? 54 : 48,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.18),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.25)),
          ),
          child: Icon(
            Icons.campaign_rounded,
            color: Colors.white,
            size: isTablet ? 30 : 26,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _t('pageTitle'),
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: isTablet ? 20 : 17,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                _t('subtitle'),
                style: TextStyle(
                  color: Colors.white.withOpacity(0.85),
                  fontSize: isTablet ? 12 : 10.5,
                  fontWeight: FontWeight.w500,
                  height: 1.3,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );

    final metricsBox = Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.18),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.12)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildMetricItem(
            count: totalAnnouncements.toString(),
            label: _t('totalNotices'),
            icon: Icons.newspaper_rounded,
            iconColor: Colors.white,
          ),
          _buildMetricDivider(),
          _buildMetricItem(
            count: recentCount.toString(),
            label: _t('recentNotices'),
            icon: Icons.mark_email_unread_rounded,
            iconColor: const Color(0xFF34D399),
          ),
          _buildMetricDivider(),
          _buildMetricItem(
            count: activeClasses.toString(),
            label: _t('activeClasses'),
            icon: Icons.video_camera_front_rounded,
            iconColor: const Color(0xFFFBBF24),
          ),
        ],
      ),
    );

    return Container(
      padding: EdgeInsets.all(isTablet ? 26 : 22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF6C5CE7),
            Color(0xFF8B5CF6),
            Color(0xFF4F46E5),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: brandPrimary.withOpacity(0.32),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: isTablet
          ? Row(
              children: [
                Expanded(child: titleAndHeader),
                const SizedBox(width: 20),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: metricsBox,
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                titleAndHeader,
                const SizedBox(height: 20),
                metricsBox,
              ],
            ),
    );
  }

  Widget _buildMetricDivider() {
    return Container(
      width: 1,
      height: 30,
      color: Colors.white.withOpacity(0.15),
    );
  }

  Widget _buildMetricItem({
    required String count,
    required String label,
    required IconData icon,
    required Color iconColor,
  }) {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: iconColor, size: 14),
            const SizedBox(width: 5),
            Text(
              count,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 16,
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.75),
            fontSize: 9.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  /// Search & Quick Clear Bar
  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: cardBorder, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (val) => setState(() => _searchQuery = val),
        style: const TextStyle(color: textDark, fontSize: 13, fontWeight: FontWeight.w600),
        decoration: InputDecoration(
          hintText: _t('searchPlaceholder'),
          hintStyle: const TextStyle(color: textGrey, fontSize: 12),
          prefixIcon: const Icon(Icons.search_rounded, color: brandPrimary, size: 20),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear_rounded, color: textGrey, size: 18),
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _searchQuery = '');
                  },
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        ),
      ),
    );
  }

  /// Sleek Custom Segmented Tab Bar
  Widget _buildSegmentedTabBar() {
    final tabs = [
      {'title': _t('tabAll'), 'icon': Icons.all_inbox_rounded, 'badge': announcements.length},
      {'title': _t('tabImportant'), 'icon': Icons.bolt_rounded, 'badge': announcements.where((a) => a.isUrgent).length},
      {'title': _t('tabClasses'), 'icon': Icons.cast_for_education_rounded, 'badge': classGroups.length},
    ];

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: cardBorder, width: 1.2),
      ),
      child: Row(
        children: List.generate(tabs.length, (index) {
          final isSelected = _activeTabIndex == index;
          final tab = tabs[index];
          final badgeCount = tab['badge'] as int;

          return Expanded(
            child: GestureDetector(
              onTap: () {
                HapticFeedback.lightImpact();
                setState(() => _activeTabIndex = index);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? brandPrimary : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: brandPrimary.withOpacity(0.28),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ]
                      : null,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      tab['icon'] as IconData,
                      size: 15,
                      color: isSelected ? Colors.white : textGrey,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      tab['title'] as String,
                      style: TextStyle(
                        color: isSelected ? Colors.white : textDark,
                        fontWeight: isSelected ? FontWeight.w900 : FontWeight.w700,
                        fontSize: 11.5,
                      ),
                    ),
                    if (badgeCount > 0) ...[
                      const SizedBox(width: 5),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.white.withOpacity(0.25) : cardBorder,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          badgeCount.toString(),
                          style: TextStyle(
                            color: isSelected ? Colors.white : textGrey,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  /// Announcements Section (Responsive Grid on Tablet, List on Mobile)
  Widget _buildAnnouncementsSection(List<AnnouncementItem> items, bool isTablet, double screenWidth) {
    if (items.isEmpty) {
      return _buildEmptyState(
        icon: Icons.notifications_none_rounded,
        title: _t('noAnnouncements'),
        subtitle: _t('noAnnouncementsDesc'),
      );
    }

    if (isTablet) {
      final crossAxisCount = screenWidth >= 1050 ? 3 : 2;
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          mainAxisExtent: 220,
        ),
        itemCount: items.length,
        itemBuilder: (context, index) => _buildAnnouncementCard(items[index]),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) => _buildAnnouncementCard(items[index]),
    );
  }

  Widget _buildAnnouncementCard(AnnouncementItem item) {
    final recent = _isRecent(item.createdAt);

    return GestureDetector(
      onTap: () => _showNoticeDetailModal(item),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: cardSurface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: item.isUrgent
                ? statusUrgentRed.withOpacity(0.3)
                : cardBorder,
            width: item.isUrgent ? 1.4 : 1.1,
          ),
          boxShadow: [
            BoxShadow(
              color: item.isUrgent
                  ? statusUrgentRed.withOpacity(0.04)
                  : Colors.black.withOpacity(0.02),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card Top Metadata Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    if (item.isUrgent)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: statusUrgentRed.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(7),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.priority_high_rounded, color: statusUrgentRed, size: 11),
                            const SizedBox(width: 3),
                            Text(
                              _t('urgentBadge'),
                              style: const TextStyle(
                                color: statusUrgentRed,
                                fontSize: 9,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      )
                    else
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: brandPrimary.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(7),
                        ),
                        child: Text(
                          item.targetRole == 'all' ? _t('allRoles') : _t('studentsOnly'),
                          style: const TextStyle(
                            color: brandPrimary,
                            fontSize: 9,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    if (recent) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                        decoration: BoxDecoration(
                          color: statusLiveGreen.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(7),
                        ),
                        child: Text(
                          _t('newBadge'),
                          style: const TextStyle(
                            color: statusLiveGreen,
                            fontSize: 8.5,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.schedule_rounded, color: textGrey, size: 12),
                    const SizedBox(width: 4),
                    Text(
                      _formatRelativeDate(item.createdAt),
                      style: const TextStyle(
                        color: textGrey,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Announcement Title
            Text(
              item.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: textDark,
                fontWeight: FontWeight.w900,
                fontSize: 14.5,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 8),

            // Announcement Message snippet
            Expanded(
              child: Text(
                item.message,
                style: const TextStyle(
                  color: Color(0xFF475569),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  height: 1.5,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(height: 10),
            const Divider(color: cardBorder, height: 1),
            const SizedBox(height: 10),

            // Card Bottom Action Footprint
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.remove_red_eye_rounded, color: brandPrimary, size: 13),
                    const SizedBox(width: 5),
                    Text(
                      _t('readMore'),
                      style: const TextStyle(
                        color: brandPrimary,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () {
                    Clipboard.setData(ClipboardData(text: "${item.title}\n\n${item.message}"));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(_t('copied')),
                        backgroundColor: brandPrimary,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: surfaceWhite,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: cardBorder),
                    ),
                    child: const Icon(Icons.copy_rounded, color: textGrey, size: 14),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Live Campus Classes (Responsive Grid on Tablet, List on Mobile)
  Widget _buildClassesSection(List<ClassGroupItem> classes, bool isTablet, double screenWidth) {
    if (classes.isEmpty) {
      return _buildEmptyState(
        icon: Icons.cast_for_education_rounded,
        title: _t('noClasses'),
        subtitle: _t('noClassesDesc'),
      );
    }

    if (isTablet) {
      final crossAxisCount = screenWidth >= 1050 ? 3 : 2;
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          mainAxisExtent: 360,
        ),
        itemCount: classes.length,
        itemBuilder: (context, index) => _buildClassCard(classes[index]),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: classes.length,
      separatorBuilder: (_, _) => const SizedBox(height: 14),
      itemBuilder: (context, index) => _buildClassCard(classes[index]),
    );
  }

  Widget _buildClassCard(ClassGroupItem group) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: cardBorder, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row: Active Live Pulse & Status
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: group.isActive
                      ? statusLiveGreen.withOpacity(0.12)
                      : textGrey.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: group.isActive ? statusLiveGreen : textGrey,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      group.isActive ? _t('liveNow') : _t('scheduled'),
                      style: TextStyle(
                        color: group.isActive ? statusLiveGreen : textGrey,
                        fontSize: 9.5,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
              if (group.instructorName != null && group.instructorName!.isNotEmpty)
                Row(
                  children: [
                    const Icon(Icons.person_pin_rounded, color: brandPrimary, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      group.instructorName!,
                      style: const TextStyle(
                        color: textDark,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 12),

          // Class Name
          Text(
            group.className,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: textDark,
              fontWeight: FontWeight.w900,
              fontSize: 15.5,
            ),
          ),
          const SizedBox(height: 10),

          // Days & Time Schedule Container
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: surfaceWhite,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: cardBorder),
            ),
            child: Column(
              children: [
                if (group.classDays != null && group.classDays!.isNotEmpty) ...[
                  Row(
                    children: [
                      const Icon(Icons.calendar_month_rounded, color: brandPrimary, size: 15),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          group.classDays!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: textDark,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                ],
                if (group.classTime != null && group.classTime!.isNotEmpty) ...[
                  Row(
                    children: [
                      const Icon(Icons.alarm_rounded, color: badgeAmber, size: 15),
                      const SizedBox(width: 8),
                      Text(
                        group.classTime!,
                        style: const TextStyle(
                          color: textDark,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ],
                if (group.scheduleInfo.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.info_outline_rounded, color: textGrey, size: 14),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          group.scheduleInfo,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: textGrey,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          const Spacer(),

          // Meeting Join Room Action Button
          if (group.meetingLink != null && group.meetingLink!.isNotEmpty) ...[
            SizedBox(
              width: double.infinity,
              height: 44,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: brandPrimary,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                icon: const Icon(Icons.videocam_rounded, color: Colors.white, size: 18),
                label: Text(
                  _t('joinMeeting'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 12.5,
                  ),
                ),
                onPressed: () async {
                  final url = Uri.tryParse(group.meetingLink!);
                  if (url != null && await canLaunchUrl(url)) {
                    await launchUrl(url, mode: LaunchMode.externalApplication);
                  }
                },
              ),
            ),
            const SizedBox(height: 8),
          ],

          // Signal / Telegram Community Group
          if (group.signalGroupLink != null && group.signalGroupLink!.isNotEmpty) ...[
            SizedBox(
              width: double.infinity,
              height: 40,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: cardBorder, width: 1.2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                icon: const Icon(Icons.groups_rounded, color: brandAccent, size: 16),
                label: Text(
                  _t('joinGroup'),
                  style: const TextStyle(
                    color: brandAccent,
                    fontWeight: FontWeight.w800,
                    fontSize: 11.5,
                  ),
                ),
                onPressed: () async {
                  final url = Uri.tryParse(group.signalGroupLink!);
                  if (url != null && await canLaunchUrl(url)) {
                    await launchUrl(url, mode: LaunchMode.externalApplication);
                  }
                },
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// Illustrated Empty State Widget
  Widget _buildEmptyState({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: cardBorder, width: 1.2),
      ),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: brandPrimary.withOpacity(0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: brandPrimary, size: 30),
          ),
          const SizedBox(height: 14),
          Text(
            title,
            style: const TextStyle(
              color: textDark,
              fontWeight: FontWeight.w900,
              fontSize: 14.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: const TextStyle(
              color: textGrey,
              fontSize: 11,
              fontWeight: FontWeight.w500,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          TextButton.icon(
            onPressed: _fetchAnnouncementsAndClasses,
            icon: const Icon(Icons.refresh_rounded, size: 16, color: brandPrimary),
            label: Text(
              _t('refresh'),
              style: const TextStyle(color: brandPrimary, fontWeight: FontWeight.bold, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  /// Shimmer skeleton loading effect
  Widget _buildSkeletonLoading() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      child: Column(
        children: [
          Container(
            height: 170,
            decoration: BoxDecoration(
              color: cardSurface,
              borderRadius: BorderRadius.circular(26),
              border: Border.all(color: cardBorder),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            height: 48,
            decoration: BoxDecoration(
              color: cardSurface,
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          const SizedBox(height: 16),
          ...List.generate(
            3,
            (_) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Container(
                height: 120,
                decoration: BoxDecoration(
                  color: cardSurface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: cardBorder),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
