import 'ai/gemini_characters_service.dart';
import 'ai/gemini_intent_resolver.dart';
import 'ai/gemini_live_chat_service.dart';
import 'ai/gemini_voice_service.dart';

/// Detailed information about an enrolled course for deep AI grounding
class EnrolledCourseDetail {
  final String id;
  final String title;
  final String category;
  final String instructor;
  final int progressPercentage;
  final String description;
  final List<String> lessons;
  final String? classSchedule;
  final String? enrolledAt;

  EnrolledCourseDetail({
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

/// Enriched student context containing student identity, enrolled courses,
/// live classes, available courses in Safi Academy, and instructor directory.
class StudentContext {
  final String studentName;
  final String studentEmail;
  final List<EnrolledCourseDetail> enrolledCourseDetails;
  final List<String> enrolledCourses;
  final List<String> enrolledClassGroups;
  final List<String> availableAcademyCourses;
  final List<String> availableTeachers;

  StudentContext({
    required this.studentName,
    required this.studentEmail,
    required this.enrolledCourseDetails,
    required this.enrolledCourses,
    required this.enrolledClassGroups,
    required this.availableAcademyCourses,
    required this.availableTeachers,
  });
}

/// Primary Unified Gemini AI Service bridging modular AI components
class GeminiAiService {
  final GeminiIntentResolver _intentResolver = GeminiIntentResolver.instance;
  final GeminiLiveChatService _liveChatService = GeminiLiveChatService.instance;
  final GeminiVoiceService _voiceService = GeminiVoiceService.instance;

  /// دریافت کامل اطلاعات دانش‌آموز، دوره‌های ثبت‌نام‌شده، سرفصل‌ها، کلاس‌های زنده و اساتید
  Future<StudentContext> fetchStudentContext(String studentId) async {
    final ctx = await _intentResolver.fetchContext(studentId);

    final details = ctx.enrolledCourses.map((c) {
      return EnrolledCourseDetail(
        id: c.id,
        title: c.title,
        category: c.category,
        instructor: c.instructor,
        progressPercentage: c.progressPercentage,
        description: c.description,
        lessons: c.lessons,
        classSchedule: c.classSchedule,
        enrolledAt: c.enrolledAt,
      );
    }).toList();

    return StudentContext(
      studentName: ctx.studentName,
      studentEmail: ctx.studentEmail,
      enrolledCourseDetails: details,
      enrolledCourses: ctx.courseTitles,
      enrolledClassGroups: ctx.enrolledClassGroups,
      availableAcademyCourses: ctx.academyCatalog,
      availableTeachers: ctx.teachers,
    );
  }

  /// ارسال درخواست به AI و دریافت پاسخ با مدیریت هوشمند خطا و فال‌بک
  Future<String> generateResponse({
    required String studentId,
    required String userPrompt,
    List<Map<String, String>> conversationHistory = const [],
    String langCode = 'en',
    GeminiCharacter? character,
  }) async {
    final char = character ?? GeminiCharactersService.instance.defaultCharacter;
    return await _liveChatService.sendPrompt(
      studentId: studentId,
      prompt: userPrompt,
      character: char,
      conversationHistory: conversationHistory,
      langCode: langCode,
      isVoiceMode: false,
    );
  }

  /// تولید صدا با استفاده از موتور صوتی پرسرعت چندزبانه
  Future<String?> generateSpeech(String text, {String voice = 'Kore'}) async {
    final character = GeminiCharactersService.instance.allCharacters.firstWhere(
      (c) => c.geminiVoice.toLowerCase() == voice.toLowerCase(),
      orElse: () => GeminiCharactersService.instance.defaultCharacter,
    );

    await _voiceService.speak(
      text: text,
      character: character,
    );
    return null;
  }
}
