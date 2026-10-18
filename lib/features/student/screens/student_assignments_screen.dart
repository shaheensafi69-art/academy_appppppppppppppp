import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/services/language_service.dart';
import '../../../core/localization/l10n_extensions.dart';
import 'student_assignment_detail_screen.dart';

// ==========================================
// 📚 DATA MODELS FOR ATTENDANCE & ASSIGNMENTS
// ==========================================

class ClassGroupForAttendance {
  final String id;
  final String className;
  final String? meetingLink;
  final String? signalGroupLink;
  final String? classTime;
  final String? classDays;
  final String? teacherName;
  final String? teacherAvatar;
  final bool isActive;
  bool alreadySigned;
  DateTime? signedAt;

  ClassGroupForAttendance({
    required this.id,
    required this.className,
    this.meetingLink,
    this.signalGroupLink,
    this.classTime,
    this.classDays,
    this.teacherName,
    this.teacherAvatar,
    this.isActive = false,
    required this.alreadySigned,
    this.signedAt,
  });
}

class AssignmentItem {
  final String id;
  final String? courseId;
  final String courseName;
  final String? courseCategory;
  final String title;
  final String description;
  final String deadline;
  String status; // "pending", "submitted", "graded", "overdue"
  final String? fileUrl;
  final String? submissionId;
  final String? submissionDate;
  final dynamic grade;
  final String? feedback;
  final dynamic maxScore;
  final String? attachmentUrl;

  AssignmentItem({
    required this.id,
    this.courseId,
    required this.courseName,
    this.courseCategory,
    required this.title,
    required this.description,
    required this.deadline,
    required this.status,
    this.fileUrl,
    this.submissionId,
    this.submissionDate,
    this.grade,
    this.feedback,
    this.maxScore = 100,
    this.attachmentUrl,
  });
}

class AttendanceLogItem {
  final String id;
  final String classGroupId;
  final String className;
  final String status; // "present", "late", "excused"
  final String sessionDate;
  final DateTime? createdAt;

  AttendanceLogItem({
    required this.id,
    required this.classGroupId,
    required this.className,
    required this.status,
    required this.sessionDate,
    this.createdAt,
  });
}

// ==========================================
// 🌍 MULTILINGUAL DICTIONARY (FA, PS, EN, RU, DE)
// ==========================================

class _AssignmentsStrings {
  static String get(String key) {
    final lang = LanguageService.instance.currentLanguageCode;
    final Map<String, Map<String, String>> dict = {
      'fa': {
        'academicPortal': 'سامانه جامع تکالیف و حضور و غیاب',
        'attendanceRate': 'نرخ حضور در کلاس',
        'completedTasks': 'تکالیف تحویل‌شده',
        'pendingTasks': 'در انتظار اقدام',
        'averageGrade': 'میانگین نمرات',
        'streakDays': 'روز حضور متوالی',
        'viewAttendanceLog': 'کارنامه و سوابق حاضری',
        'todaysClasses': 'کلاس‌های امروز و ثبت حاضری',
        'todaysClassesDesc': 'ثبت به‌موقع حضور برای حفظ انضباط علمی و دریافت امتیاز الزامی است.',
        'liveSession': 'کلاس زنده در حال برگزاری',
        'signedPresent': 'حاضری شما ثبت شد (حاضر) ✅',
        'signAttendance': 'ثبت فوری حاضری ✍️',
        'signingAttendance': 'در حال ثبت...',
        'joinTeams': 'ورود به کلاس آنلاین',
        'signalCommunity': 'گروه گفتگوی کلاس',
        'noClassesToday': 'امروز کلاسی برای ثبت حضور برنامه‌ریزی نشده است.',
        'assignmentsHub': 'تکالیف و پروژه‌های آکادمیک',
        'searchPlaceholder': 'جستجو در تکالیف یا دوره‌ها...',
        'all': 'همه',
        'toDo': 'در انتظار انجام',
        'submitted': 'ارسال‌شده',
        'graded': 'نمره‌داده‌شده',
        'overdue': 'دارای تأخیر',
        'deadline': 'مهلت تحویل',
        'points': 'نمره',
        'viewDetails': 'مشاهده جزئیات و ارسال',
        'dueToday': 'امروز آخرین مهلت است!',
        'hoursLeft': 'ساعت تا پایان مهلت',
        'daysLeft': 'روز باقی‌مانده',
        'overdueBadge': 'مهلت قانونی به پایان رسیده',
        'submittedReview': 'در انتظار تصحیح استاد',
        'attendanceRecorded': 'حاضری شما با موفقیت ثبت شد 🎉',
        'attendanceFailed': 'خطا در ثبت حاضری. لطفاً اتصال اینترنت را بررسی فرمایید.',
        'attendanceHistoryTitle': 'سوابق و کارنامه حضور در جلسات',
        'attendanceHistoryDesc': 'گزارش کامل جلسات برگزار شده و وضعیت حضور شما در آکادمی صافی',
        'present': 'حاضر',
        'late': 'با تأخیر',
        'excused': 'موجه',
        'noLogsYet': 'هنوز سابقه‌ای در سیستم ثبت نشده است.',
        'totalSessions': 'مجموع جلسات ارزیابی شده',
        'excellentDiscipline': 'انضباط تحصیلی عالی',
        'regularDiscipline': 'انضباط خوب',
        'needsImprovement': 'نیازمند بهبود حضور',
        'close': 'بستن',
        'noAssignmentsFound': 'هیچ تکلیفی با این مشخصات یافت نشد.',
      },
      'ps': {
        'academicPortal': 'د دندو او حاضرۍ هراړخیز سیسټم',
        'attendanceRate': 'د حاضرۍ عمومي کچه',
        'completedTasks': 'سپارل شوې دندې',
        'pendingTasks': 'د اقدام په تمه',
        'averageGrade': 'د نومرو اوسط',
        'streakDays': 'پرله پسې ورځې',
        'viewAttendanceLog': 'د حاضرۍ کارنامه او تاریخچه',
        'todaysClasses': 'د نن ورځې ټولګي او حاضري',
        'todaysClassesDesc': 'د علمي امتیازاتو د ساتلو لپاره په خپل وخت حاضري ثبت کړئ.',
        'liveSession': 'ژوندۍ ناسته روانه ده',
        'signedPresent': 'ستاسو حاضري ثبت شوه (حاضر) ✅',
        'signAttendance': 'فوري حاضري ولیکئ ✍️',
        'signingAttendance': 'د ثبتولو په حال کې...',
        'joinTeams': 'آنلاین ټولګي ته ننوتل',
        'signalCommunity': 'د ټولګي بحث ګروپ',
        'noClassesToday': 'نن د حاضري ثبت لپاره کوم ټولګی نشته.',
        'assignmentsHub': 'اکاډمیکې دندې او پروژې',
        'searchPlaceholder': 'په دندو یا دورو کې لټون...',
        'all': 'ټول',
        'toDo': 'د ترسره کولو په تمه',
        'submitted': 'سپارل شوی',
        'graded': 'نمرې ورکړل شوې',
        'overdue': 'وخت تېر شوی',
        'deadline': 'د سپارلو مهلت',
        'points': 'نمرې',
        'viewDetails': 'د جزیاتو لیدل او سپارل',
        'dueToday': 'نن وروستۍ ورځ ده!',
        'hoursLeft': 'ساعتونه پاتې دي',
        'daysLeft': 'ورځې پاتې دي',
        'overdueBadge': 'ټاکلی وخت پای ته ورسېد',
        'submittedReview': 'د ښوونکي د کتنې په تمه',
        'attendanceRecorded': 'ستاسو حاضري په بریالیتوب سره ثبت شوه 🎉',
        'attendanceFailed': 'د حاضرۍ ثبتولو کې تېروتنه وشوه.',
        'attendanceHistoryTitle': 'د ناستو د حاضرۍ کارنامه',
        'attendanceHistoryDesc': 'په صافي اکاډمۍ کې ستاسو د حاضرۍ بشپړ راپور',
        'present': 'حاضر',
        'late': 'په ځنډ',
        'excused': 'موجه',
        'noLogsYet': 'تر اوسه هیڅ ریکارډ نشته.',
        'totalSessions': 'ټولې ثبت شوې ناستې',
        'excellentDiscipline': 'عالي تحصیلي نظم',
        'regularDiscipline': 'ښه نظم',
        'needsImprovement': 'پاملرنې ته اړتیا لري',
        'close': 'بندول',
        'noAssignmentsFound': 'هیڅ دنده ونه موندل شوه.',
      },
      'en': {
        'academicPortal': 'Comprehensive Academic & Attendance System',
        'attendanceRate': 'Attendance Rate',
        'completedTasks': 'Submitted Tasks',
        'pendingTasks': 'Action Required',
        'averageGrade': 'Grade Average',
        'streakDays': 'Day Streak',
        'viewAttendanceLog': 'Attendance Log & Records',
        'todaysClasses': "Today's Live Classes & Attendance",
        'todaysClassesDesc': 'Timely check-in is required to maintain your academic standing and earn XP.',
        'liveSession': 'Live Class in Session',
        'signedPresent': 'Checked-in (Present) ✅',
        'signAttendance': 'Check-in Now ✍️',
        'signingAttendance': 'Checking in...',
        'joinTeams': 'Join Live Room',
        'signalCommunity': 'Signal Group',
        'noClassesToday': 'No classes scheduled for attendance check-in today.',
        'assignmentsHub': 'Academic Assignments & Projects',
        'searchPlaceholder': 'Search assignments or courses...',
        'all': 'All',
        'toDo': 'To Do',
        'submitted': 'Submitted',
        'graded': 'Graded',
        'overdue': 'Overdue',
        'deadline': 'Deadline',
        'points': 'Pts',
        'viewDetails': 'View Details & Submit',
        'dueToday': 'Due Today!',
        'hoursLeft': 'hours left',
        'daysLeft': 'days left',
        'overdueBadge': 'Submission Deadline Passed',
        'submittedReview': 'Awaiting Faculty Grading',
        'attendanceRecorded': 'Attendance successfully recorded! 🎉',
        'attendanceFailed': 'Could not record attendance. Please retry.',
        'attendanceHistoryTitle': 'Attendance History & Performance',
        'attendanceHistoryDesc': 'Comprehensive record of all scheduled sessions and attendance logs.',
        'present': 'Present',
        'late': 'Late',
        'excused': 'Excused',
        'noLogsYet': 'No attendance records logged yet.',
        'totalSessions': 'Total Evaluated Sessions',
        'excellentDiscipline': 'Outstanding Standing',
        'regularDiscipline': 'Good Standing',
        'needsImprovement': 'Attendance Alert',
        'close': 'Close',
        'noAssignmentsFound': 'No assignments matching your criteria were found.',
      },
      'ru': {
        'academicPortal': 'Академический портал заданий и посещаемости',
        'attendanceRate': 'Посещаемость',
        'completedTasks': 'Сдано заданий',
        'pendingTasks': 'К выполнению',
        'averageGrade': 'Средний балл',
        'streakDays': 'Дней подряд',
        'viewAttendanceLog': 'Журнал посещаемости',
        'todaysClasses': 'Занятия на сегодня и отметка',
        'todaysClassesDesc': 'Своевременная отметка обязательна для сохранения рейтинга.',
        'liveSession': 'Идет онлайн занятие',
        'signedPresent': 'Отмечено (Присутствовал) ✅',
        'signAttendance': 'Отметиться сейчас ✍️',
        'signingAttendance': 'Сохранение...',
        'joinTeams': 'Войти в занятие',
        'signalCommunity': 'Чат класса',
        'noClassesToday': 'На сегодня занятий не запланировано.',
        'assignmentsHub': 'Центр заданий и проектов',
        'searchPlaceholder': 'Поиск заданий или курсов...',
        'all': 'Все',
        'toDo': 'К выполнению',
        'submitted': 'Сдано',
        'graded': 'Проверено',
        'overdue': 'Просрочено',
        'deadline': 'Срок сдачи',
        'points': 'баллов',
        'viewDetails': 'Подробнее и сдать',
        'dueToday': 'Срок сдачи сегодня!',
        'hoursLeft': 'ч. осталось',
        'daysLeft': 'дн. осталось',
        'overdueBadge': 'Срок сдачи истек',
        'submittedReview': 'На проверке у преподавателя',
        'attendanceRecorded': 'Посещение успешно зафиксировано! 🎉',
        'attendanceFailed': 'Не удалось зафиксировать отметку.',
        'attendanceHistoryTitle': 'История и статистика посещений',
        'attendanceHistoryDesc': 'Полный журнал посещаемости занятий в Safi Academy',
        'present': 'Присутствовал',
        'late': 'Опоздание',
        'excused': 'Уважительная',
        'noLogsYet': 'Записей о посещениях пока нет.',
        'totalSessions': 'Всего записей',
        'excellentDiscipline': 'Отличная дисциплина',
        'regularDiscipline': 'Хорошая дисциплина',
        'needsImprovement': 'Требуется улучшение',
        'close': 'Закрыть',
        'noAssignmentsFound': 'Заданий по выбранным фильтрам не найдено.',
      },
      'de': {
        'academicPortal': 'Akademisches Aufgaben- & Anwesenheitsportal',
        'attendanceRate': 'Anwesenheitsrate',
        'completedTasks': 'Eingereichte Aufgaben',
        'pendingTasks': 'Handlungsbedarf',
        'averageGrade': 'Notendurchschnitt',
        'streakDays': 'Tage in Folge',
        'viewAttendanceLog': 'Anwesenheitsprotokoll',
        'todaysClasses': 'Heutige Vorlesungen & Check-in',
        'todaysClassesDesc': 'Pünktliches Einchecken sichert Ihren akademischen Status.',
        'liveSession': 'Live-Sitzung läuft',
        'signedPresent': 'Anwesenheit bestätigt ✅',
        'signAttendance': 'Jetzt einchecken ✍️',
        'signingAttendance': 'Wird gespeichert...',
        'joinTeams': 'Online-Klasse beitreten',
        'signalCommunity': 'Signal-Gruppe',
        'noClassesToday': 'Heute stehen keine Kurse an.',
        'assignmentsHub': 'Akademische Aufgaben & Projekte',
        'searchPlaceholder': 'Aufgaben oder Kurse suchen...',
        'all': 'Alle',
        'toDo': 'Zu erledigen',
        'submitted': 'Eingereicht',
        'graded': 'Bewertet',
        'overdue': 'Überfällig',
        'deadline': 'Frist',
        'points': 'Punkte',
        'viewDetails': 'Details & Einreichen',
        'dueToday': 'Heute fällig!',
        'hoursLeft': 'Std. verbleibend',
        'daysLeft': 'Tage verbleibend',
        'overdueBadge': 'Abgabefrist abgelaufen',
        'submittedReview': 'Wartet auf Dozentenbewertung',
        'attendanceRecorded': 'Anwesenheit erfolgreich erfasst! 🎉',
        'attendanceFailed': 'Fehler beim Erfassen der Anwesenheit.',
        'attendanceHistoryTitle': 'Anwesenheitshistorie & Leistung',
        'attendanceHistoryDesc': 'Vollständige Übersicht aller bisherigen Kurssitzungen',
        'present': 'Anwesend',
        'late': 'Verspätet',
        'excused': 'Entschuldigt',
        'noLogsYet': 'Bislang keine Einträge vorhanden.',
        'totalSessions': 'Gesamtzahl Sitzungen',
        'excellentDiscipline': 'Ausgezeichnete Beteiligung',
        'regularDiscipline': 'Gute Beteiligung',
        'needsImprovement': 'Verbesserungsbedarf',
        'close': 'Schließen',
        'noAssignmentsFound': 'Keine Aufgaben für diese Auswahl gefunden.',
      },
    };

    final selectedDict = dict[lang] ?? dict['fa'] ?? {};
    return selectedDict[key] ?? dict['en']?[key] ?? key;
  }
}

// ==========================================
// 🚀 STUDENT ASSIGNMENTS SCREEN
// ==========================================

class StudentAssignmentsScreen extends StatefulWidget {
  const StudentAssignmentsScreen({super.key});

  @override
  State<StudentAssignmentsScreen> createState() =>
      _StudentAssignmentsScreenState();
}

class _StudentAssignmentsScreenState extends State<StudentAssignmentsScreen> {
  final supabase = Supabase.instance.client;
  bool isLoading = true;
  List<AssignmentItem> assignments = [];
  List<ClassGroupForAttendance> todayClasses = [];
  List<AttendanceLogItem> attendanceHistory = [];

  String filter = "pending"; // "all", "pending", "submitted", "graded", "overdue"
  String searchQuery = "";
  final TextEditingController searchController = TextEditingController();

  String? signingId;

  // Ultra-premium Color Palette
  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color brandDark = Color(0xFF4834D4);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color surfaceWhite = Color(0xFFF8F9FE);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color emeraldGreen = Color(0xFF10B981);
  static const Color amberWarning = Color(0xFFF59E0B);
  static const Color roseDanger = Color(0xFFEF4444);
  static const Color skyBlue = Color(0xFF0EA5E9);

  @override
  void initState() {
    super.initState();
    _fetchAllData();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // ==========================================
  // 🔄 DATABASE SYNCHRONIZATION
  // ==========================================

  Future<void> _fetchAllData() async {
    setState(() => isLoading = true);
    try {
      final user = supabase.auth.currentUser;
      if (user == null) return;
      final userId = user.id;

      final now = DateTime.now();
      final todayDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";

      // ۱. دریافت تمامی لاگ‌های حاضری کاربر
      List<dynamic>? myLogs;
      try {
        final logsRes = await supabase
            .from("attendance_logs")
            .select("id, class_group_id, status, session_date, created_at")
            .eq("student_id", userId)
            .order("session_date", ascending: false);
        myLogs = logsRes as List?;
      } catch (logErr) {
        debugPrint("Notice: attendance_logs query fallback: $logErr");
      }

      final signedClassIds = <String>{};
      attendanceHistory = [];

      if (myLogs != null) {
        for (final item in myLogs) {
          final sDate =
              (item['session_date'] ?? item['created_at'])?.toString() ?? '';
          if (sDate.startsWith(todayDate)) {
            final cgId = item['class_group_id']?.toString();
            if (cgId != null) signedClassIds.add(cgId);
          }

          attendanceHistory.add(
            AttendanceLogItem(
              id: item['id']?.toString() ?? '',
              classGroupId: item['class_group_id']?.toString() ?? '',
              className: '', // Populated below with enrolled class names
              status: item['status']?.toString() ?? 'present',
              sessionDate: sDate.split('T')[0],
              createdAt: item['created_at'] != null
                  ? DateTime.tryParse(item['created_at'].toString())
                  : null,
            ),
          );
        }
      }

      // ۲. دریافت کلاس‌های ثبت‌نام شده شاگرد از جدول class_students و class_groups
      final enrollments = await supabase
          .from("class_students")
          .select(
            "class_group_id, class_groups(id, class_name, meeting_link, signal_group_link, class_time, class_days, is_active, teacher:profiles!teacher_id(first_name, last_name, avatar_url))",
          )
          .eq("student_id", userId);

      final Map<String, String> classIdToName = {};

      todayClasses = (enrollments as List).map((item) {
        final cgObj = item['class_groups'];
        final cg = cgObj is List ? (cgObj.isNotEmpty ? cgObj[0] : null) : cgObj;
        final teacherObj = cg?['teacher'];
        final teacherData =
            teacherObj is List ? (teacherObj.isNotEmpty ? teacherObj[0] : null) : teacherObj;

        final tFirst = teacherData?['first_name'] ?? '';
        final tLast = teacherData?['last_name'] ?? '';
        final teacherFullName = ('$tFirst $tLast').trim();

        final classId = cg?['id']?.toString() ?? '';
        final className = cg?['class_name']?.toString() ?? 'Class';
        classIdToName[classId] = className;

        return ClassGroupForAttendance(
          id: classId,
          className: className,
          meetingLink: cg?['meeting_link'],
          signalGroupLink: cg?['signal_group_link'],
          classTime: cg?['class_time'],
          classDays: cg?['class_days'],
          teacherName: teacherFullName.isNotEmpty ? teacherFullName : null,
          teacherAvatar: teacherData?['avatar_url'],
          isActive: cg?['is_active'] == true,
          alreadySigned: signedClassIds.contains(classId),
        );
      }).toList();

      // نام کلاس‌ها را در تاریخچه حاضری ست می‌کنیم
      attendanceHistory = attendanceHistory.map((item) {
        final name = classIdToName[item.classGroupId] ?? 'Academy Session';
        return AttendanceLogItem(
          id: item.id,
          classGroupId: item.classGroupId,
          className: name,
          status: item.status,
          sessionDate: item.sessionDate,
          createdAt: item.createdAt,
        );
      }).toList();

      // ۳. دریافت تکالیف متصل به دوره‌های ثبت‌نامی شاگرد
      final assignmentEnrollments = await supabase
          .from("enrollments")
          .select("course_id, courses(id, title, category)")
          .eq("student_id", userId);

      assignments = [];

      if ((assignmentEnrollments as List).isNotEmpty) {
        final courseIds =
            assignmentEnrollments.map((e) => e['course_id']).toList();

        final allAssignments = await supabase
            .from("assignments")
            .select("*")
            .inFilter("course_id", courseIds)
            .order("deadline", ascending: true);

        final submissions = await supabase
            .from("assignment_submissions")
            .select("*")
            .eq("student_id", userId);

        assignments = (allAssignments as List).map((task) {
          final enrollment = assignmentEnrollments.firstWhere(
            (e) => e['course_id'] == task['course_id'],
            orElse: () => <String, dynamic>{},
          );
          final coursesObj = enrollment['courses'];
          final courseData =
              coursesObj is List ? (coursesObj.isNotEmpty ? coursesObj[0] : null) : coursesObj;
          final courseName = courseData?['title'] ?? 'General Course';
          final courseCategory = courseData?['category'] ?? 'Academy';

          final submission = (submissions as List?)?.firstWhere(
            (sub) => sub['assignment_id'] == task['id'],
            orElse: () => null,
          );

          String status = "pending";
          final deadlineStr = task['deadline']?.toString() ?? '';
          DateTime? deadlineDate;
          if (deadlineStr.isNotEmpty) {
            deadlineDate = DateTime.tryParse(deadlineStr);
          }

          if (submission != null) {
            status = submission['grade'] != null ? "graded" : "submitted";
          } else if (deadlineDate != null && deadlineDate.isBefore(now)) {
            status = "overdue";
          }

          return AssignmentItem(
            id: task['id']?.toString() ?? '',
            courseId: task['course_id']?.toString(),
            courseName: courseName,
            courseCategory: courseCategory,
            title: task['title']?.toString() ?? 'Assignment',
            description: task['description']?.toString() ?? '',
            deadline: deadlineStr,
            status: status,
            fileUrl: submission?['file_url']?.toString(),
            submissionId: submission?['id']?.toString(),
            submissionDate: submission?['created_at']?.toString(),
            grade: submission?['grade'],
            feedback: submission?['feedback']?.toString(),
            maxScore: task['max_score'] ?? task['points'] ?? 100,
            attachmentUrl: task['attachment_url'] ?? task['file_url'],
          );
        }).toList();
      }
    } catch (e) {
      debugPrint("Academic DB Error: $e");
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  // ==========================================
  // ✍️ SMART ATTENDANCE SIGNING
  // ==========================================

  Future<void> _handleSignAttendance(String classGroupId) async {
    HapticFeedback.mediumImpact();
    setState(() => signingId = classGroupId);

    try {
      final user = supabase.auth.currentUser;
      if (user == null) return;

      final now = DateTime.now();
      final todayDate =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";

      await supabase.from("attendance_logs").insert({
        'class_group_id': classGroupId,
        'student_id': user.id,
        'status': 'present',
        'session_date': todayDate,
      });

      setState(() {
        final cls = todayClasses.firstWhere((c) => c.id == classGroupId);
        cls.alreadySigned = true;
        cls.signedAt = now;

        attendanceHistory.insert(
          0,
          AttendanceLogItem(
            id: 'temp-${now.millisecondsSinceEpoch}',
            classGroupId: classGroupId,
            className: cls.className,
            status: 'present',
            sessionDate: todayDate,
            createdAt: now,
          ),
        );
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle_rounded, color: Colors.white),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    _AssignmentsStrings.get('attendanceRecorded'),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            backgroundColor: emeraldGreen,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        );
      }
    } catch (e) {
      debugPrint("Attendance error: $e");
      // اگر خطای یکتایی بود (کاربر قبلاً ثبت شده)، وضعیت را حاضر نشان می‌دهیم
      if (e.toString().contains('duplicate') || e.toString().contains('unique')) {
        setState(() {
          final cls = todayClasses.firstWhere((c) => c.id == classGroupId);
          cls.alreadySigned = true;
        });
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_AssignmentsStrings.get('attendanceFailed')),
            backgroundColor: roseDanger,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => signingId = null);
    }
  }

  Future<void> _launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $urlString');
    }
  }

  // ==========================================
  // 📊 CALCULATED ACADEMIC METRICS
  // ==========================================

  int get totalCount => assignments.length;
  int get pendingCount => assignments.where((t) => t.status == "pending").length;
  int get submittedCount =>
      assignments.where((t) => t.status == "submitted").length;
  int get gradedCount => assignments.where((t) => t.status == "graded").length;
  int get overdueCount => assignments.where((t) => t.status == "overdue").length;

  double get averageGrade {
    final gradedTasks = assignments.where((t) => t.grade != null).toList();
    if (gradedTasks.isEmpty) return 100.0;
    double sum = 0;
    for (var t in gradedTasks) {
      final val = double.tryParse(t.grade.toString()) ?? 0;
      sum += val;
    }
    return sum / gradedTasks.length;
  }

  double get attendanceRate {
    if (attendanceHistory.isEmpty) return 100.0;
    final presentCount =
        attendanceHistory.where((log) => log.status == 'present').length;
    return (presentCount / attendanceHistory.length) * 100;
  }

  int get attendanceStreak {
    if (attendanceHistory.isEmpty) return 0;
    // محاسبه روزهای متوالی بدون غیبت
    int streak = 0;
    for (var log in attendanceHistory) {
      if (log.status == 'present') {
        streak++;
      } else {
        break;
      }
    }
    return streak > 0 ? streak : 1;
  }

  List<AssignmentItem> get filteredAssignments {
    return assignments.where((task) {
      // فیلتر تب‌ها
      bool matchesFilter = false;
      if (filter == "all") {
        matchesFilter = true;
      } else if (filter == "pending") {
        matchesFilter = task.status == "pending";
      } else if (filter == "submitted") {
        matchesFilter = task.status == "submitted";
      } else if (filter == "graded") {
        matchesFilter = task.status == "graded";
      } else if (filter == "overdue") {
        matchesFilter = task.status == "overdue";
      }

      // فیلتر سرچ متن
      if (!matchesFilter) return false;
      if (searchQuery.trim().isEmpty) return true;

      final q = searchQuery.toLowerCase().trim();
      return task.title.toLowerCase().contains(q) ||
          task.courseName.toLowerCase().contains(q) ||
          task.description.toLowerCase().contains(q);
    }).toList();
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case "overdue":
        return roseDanger;
      case "submitted":
        return skyBlue;
      case "graded":
        return emeraldGreen;
      default:
        return amberWarning;
    }
  }

  String _formatDeadline(String deadlineStr) {
    if (deadlineStr.isEmpty) return '';
    final dt = DateTime.tryParse(deadlineStr);
    if (dt == null) return deadlineStr;

    final now = DateTime.now();
    final diff = dt.difference(now);

    if (diff.isNegative) {
      return _AssignmentsStrings.get('overdueBadge');
    } else if (diff.inHours < 24) {
      return "${diff.inHours} ${_AssignmentsStrings.get('hoursLeft')} ⏳";
    } else {
      return "${diff.inDays} ${_AssignmentsStrings.get('daysLeft')} (${dt.month}/${dt.day})";
    }
  }

  // ==========================================
  // 🎨 BUILD METHOD
  // ==========================================

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth >= 750;

    return RefreshIndicator(
      color: brandPrimary,
      backgroundColor: cardSurface,
      onRefresh: _fetchAllData,
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: isTablet ? 24.0 : 16.0,
          vertical: isTablet ? 20.0 : 16.0,
        ),
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ۱. بنر و داشبورد اجرایی شاخص‌های علمی
                _buildExecutiveHeroCard(),
                const SizedBox(height: 22),

                // ۲. بخش کلاس‌های امروز و حاضری هوشمند
                _buildAttendanceSection(isTablet, screenWidth),
                const SizedBox(height: 26),

                // ۳. مرکز تکالیف، سرچ و تب‌های فیلتر
                _buildAssignmentsHeader(),
                const SizedBox(height: 14),

                // نوار جستجو
                _buildSearchBar(),
                const SizedBox(height: 12),

                // فیلترهای افقی اسکرول‌پذیر
                _buildHorizontalFilterTabs(),
                const SizedBox(height: 16),

                // لیست کارت‌های تکالیف
                _buildAssignmentsList(isTablet, screenWidth),
                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ==========================================
  // 🌟 EXECUTIVE STATS HERO BANNER
  // ==========================================

  Widget _buildExecutiveHeroCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF5B45E0), Color(0xFF7E6CF3), Color(0xFF6C5CE7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: brandPrimary.withValues(alpha: 0.35),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          // الگوهای تزیینی دایره‌ای در پس‌زمینه
          Positioned(
            right: -30,
            top: -30,
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
          ),
          Positioned(
            left: -40,
            bottom: -40,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.05),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(22.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ردیف بالایی: عنوان و دکمه تاریخچه حاضری
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.3),
                              ),
                            ),
                            child: const Icon(
                              Icons.school_rounded,
                              color: Colors.white,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  context.l10n.assignmentsAttendance,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: -0.3,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  _AssignmentsStrings.get('academicPortal'),
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.85),
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    // دکمه باز کردن کارنامه حاضری
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: _showAttendanceHistoryModal,
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.22),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.4),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.history_edu_rounded,
                                color: Colors.white,
                                size: 15,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                _AssignmentsStrings.get('viewAttendanceLog'),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // شبکه آمار ۴ تایی
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Row(
                    children: [
                      // ۱. نرخ حاضری
                      Expanded(
                        child: _buildMetricTile(
                          icon: Icons.how_to_reg_rounded,
                          value: "${attendanceRate.toStringAsFixed(0)}%",
                          label: _AssignmentsStrings.get('attendanceRate'),
                          color: Colors.white,
                        ),
                      ),
                      _buildMetricDivider(),
                      // ۲. تکالیف انجام شده
                      Expanded(
                        child: _buildMetricTile(
                          icon: Icons.task_alt_rounded,
                          value: "$gradedCount/$totalCount",
                          label: _AssignmentsStrings.get('completedTasks'),
                          color: Colors.white,
                        ),
                      ),
                      _buildMetricDivider(),
                      // ۳. میانگین نمرات
                      Expanded(
                        child: _buildMetricTile(
                          icon: Icons.grade_rounded,
                          value: averageGrade.toStringAsFixed(0),
                          label: _AssignmentsStrings.get('averageGrade'),
                          color: const Color(0xFFFFD166),
                        ),
                      ),
                      _buildMetricDivider(),
                      // ۴. روزهای متوالی (استریک)
                      Expanded(
                        child: _buildMetricTile(
                          icon: Icons.local_fire_department_rounded,
                          value: "$attendanceStreak 🔥",
                          label: _AssignmentsStrings.get('streakDays'),
                          color: const Color(0xFFFF7675),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricDivider() {
    return Container(
      width: 1,
      height: 38,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      color: Colors.white.withValues(alpha: 0.2),
    );
  }

  Widget _buildMetricTile({
    required IconData icon,
    required String value,
    required String label,
    required Color color,
  }) {
    return Column(
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 14,
            fontWeight: FontWeight.w900,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.85),
            fontSize: 8.5,
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  // ==========================================
  // ✍️ TODAY'S ATTENDANCE SECTION
  // ==========================================

  Widget _buildAttendanceSection(bool isTablet, double screenWidth) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 4,
                  height: 18,
                  decoration: BoxDecoration(
                    color: brandPrimary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  _AssignmentsStrings.get('todaysClasses'),
                  style: const TextStyle(
                    color: textDark,
                    fontWeight: FontWeight.w900,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
              decoration: BoxDecoration(
                color: brandPrimary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                "${todayClasses.length} ${_AssignmentsStrings.get('points') == 'Pts' ? 'Classes' : 'کلاس'}",
                style: const TextStyle(
                  color: brandPrimary,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          _AssignmentsStrings.get('todaysClassesDesc'),
          style: const TextStyle(
            color: textGrey,
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 12),

        if (isLoading)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(24.0),
              child: CircularProgressIndicator(
                color: brandPrimary,
                strokeWidth: 2.5,
              ),
            ),
          )
        else if (todayClasses.isNotEmpty)
          isTablet
              ? GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: screenWidth >= 1100 ? 3 : 2,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    mainAxisExtent: 165,
                  ),
                  itemCount: todayClasses.length,
                  itemBuilder: (context, index) {
                    final cls = todayClasses[index];
                    return _buildClassAttendanceCard(cls);
                  },
                )
              : ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: todayClasses.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final cls = todayClasses[index];
                    return _buildClassAttendanceCard(cls);
                  },
                )
        else
          _buildNoClassesCard(),
      ],
    );
  }

  Widget _buildClassAttendanceCard(ClassGroupForAttendance cls) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: cls.alreadySigned
              ? emeraldGreen.withValues(alpha: 0.3)
              : (cls.isActive ? brandPrimary.withValues(alpha: 0.4) : cardBorder),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ردیف عنوان کلاس و نشان لایو
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: cls.alreadySigned
                        ? [emeraldGreen, const Color(0xFF059669)]
                        : [brandPrimary, brandDark],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  cls.alreadySigned
                      ? Icons.verified_rounded
                      : Icons.video_camera_front_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            cls.className,
                            style: const TextStyle(
                              color: textDark,
                              fontWeight: FontWeight.w900,
                              fontSize: 14,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (cls.isActive) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: roseDanger.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: roseDanger.withValues(alpha: 0.3),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  decoration: const BoxDecoration(
                                    color: roseDanger,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  _AssignmentsStrings.get('liveSession'),
                                  style: const TextStyle(
                                    color: roseDanger,
                                    fontSize: 9,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    // نام استاد و زمان
                    Row(
                      children: [
                        if (cls.teacherName != null) ...[
                          const Icon(
                            Icons.person_pin_rounded,
                            size: 13,
                            color: textGrey,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            cls.teacherName!,
                            style: const TextStyle(
                              color: textGrey,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 10),
                        ],
                        if (cls.classTime != null) ...[
                          const Icon(
                            Icons.schedule_rounded,
                            size: 13,
                            color: textGrey,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            cls.classTime!,
                            style: const TextStyle(
                              color: textGrey,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // خط جداکننده نرم
          Container(height: 1, color: cardBorder.withValues(alpha: 0.7)),
          const SizedBox(height: 12),

          // ردیف دکمه‌های عملیاتی: ثبت حاضری + ورود به روم + سیگنال
          Row(
            children: [
              // دکمه وضعیت حاضری
              Expanded(
                flex: 5,
                child: cls.alreadySigned
                    ? Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 10,
                        ),
                        decoration: BoxDecoration(
                          color: emeraldGreen.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: emeraldGreen.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.check_circle_rounded,
                              color: emeraldGreen,
                              size: 16,
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                _AssignmentsStrings.get('signedPresent'),
                                style: const TextStyle(
                                  color: emeraldGreen,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w900,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: brandPrimary,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 11),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: signingId == cls.id
                            ? null
                            : () => _handleSignAttendance(cls.id),
                        child: signingId == cls.id
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.edit_note_rounded,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    _AssignmentsStrings.get('signAttendance'),
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ],
                              ),
                      ),
              ),
              const SizedBox(width: 8),

              // دکمه ورود به جلسه (اگر لینک موجود بود)
              if (cls.meetingLink != null && cls.meetingLink!.isNotEmpty)
                IconButton.filledTonal(
                  style: IconButton.styleFrom(
                    backgroundColor: skyBlue.withValues(alpha: 0.12),
                    foregroundColor: skyBlue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: const Icon(Icons.video_call_rounded, size: 20),
                  tooltip: _AssignmentsStrings.get('joinTeams'),
                  onPressed: () => _launchURL(cls.meetingLink!),
                ),

              // دکمه گروه سیگنال
              if (cls.signalGroupLink != null &&
                  cls.signalGroupLink!.isNotEmpty)
                IconButton.filledTonal(
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.indigo.withValues(alpha: 0.12),
                    foregroundColor: Colors.indigo,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: const Icon(Icons.forum_rounded, size: 19),
                  tooltip: _AssignmentsStrings.get('signalCommunity'),
                  onPressed: () => _launchURL(cls.signalGroupLink!),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNoClassesCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: cardBorder, width: 1.5),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: brandPrimary.withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.event_available_rounded,
              color: brandPrimary,
              size: 28,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            _AssignmentsStrings.get('noClassesToday'),
            style: const TextStyle(
              color: textDark,
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // ==========================================
  // 📝 ASSIGNMENTS SECTION HEADER & SEARCH
  // ==========================================

  Widget _buildAssignmentsHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: 4,
              height: 18,
              decoration: BoxDecoration(
                color: brandPrimary,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              _AssignmentsStrings.get('assignmentsHub'),
              style: const TextStyle(
                color: textDark,
                fontWeight: FontWeight.w900,
                fontSize: 15,
              ),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: brandPrimary.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            "${filteredAssignments.length} ${_AssignmentsStrings.get('all')}",
            style: const TextStyle(
              color: brandPrimary,
              fontSize: 10,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: cardBorder, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        controller: searchController,
        onChanged: (val) => setState(() => searchQuery = val),
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        decoration: InputDecoration(
          hintText: _AssignmentsStrings.get('searchPlaceholder'),
          hintStyle: const TextStyle(color: textGrey, fontSize: 11),
          prefixIcon: const Icon(Icons.search_rounded, color: textGrey, size: 20),
          suffixIcon: searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear_rounded, size: 18, color: textGrey),
                  onPressed: () {
                    searchController.clear();
                    setState(() => searchQuery = "");
                  },
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
        ),
      ),
    );
  }

  Widget _buildHorizontalFilterTabs() {
    final tabs = [
      {'id': 'all', 'label': _AssignmentsStrings.get('all'), 'count': totalCount},
      {'id': 'pending', 'label': _AssignmentsStrings.get('toDo'), 'count': pendingCount},
      {'id': 'submitted', 'label': _AssignmentsStrings.get('submitted'), 'count': submittedCount},
      {'id': 'graded', 'label': _AssignmentsStrings.get('graded'), 'count': gradedCount},
      {'id': 'overdue', 'label': _AssignmentsStrings.get('overdue'), 'count': overdueCount},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: tabs.map((tab) {
          final isSelected = filter == tab['id'];
          final count = tab['count'] as int;

          return GestureDetector(
            onTap: () => setState(() => filter = tab['id'] as String),
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? brandPrimary : cardSurface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isSelected ? brandPrimary : cardBorder,
                  width: 1.3,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: brandPrimary.withValues(alpha: 0.25),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : null,
              ),
              child: Row(
                children: [
                  Text(
                    tab['label'] as String,
                    style: TextStyle(
                      color: isSelected ? Colors.white : textDark,
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  if (count > 0) ...[
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.white.withValues(alpha: 0.25)
                            : cardBorder,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "$count",
                        style: TextStyle(
                          color: isSelected ? Colors.white : textDark,
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ==========================================
  // 📋 ASSIGNMENTS LIST
  // ==========================================

  Widget _buildAssignmentsList(bool isTablet, double screenWidth) {
    final list = filteredAssignments;

    if (list.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(36),
        decoration: BoxDecoration(
          color: cardSurface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: cardBorder, width: 1.5),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: brandPrimary.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.assignment_turned_in_outlined,
                color: brandPrimary,
                size: 36,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              _AssignmentsStrings.get('noAssignmentsFound'),
              style: const TextStyle(
                color: textDark,
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    if (isTablet) {
      final crossAxisCount = screenWidth >= 1100 ? 3 : 2;
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          mainAxisExtent: 220,
        ),
        itemCount: list.length,
        itemBuilder: (context, index) {
          final task = list[index];
          return _buildAssignmentCard(task);
        },
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: list.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final task = list[index];
        return _buildAssignmentCard(task);
      },
    );
  }

  Widget _buildAssignmentCard(AssignmentItem task) {
    final statusColor = _getStatusColor(task.status);
    final deadlineText = _formatDeadline(task.deadline);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => StudentAssignmentDetailScreen(assignment: task),
          ),
        ).then((_) => _fetchAllData());
      },
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: cardSurface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: cardBorder, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ردیف نام دوره و وضعیت
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: brandPrimary.withValues(alpha: 0.09),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          task.courseName,
                          style: const TextStyle(
                            color: brandPrimary,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: cardBorder,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          "${task.maxScore} ${_AssignmentsStrings.get('points')}",
                          style: const TextStyle(
                            color: textGrey,
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: statusColor.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: statusColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        _getStatusLabel(task.status),
                        style: TextStyle(
                          color: statusColor,
                          fontSize: 9.5,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // عنوان تکلیف
            Text(
              task.title,
              style: const TextStyle(
                color: textDark,
                fontWeight: FontWeight.w900,
                fontSize: 15,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 5),

            // خلاصه شرح تکلیف
            if (task.description.isNotEmpty)
              Text(
                task.description,
                style: const TextStyle(
                  color: textGrey,
                  fontSize: 11,
                  height: 1.4,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            const SizedBox(height: 14),

            // ردیف پایینی: مهلت زمانی یا نمره
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: surfaceWhite,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: cardBorder),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        task.status == 'graded'
                            ? Icons.verified_rounded
                            : Icons.access_time_rounded,
                        size: 14,
                        color: task.status == 'graded'
                            ? emeraldGreen
                            : (task.status == 'overdue' ? roseDanger : textGrey),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        task.status == 'graded'
                            ? "${_AssignmentsStrings.get('averageGrade')}: ${task.grade} / ${task.maxScore} ⭐"
                            : deadlineText,
                        style: TextStyle(
                          color: task.status == 'graded'
                              ? emeraldGreen
                              : (task.status == 'overdue'
                                  ? roseDanger
                                  : textDark),
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        _AssignmentsStrings.get('viewDetails'),
                        style: const TextStyle(
                          color: brandPrimary,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 11,
                        color: brandPrimary,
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
  }

  String _getStatusLabel(String status) {
    switch (status) {
      case "overdue":
        return _AssignmentsStrings.get('overdue');
      case "submitted":
        return _AssignmentsStrings.get('submitted');
      case "graded":
        return _AssignmentsStrings.get('graded');
      default:
        return _AssignmentsStrings.get('toDo');
    }
  }

  // ==========================================
  // 📜 ATTENDANCE HISTORY BOTTOM SHEET
  // ==========================================

  void _showAttendanceHistoryModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.78,
          decoration: const BoxDecoration(
            color: cardSurface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          child: Column(
            children: [
              // اهرم کشیدن مودال
              const SizedBox(height: 12),
              Container(
                width: 44,
                height: 5,
                decoration: BoxDecoration(
                  color: cardBorder,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 16),

              // هدر مودال
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _AssignmentsStrings.get('attendanceHistoryTitle'),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            color: textDark,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _AssignmentsStrings.get('attendanceHistoryDesc'),
                          style: const TextStyle(fontSize: 10, color: textGrey),
                        ),
                      ],
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded, color: textDark),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // کارت خلاصه وضعیت نظم
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        brandPrimary.withValues(alpha: 0.08),
                        cardSurface,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: brandPrimary.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          Text(
                            "${attendanceRate.toStringAsFixed(0)}%",
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                              color: brandPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _AssignmentsStrings.get('attendanceRate'),
                            style: const TextStyle(
                              fontSize: 10,
                              color: textGrey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Container(width: 1, height: 35, color: cardBorder),
                      Column(
                        children: [
                          Text(
                            "${attendanceHistory.length}",
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                              color: textDark,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _AssignmentsStrings.get('totalSessions'),
                            style: const TextStyle(
                              fontSize: 10,
                              color: textGrey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Container(width: 1, height: 35, color: cardBorder),
                      Column(
                        children: [
                          Text(
                            attendanceRate >= 90
                                ? "⭐⭐⭐"
                                : (attendanceRate >= 75 ? "⭐⭐" : "⭐"),
                            style: const TextStyle(fontSize: 16),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            attendanceRate >= 90
                                ? _AssignmentsStrings.get('excellentDiscipline')
                                : _AssignmentsStrings.get('regularDiscipline'),
                            style: const TextStyle(
                              fontSize: 9.5,
                              color: textGrey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // لیست لاگ‌های جلسات
              Expanded(
                child: attendanceHistory.isEmpty
                    ? Center(
                        child: Text(
                          _AssignmentsStrings.get('noLogsYet'),
                          style: const TextStyle(
                            color: textGrey,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        physics: const BouncingScrollPhysics(),
                        itemCount: attendanceHistory.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final log = attendanceHistory[index];
                          final isPresent = log.status == 'present';

                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: surfaceWhite,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: cardBorder),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: (isPresent ? emeraldGreen : amberWarning)
                                        .withValues(alpha: 0.12),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    isPresent
                                        ? Icons.check_circle_rounded
                                        : Icons.access_time_filled_rounded,
                                    color: isPresent
                                        ? emeraldGreen
                                        : amberWarning,
                                    size: 18,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        log.className,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w800,
                                          fontSize: 13,
                                          color: textDark,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        log.sessionDate,
                                        style: const TextStyle(
                                          fontSize: 10,
                                          color: textGrey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: (isPresent
                                            ? emeraldGreen
                                            : amberWarning)
                                        .withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    isPresent
                                        ? _AssignmentsStrings.get('present')
                                        : _AssignmentsStrings.get('late'),
                                    style: TextStyle(
                                      color: isPresent
                                          ? emeraldGreen
                                          : amberWarning,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ),
                              ],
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
  }
}
