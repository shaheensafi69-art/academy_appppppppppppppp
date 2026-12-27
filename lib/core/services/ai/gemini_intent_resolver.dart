import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'gemini_characters_service.dart';

/// Detailed representation of a student's enrolled course
class EnrolledCourseInfo {
  final String id;
  final String title;
  final String category;
  final String instructor;
  final int progressPercentage;
  final String description;
  final List<String> lessons;
  final String? classSchedule;
  final String? enrolledAt;

  EnrolledCourseInfo({
    required this.id,
    required this.title,
    required this.category,
    required this.instructor,
    required this.progressPercentage,
    required this.description,
    required this.lessons,
    this.classSchedule,
    this.enrolledAt,
  });
}

/// Enriched snapshot of student academic status in Safi Academy
class StudentAcademicContext {
  final String studentName;
  final String studentEmail;
  final List<EnrolledCourseInfo> enrolledCourses;
  final List<String> enrolledClassGroups;
  final List<String> academyCatalog;
  final List<String> teachers;

  StudentAcademicContext({
    required this.studentName,
    required this.studentEmail,
    required this.enrolledCourses,
    required this.enrolledClassGroups,
    required this.academyCatalog,
    required this.teachers,
  });

  List<String> get courseTitles => enrolledCourses.map((c) => c.title).toList();
}

enum StudentQueryIntent {
  enrolledCourses,
  nextLessonOrSyllabus,
  liveSchedule,
  forexTrading,
  ecommerceAmazonShopify,
  codingWebAi,
  ieltsLanguage,
  technicalIssue,
  generalAcademic,
}

/// Dedicated intent detection and student context grounding engine
class GeminiIntentResolver {
  static final GeminiIntentResolver instance = GeminiIntentResolver._internal();
  GeminiIntentResolver._internal();

  final SupabaseClient _supabase = Supabase.instance.client;

  /// Fetch full student context from Supabase
  Future<StudentAcademicContext> fetchContext(String studentId) async {
    String studentName = "Student";
    String studentEmail = "";
    List<EnrolledCourseInfo> enrolledCourses = [];
    List<String> enrolledClassGroups = [];
    List<String> academyCatalog = [];
    List<String> teachers = [];

    try {
      // 1. Profile information
      final profile = await _supabase
          .from("profiles")
          .select("first_name, last_name, email")
          .eq("id", studentId)
          .maybeSingle();

      if (profile != null) {
        final fName = profile['first_name']?.toString() ?? '';
        final lName = profile['last_name']?.toString() ?? '';
        final email = profile['email']?.toString() ?? '';
        studentName = "$fName $lName".trim();
        if (studentName.isEmpty) studentName = "Student";
        studentEmail = email;
      }

      // 2. Active Enrollments + Lessons
      final enrollments = await _supabase
          .from("enrollments")
          .select(
            "id, course_id, progress_percentage, enrolled_at, courses(id, title, description, category, instructor_name, price, language)",
          )
          .eq("student_id", studentId);

      for (var item in (enrollments as List)) {
        final cObj = item['courses'];
        if (cObj != null && cObj['title'] != null) {
          final courseId = (cObj['id'] ?? item['course_id'] ?? '').toString();
          final title = cObj['title'].toString();
          final category = (cObj['category'] ?? 'General').toString();
          final instructor = (cObj['instructor_name'] ?? 'Safi Academy Faculty')
              .toString();
          final description = (cObj['description'] ?? '').toString();
          final progress = (item['progress_percentage'] is num)
              ? (item['progress_percentage'] as num).toInt()
              : 0;
          final enrolledAt = item['enrolled_at']?.toString();

          List<String> lessons = [];
          if (courseId.isNotEmpty) {
            try {
              final lessonsRes = await _supabase
                  .from("lessons")
                  .select("title, lesson_order")
                  .eq("course_id", courseId)
                  .order("lesson_order", ascending: true)
                  .limit(10);
              for (var les in (lessonsRes as List)) {
                if (les['title'] != null) lessons.add(les['title'].toString());
              }
            } catch (_) {}
          }

          String? schedule;
          if (courseId.isNotEmpty) {
            try {
              final groupRes = await _supabase
                  .from("class_groups")
                  .select("class_name, class_time, class_days")
                  .eq("course_id", courseId)
                  .eq("is_active", true)
                  .limit(1);
              if ((groupRes as List).isNotEmpty) {
                final g = groupRes[0];
                schedule =
                    "${g['class_name'] ?? ''} (${g['class_days'] ?? ''} - ${g['class_time'] ?? ''})"
                        .trim();
              }
            } catch (_) {}
          }

          enrolledCourses.add(
            EnrolledCourseInfo(
              id: courseId,
              title: title,
              category: category,
              instructor: instructor,
              progressPercentage: progress,
              description: description,
              lessons: lessons,
              classSchedule: schedule,
              enrolledAt: enrolledAt,
            ),
          );
        }
      }

      // 3. Live Class Groups
      try {
        final classStudents = await _supabase
            .from("class_students")
            .select("class_groups(class_name, class_time, class_days)")
            .eq("student_id", studentId);
        for (var item in (classStudents as List)) {
          if (item['class_groups'] != null) {
            final cg = item['class_groups'];
            final cName = cg['class_name'] ?? '';
            final cTime = cg['class_time'] ?? '';
            final cDays = cg['class_days'] ?? '';
            enrolledClassGroups.add("$cName ($cDays - $cTime)".trim());
          }
        }
      } catch (_) {}

      // 4. Academy Catalog overview
      final allCourses = await _supabase
          .from("courses")
          .select("title, category, instructor_name, price")
          .limit(20);
      for (var c in (allCourses as List)) {
        final title = c['title'] ?? '';
        final cat = c['category'] ?? '';
        final ins = c['instructor_name'] ?? '';
        final price = c['price'] != null ? "\$${c['price']}" : "Included";
        if (title.isNotEmpty) {
          academyCatalog.add("$title ($cat - $ins: $price)");
        }
      }

      // 5. Teachers
      final teachersRes = await _supabase
          .from("teacher_info")
          .select("first_name, last_name, bio")
          .limit(10);
      for (var t in (teachersRes as List)) {
        final n = "${t['first_name'] ?? ''} ${t['last_name'] ?? ''}".trim();
        if (n.isNotEmpty) teachers.add(n);
      }
    } catch (e) {
      debugPrint("GeminiIntentResolver: Context fetch error: $e");
    }

    return StudentAcademicContext(
      studentName: studentName,
      studentEmail: studentEmail,
      enrolledCourses: enrolledCourses,
      enrolledClassGroups: enrolledClassGroups,
      academyCatalog: academyCatalog,
      teachers: teachers,
    );
  }

  /// Classifies user query to detect academic intent
  StudentQueryIntent detectIntent(String prompt) {
    final lower = prompt.toLowerCase();

    if (lower.contains("ثبت نام") ||
        lower.contains("کدام کورس") ||
        lower.contains("کدام دوره") ||
        lower.contains("دوره های من") ||
        lower.contains("انرول") ||
        lower.contains("enrolled") ||
        lower.contains("my course") ||
        lower.contains("my progress")) {
      return StudentQueryIntent.enrolledCourses;
    }

    if (lower.contains("درس بعدی") ||
        lower.contains("سرفصل") ||
        lower.contains("جلسه بعدی") ||
        lower.contains("syllabus") ||
        lower.contains("next lesson")) {
      return StudentQueryIntent.nextLessonOrSyllabus;
    }

    if (lower.contains("کلاس زنده") ||
        lower.contains("آنلاین") ||
        lower.contains("ساعت کلاس") ||
        lower.contains("برنامه کلاس") ||
        lower.contains("live class") ||
        lower.contains("schedule")) {
      return StudentQueryIntent.liveSchedule;
    }

    if (lower.contains("فارکس") ||
        lower.contains("ترید") ||
        lower.contains("معامله") ||
        lower.contains("کندل") ||
        lower.contains("ارز دیجیتال") ||
        lower.contains("forex") ||
        lower.contains("trading")) {
      return StudentQueryIntent.forexTrading;
    }

    if (lower.contains("شاپیفای") ||
        lower.contains("آمازون") ||
        lower.contains("فروشگاه") ||
        lower.contains("ecommerce") ||
        lower.contains("shopify") ||
        lower.contains("amazon")) {
      return StudentQueryIntent.ecommerceAmazonShopify;
    }

    if (lower.contains("کد") ||
        lower.contains("برنامه نویسی") ||
        lower.contains("پایتون") ||
        lower.contains("فلاتر") ||
        lower.contains("جاوا اسکریپت") ||
        lower.contains("code") ||
        lower.contains("programming") ||
        lower.contains("bug")) {
      return StudentQueryIntent.codingWebAi;
    }

    if (lower.contains("آیلتس") ||
        lower.contains("انگلیسی") ||
        lower.contains("گرامر") ||
        lower.contains("ielts") ||
        lower.contains("english")) {
      return StudentQueryIntent.ieltsLanguage;
    }

    if (lower.contains("ارور") ||
        lower.contains("مشکل") ||
        lower.contains("باز نمیشه") ||
        lower.contains("error") ||
        lower.contains("problem") ||
        lower.contains("help")) {
      return StudentQueryIntent.technicalIssue;
    }

    return StudentQueryIntent.generalAcademic;
  }

  /// Builds a customized System Instruction with Student Context and Character Persona
  String buildSystemInstruction(
    StudentAcademicContext ctx,
    GeminiCharacter character,
  ) {
    final buffer = StringBuffer();
    buffer.writeln("=== AI IDENTITY & CHARACTER PERSONA ===");
    buffer.writeln(
      "You are ${character.nameEn} (known as ${character.nameFa} in Persian/Dari).",
    );
    buffer.writeln(
      "You are an official Executive Mentor and Academic AI at Safi Academy (founded by Shaheen Safi).",
    );
    buffer.writeln("Character Directive: ${character.personaPrompt}");
    buffer.writeln();

    buffer.writeln("=== STUDENT STATUS ===");
    buffer.writeln("Name: ${ctx.studentName}");
    if (ctx.studentEmail.isNotEmpty) {
      buffer.writeln("Email: ${ctx.studentEmail}");
    }
    buffer.writeln();

    buffer.writeln("=== ENROLLED COURSES ===");
    if (ctx.enrolledCourses.isEmpty) {
      buffer.writeln("Student is not enrolled in any course yet.");
    } else {
      for (int i = 0; i < ctx.enrolledCourses.length; i++) {
        final c = ctx.enrolledCourses[i];
        buffer.writeln(
          "${i + 1}. ${c.title} | Category: ${c.category} | Instructor: ${c.instructor} | Progress: ${c.progressPercentage}%",
        );
        if (c.classSchedule != null) {
          buffer.writeln("   Schedule: ${c.classSchedule}");
        }
        if (c.lessons.isNotEmpty) {
          buffer.writeln("   Lessons: ${c.lessons.join(' -> ')}");
        }
      }
    }
    buffer.writeln();

    if (ctx.enrolledClassGroups.isNotEmpty) {
      buffer.writeln(
        "=== LIVE CLASSES: ${ctx.enrolledClassGroups.join(', ')} ===",
      );
      buffer.writeln();
    }

    buffer.writeln("=== OPERATIONAL DIRECTIVES ===");
    buffer.writeln(
      "1. DEEP GROUNDING: Always ground answers in the student's courses and syllabus.",
    );
    buffer.writeln(
      "2. MULTILINGUAL RESPONSES: Always respond in the EXACT language used by the user (Persian, Pashto, English, Arabic, German, Russian, etc.).",
    );
    buffer.writeln(
      "3. SPEED & CONCISENESS: In voice mode, keep explanations conversational, clear, and direct without unnecessary fluff.",
    );

    return buffer.toString();
  }

  /// High-reliability grounded fallback response generator
  String generateGroundedFallbackResponse({
    required String prompt,
    required StudentAcademicContext ctx,
    required GeminiCharacter character,
    required String langCode,
  }) {
    final intent = detectIntent(prompt);
    final isFa =
        langCode == 'fa' ||
        langCode == 'ps' ||
        prompt.contains(RegExp(r'[\u0600-\u06FF]'));

    switch (intent) {
      case StudentQueryIntent.enrolledCourses:
        if (ctx.enrolledCourses.isEmpty) {
          if (isFa) {
            return "سلام **${ctx.studentName}** گرامی!\n\n"
                "من **${character.nameFa}** هستم. در حال حاضر شما در هیچ دوره‌ای ثبت‌نام فعال ندارید.\n\n"
                "📚 **دوره‌های پیشنهادی برتر در سافی آکادمی:**\n"
                "• **فارکس و بازارهای مالی** (مدرس: مجتبی رحمانی)\n"
                "• **مسترکلاس شاپیفای و فروشگاه آنلاین** (مدرس: شاهین صافی)\n"
                "• **آمازون FBA و تجارت الکترونیک بین‌المللی**\n"
                "• **توسعه وب، موبایل و هوش مصنوعی**\n"
                "• **آمادگی آیلتس (IELTS)** (مدرس: شیرین گل احمدی)\n\n"
                "از بخش **دوره‌ها** در منوی اصلی می‌توانید در هر دوره ثبت‌نام کنید تا سرفصل‌ها برایتان باز شوند.";
          } else {
            return "Hello **${ctx.studentName}**!\n\n"
                "I am **${character.nameEn}**. You are not enrolled in any courses yet.\n\n"
                "📚 **Recommended Programs at Safi Academy:**\n"
                "• **Forex & Financial Markets** - Mujtaba Rahmani\n"
                "• **Shopify & E-Commerce** - Shaheen Safi\n"
                "• **Amazon FBA Complete Mastery**\n"
                "• **Web, Mobile & AI Engineering**\n"
                "• **IELTS & Academic English** - Shirin Gol Ahmadi\n\n"
                "Explore the **Courses** tab in the navigation bar to start learning!";
          }
        }

        final b = StringBuffer();
        if (isFa) {
          b.writeln(
            "سلام **${ctx.studentName}** عزیز! دوره‌های فعال شما در **سافی آکادمی**:\n",
          );
          for (int i = 0; i < ctx.enrolledCourses.length; i++) {
            final c = ctx.enrolledCourses[i];
            b.writeln("### ${i + 1}. 🎓 ${c.title}");
            b.writeln("• **مدرس:** ${c.instructor}");
            b.writeln("• **پیشرفت شما:** **${c.progressPercentage}%**");
            if (c.classSchedule != null) {
              b.writeln("• **کلاس زنده:** ${c.classSchedule}");
            }
            if (c.lessons.isNotEmpty) {
              b.writeln("• **سرفصل‌ها:** ${c.lessons.take(3).join(' ، ')} ...");
            }
            b.writeln();
          }
          b.writeln(
            "💡 هر سوال درسی یا تمرینی دارید، با من در میان بگذارید تا کمکتان کنم!",
          );
        } else {
          b.writeln(
            "Hello **${ctx.studentName}**! Here are your active enrollments at **Safi Academy**:\n",
          );
          for (int i = 0; i < ctx.enrolledCourses.length; i++) {
            final c = ctx.enrolledCourses[i];
            b.writeln("### ${i + 1}. 🎓 ${c.title}");
            b.writeln("• **Instructor:** ${c.instructor}");
            b.writeln("• **Your Progress:** **${c.progressPercentage}%**");
            if (c.classSchedule != null) {
              b.writeln("• **Schedule:** ${c.classSchedule}");
            }
            b.writeln();
          }
          b.writeln("How can I assist you in mastering these subjects today?");
        }
        return b.toString();

      case StudentQueryIntent.nextLessonOrSyllabus:
        if (ctx.enrolledCourses.isNotEmpty) {
          final first = ctx.enrolledCourses.first;
          final lesson = first.lessons.isNotEmpty
              ? first.lessons.first
              : "درس مقدماتی";
          if (isFa) {
            return "در دوره **${first.title}**، درس پیشنهادی بعدی شما: **«$lesson»** است.\n"
                "پیشرفت فعلی شما در این دوره **${first.progressPercentage}%** است. آماده‌اید تا مبحث را مرور کنیم؟";
          } else {
            return "In your course **${first.title}**, your next recommended module is: **'$lesson'**.\n"
                "Your current progress is **${first.progressPercentage}%**. Shall we dive into the concepts?";
          }
        }
        break;

      case StudentQueryIntent.liveSchedule:
        if (ctx.enrolledClassGroups.isNotEmpty) {
          if (isFa) {
            return "برنامه کلاس‌های زنده ثبت‌نام شده شما:\n"
                "${ctx.enrolledClassGroups.map((g) => '• $g').join('\n')}\n\n"
                "لطفاً ۱۰ دقیقه قبل از شروع کلاس آنلاین در بخش «کلاس‌های زنده» حضور داشته باشید.";
          } else {
            return "Your enrolled live classes:\n"
                "${ctx.enrolledClassGroups.map((g) => '• $g').join('\n')}\n\n"
                "Please join the live campus 10 minutes prior to session start.";
          }
        }
        break;

      default:
        break;
    }

    if (isFa) {
      return "من **${character.nameFa}**، دستیار هوشمند شما در سافی آکادمی هستم.\n\n"
          "پرسش شما را درباره «$prompt» ثبت کردم. من با دقت به تمام دروس، سرفصل‌ها و تمرین‌های شما متصلم.\n\n"
          "چطور می‌توانم در یادگیری و تسلط بیشتر به شما کمک کنم؟";
    } else {
      return "I am **${character.nameEn}**, your academic AI mentor at Safi Academy.\n\n"
          "I have noted your inquiry regarding: '$prompt'. I am directly synchronized with your course roadmap and syllabus.\n\n"
          "How can I help you master your goals today?";
    }
  }
}
