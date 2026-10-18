import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';

class TelegramAcademyService {
  TelegramAcademyService._();
  static final TelegramAcademyService instance = TelegramAcademyService._();

  String get botToken =>
      dotenv.env['NEXT_PUBLIC_TELEGRAM_BOT_TOKEN2'] ??
      dotenv.env['NEXT_PUBLIC_TELEGRAM_BOT_TOKEN'] ??
      '8994358206:AAHUpoHpMpqdnTxA_J30-xMipDg4l0vhBV8';

  String get chatId =>
      dotenv.env['NEXT_PUBLIC_TELEGRAM_CHAT_ID2'] ??
      dotenv.env['NEXT_PUBLIC_TELEGRAM_CHAT_ID'] ??
      '5195615040';

  /// 🎓 ارسال پیام ثبت‌نام جدید دوره به ادمین در تلگرام (در انتظار تایید و تخصیص صنف)
  Future<bool> sendCourseRegistrationAlert({
    required String registrationId,
    required String courseTitle,
    required String studentName,
    required String fatherName,
    required String studentEmail,
    required String phoneNumber,
    required String selectedClassName,
    required String preferredInstructor,
    required String notes,
  }) async {
    try {
      final token = botToken;
      final targetChat = chatId;
      if (token.isEmpty || targetChat.isEmpty) return false;

      final message = '''
🎓 *درخواست ثبت‌نام جدید در دوره (آکادمی صافی)*
━━━━━━━━━━━━━━━━━━━━
🆔 *شناسه درخواست:* `$registrationId`
📚 *دوره آموزشی:* $courseTitle
🏫 *صنف درخواستی:* $selectedClassName
👨‍🏫 *استاد پیشنهادی:* $preferredInstructor

👤 *نام دانشجو:* $studentName
👨‍👦 *نام پدر:* ${fatherName.isNotEmpty ? fatherName : 'ثبت نشده'}
📱 *شماره تماس / واتساپ:* `$phoneNumber`
📧 *ایمیل:* $studentEmail
📝 *توضیحات و یادداشت:* ${notes.isNotEmpty ? notes : 'ندارد'}

⏳ *وضعیت:* در انتظار بررسی و اختصاص صنف توسط ادمین (Pending)
⏰ *زمان ثبت:* ${DateTime.now().toUtc().toString()}
━━━━━━━━━━━━━━━━━━━━
''';

      final url = Uri.parse('https://api.telegram.org/bot$token/sendMessage');
      final res = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'chat_id': targetChat,
          'text': message,
          'parse_mode': 'Markdown',
        }),
      );

      debugPrint('[TelegramAcademyService] Course Registration alert: ${res.statusCode}');
      return res.statusCode == 200;
    } catch (e) {
      debugPrint('[TelegramAcademyService] Failed to send registration alert: $e');
      return false;
    }
  }

  /// ⚠️ ارسال پیام پایان دوره آزمایشی ۷ روزه صنف به ادمین در تلگرام
  Future<bool> sendTrialExpiredAlert({
    required String studentName,
    required String studentPhone,
    required String studentEmail,
    required String className,
    required String courseTitle,
    required String teacherName,
    required String trialEndsAt,
  }) async {
    try {
      final token = botToken;
      final targetChat = chatId;
      if (token.isEmpty || targetChat.isEmpty) return false;

      final message = '''
⚠️ *انقضای دوره آزمایشی ۷ روزه صنف (قفل دسترسی)*
━━━━━━━━━━━━━━━━━━━━
🛑 *وضعیت:* دوره ۷ روزه آزمایشی دانشجو به پایان رسید و صنف مسدود شد.

👤 *نام دانشجو:* $studentName
📱 *شماره تماس / واتساپ:* `$studentPhone`
📧 *ایمیل:* $studentEmail

🏫 *صنف:* $className
📚 *دوره مربوطه:* $courseTitle
👨‍🏫 *مدرس دوره:* $teacherName
⏰ *تاریخ انقضای آزمایشی:* $trialEndsAt

💡 *اقدام لازم ادمین:*
جهت بازگشایی صنف، دانشجو موظف به پرداخت شهریه می‌باشد. پس از تایید فیش واریزی، وضعیت دانشجو را در پنل به Paid تغییر دهید.
━━━━━━━━━━━━━━━━━━━━
''';

      final url = Uri.parse('https://api.telegram.org/bot$token/sendMessage');
      final res = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'chat_id': targetChat,
          'text': message,
          'parse_mode': 'Markdown',
        }),
      );

      debugPrint('[TelegramAcademyService] Trial Expired alert: ${res.statusCode}');
      return res.statusCode == 200;
    } catch (e) {
      debugPrint('[TelegramAcademyService] Failed to send trial alert: $e');
      return false;
    }
  }

  /// 🔄 اجرای بررسی دوره‌ای انقضای آزمایشی‌ها و ارسال پیام خودکار تلگرام برای موارد منقضی‌شده
  Future<void> checkAndExpireTrialsAndNotify() async {
    try {
      final supabase = Supabase.instance.client;
      final res = await supabase.rpc('check_and_expire_trials');

      if (res is List && res.isNotEmpty) {
        for (var item in res) {
          final studentName = item['student_name']?.toString() ?? 'دانشجو';
          final studentPhone = item['student_phone']?.toString() ?? 'ندارد';
          final studentEmail = item['student_email']?.toString() ?? 'ندارد';
          final className = item['class_name']?.toString() ?? 'صنف';
          final courseTitle = item['course_title']?.toString() ?? 'دوره';
          final teacherName = item['teacher_name']?.toString() ?? 'استاد';
          final trialEnds = item['trial_ends_at']?.toString() ?? '';

          await sendTrialExpiredAlert(
            studentName: studentName,
            studentPhone: studentPhone,
            studentEmail: studentEmail,
            className: className,
            courseTitle: courseTitle,
            teacherName: teacherName,
            trialEndsAt: trialEnds,
          );
        }
      }
    } catch (e) {
      debugPrint('[TelegramAcademyService] checkAndExpireTrialsAndNotify error: $e');
    }
  }
}
