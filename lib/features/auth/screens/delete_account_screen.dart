import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/localization/l10n_extensions.dart';
import '../../../core/services/activity_log_service.dart';
import '../../../core/services/auth_helper.dart';

class DeleteAccountScreen extends StatefulWidget {
  const DeleteAccountScreen({super.key});

  @override
  State<DeleteAccountScreen> createState() => _DeleteAccountScreenState();
}

class _DeleteAccountScreenState extends State<DeleteAccountScreen> {
  final supabase = Supabase.instance.client;
  final TextEditingController _reasonController = TextEditingController();

  bool _isConfirmed = false;
  bool _isLoading = false;
  bool _isFetchingUser = true;
  Map<String, dynamic>? _userProfile;

  // Modern Coursee / Safi Academy Design System Palette
  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color bgLight = Color(0xFFF8F9FE);
  static const Color surfaceWhite = Colors.white;
  static const Color textDark = Color(0xFF0F172A);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color inputBg = Color(0xFFF8FAFC);
  static const Color dangerRed = Color(0xFFEF4444);

  final String telegramBotToken =
      dotenv.env['NEXT_PUBLIC_TELEGRAM_BOT_TOKEN2'] ??
      "8994358206:AAHUpoHpMpqdnTxA_J30-xMipDg4l0vhBV8";
  final String telegramChatId =
      dotenv.env['NEXT_PUBLIC_TELEGRAM_CHAT_ID2'] ?? "5195615040";

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  Future<void> _loadUserProfile() async {
    final user = supabase.auth.currentUser;
    if (user == null) {
      if (mounted) Navigator.pop(context);
      return;
    }

    try {
      final profile = await supabase
          .from('profiles')
          .select('*')
          .eq('id', user.id)
          .maybeSingle();

      if (mounted) {
        setState(() {
          _userProfile = profile ?? {};
          _isFetchingUser = false;
        });
      }
    } catch (e) {
      debugPrint("Error fetching profile: $e");
      if (mounted) {
        setState(() => _isFetchingUser = false);
      }
    }
  }

  Future<void> _openWebPolicy() async {
    final Uri url = Uri.parse('https://www.safiacademy.org/en/delete-account');
    try {
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
        debugPrint("Could not launch web policy url");
      }
    } catch (e) {
      debugPrint("Error opening web policy url: $e");
    }
  }

  Future<void> _sendTelegramAlert(Map<String, dynamic> profile, String reason) async {
    try {
      final user = supabase.auth.currentUser;
      final device = await ActivityLogService.instance.getDeviceDetails();
      final loc = await ActivityLogService.instance.getApproximateLocation();

      final String userId = user?.id ?? "—";
      final String email = user?.email ?? profile['email'] ?? "—";
      final String firstName = profile['first_name'] ?? "";
      final String lastName = profile['last_name'] ?? "";
      final String fatherName = profile['father_name'] ?? "—";
      final String phone = profile['phone_number'] ?? "—";
      final String role = profile['role'] ?? "student";
      final String country = profile['country'] ?? loc['country'] ?? "—";
      final String wallet = "${profile['wallet_balance'] ?? 0} USD";
      final String score = "${profile['total_score'] ?? 0}";
      final String refCode = profile['referral_code'] ?? "—";
      final String devName = "${device['model']} (${device['os']})";
      final String userIp = loc['ip'] ?? "—";
      final String userLoc = loc['location'] ?? "—";
      final String timeStr = DateTime.now().toUtc().toString();

      final String messageText = """
🚨 <b>درخواست حذف حساب کاربری / ACCOUNT DELETION REQUEST</b> 🚨
━━━━━━━━━━━━━━━━━━━━━━━━━━━━
👤 <b>نام و تخلص:</b> $firstName $lastName
👨‍👦 <b>نام پدر:</b> $fatherName
📧 <b>ایمیل:</b> $email
📱 <b>شماره تماس:</b> $phone
🆔 <b>شناسه کاربر (User ID):</b> <code>$userId</code>
🎭 <b>نقش در سامانه:</b> $role
🌍 <b>کشور / موقعیت:</b> $country ($userLoc)
🌐 <b>آی‌پی:</b> $userIp
💰 <b>موجودی کیف پول:</b> $wallet
🏆 <b>امتیاز کل:</b> $score
🔗 <b>کد معرف:</b> $refCode
📱 <b>دستگاه و سیستم‌عامل:</b> $devName
📝 <b>علت درخواست:</b> ${reason.trim().isEmpty ? "ثبت نشده" : reason.trim()}
⏰ <b>تاریخ و ساعت (UTC):</b> $timeStr
━━━━━━━━━━━━━━━━━━━━━━━━━━━━
⚠️ <b>اقدام مورد نیاز:</b> لطفاً پس از اعتبارسنجی، حساب این کاربر را در کنسول Supabase حذف فرمایید.
""";

      final url = Uri.parse("https://api.telegram.org/bot$telegramBotToken/sendMessage");
      await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "chat_id": telegramChatId,
          "text": messageText,
          "parse_mode": "HTML",
        }),
      );
      debugPrint("Telegram deletion alert sent successfully");
    } catch (e) {
      debugPrint("Error sending Telegram deletion alert: $e");
    }
  }

  Future<void> _submitDeletionRequest() async {
    if (!_isConfirmed) return;

    setState(() => _isLoading = true);

    try {
      final user = supabase.auth.currentUser;
      if (user != null) {
        final reason = _reasonController.text.trim();

        // ۱. ارسال پیام مشروح به تلگرام ادمین با مشخصات کامل
        await _sendTelegramAlert(_userProfile ?? {}, reason);

        // ۲. ثبت تیکت رسمی در دیتابیس برای ردگیری
        try {
          await supabase.from('tickets').insert({
            'student_id': user.id,
            'subject': 'ACCOUNT_DELETION_REQUEST',
            'department': 'Account Security',
            'status': 'pending',
            'created_at': DateTime.now().toIso8601String(),
          });
        } catch (ticketErr) {
          debugPrint("Notice: Ticket insertion for deletion: $ticketErr");
        }
      }

      if (!mounted) return;

      // نمایش مودال موفقیت مدرن
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => AlertDialog(
          backgroundColor: surfaceWhite,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.green.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_circle_rounded, color: Colors.green, size: 28),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  context.l10n.deleteAccount,
                  style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: textDark),
                ),
              ),
            ],
          ),
          content: Text(
            context.l10n.accountDeletionSubmitted,
            style: const TextStyle(color: textGrey, fontSize: 13, height: 1.5),
          ),
          actions: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: brandPrimary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
              onPressed: () async {
                Navigator.pop(ctx);
                if (mounted) {
                  await AuthHelper.logout(context);
                }
              },
              child: Text(context.l10n.logout, style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e"), backgroundColor: dangerRed),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = supabase.auth.currentUser;
    final email = user?.email ?? _userProfile?['email'] ?? "—";
    final fullName = "${_userProfile?['first_name'] ?? ''} ${_userProfile?['last_name'] ?? ''}".trim();
    final role = (_userProfile?['role'] ?? 'student').toString().toUpperCase();

    return Scaffold(
      backgroundColor: bgLight,
      appBar: AppBar(
        backgroundColor: surfaceWhite,
        elevation: 0,
        centerTitle: true,
        title: Text(
          context.l10n.deleteAccount,
          style: const TextStyle(color: textDark, fontWeight: FontWeight.w900, fontSize: 16),
        ),
        iconTheme: const IconThemeData(color: textDark),
      ),
      body: _isFetchingUser
          ? const Center(child: CircularProgressIndicator(color: brandPrimary))
          : SafeArea(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 580),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // هدر هشدار قرمز
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                dangerRed.withValues(alpha: 0.08),
                                surfaceWhite,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: dangerRed.withValues(alpha: 0.25), width: 1.2),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: dangerRed.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Icon(Icons.warning_amber_rounded, color: dangerRed, size: 28),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      context.l10n.deleteAccountSubtitle,
                                      style: const TextStyle(
                                        color: dangerRed,
                                        fontWeight: FontWeight.w900,
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      context.l10n.deleteAccountWarning,
                                      style: TextStyle(
                                        color: textDark.withValues(alpha: 0.8),
                                        fontSize: 11,
                                        height: 1.4,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),

                        // کارت مشخصات کاربر
                        Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: surfaceWhite,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: cardBorder, width: 1.2),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.02),
                                blurRadius: 10,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 24,
                                backgroundColor: brandPrimary.withValues(alpha: 0.08),
                                backgroundImage: (_userProfile?['avatar_url'] != null &&
                                        _userProfile!['avatar_url'].toString().isNotEmpty)
                                    ? NetworkImage(_userProfile!['avatar_url'])
                                    : null,
                                child: (_userProfile?['avatar_url'] == null ||
                                        _userProfile!['avatar_url'].toString().isEmpty)
                                    ? const Icon(Icons.person_outline_rounded, color: brandPrimary)
                                    : null,
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      fullName.isEmpty ? "Academy Member" : fullName,
                                      style: const TextStyle(
                                        color: textDark,
                                        fontWeight: FontWeight.w900,
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      email,
                                      style: const TextStyle(color: textGrey, fontSize: 11),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: brandPrimary.withValues(alpha: 0.08),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: brandPrimary.withValues(alpha: 0.2)),
                                ),
                                child: Text(
                                  role,
                                  style: const TextStyle(
                                    color: brandPrimary,
                                    fontSize: 9,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        // فیلد دلیل حذف
                        Text(
                          context.l10n.deleteAccountReasonHint,
                          style: const TextStyle(
                            color: textDark,
                            fontWeight: FontWeight.w900,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _reasonController,
                          maxLines: 4,
                          cursorColor: brandPrimary,
                          style: const TextStyle(fontSize: 13, color: textDark),
                          decoration: InputDecoration(
                            hintText: context.l10n.deleteAccountReasonHint,
                            hintStyle: TextStyle(color: textGrey.withValues(alpha: 0.6), fontSize: 12),
                            filled: true,
                            fillColor: inputBg,
                            contentPadding: const EdgeInsets.all(16),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: const BorderSide(color: cardBorder),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: const BorderSide(color: cardBorder),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: const BorderSide(color: brandPrimary, width: 1.5),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),

                        // چک‌باکس تایید
                        InkWell(
                          onTap: () => setState(() => _isConfirmed = !_isConfirmed),
                          borderRadius: BorderRadius.circular(12),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Checkbox(
                                  value: _isConfirmed,
                                  activeColor: dangerRed,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                                  onChanged: (val) => setState(() => _isConfirmed = val ?? false),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 10),
                                    child: Text(
                                      context.l10n.deleteAccountConfirmCheck,
                                      style: TextStyle(
                                        color: _isConfirmed ? dangerRed : textDark,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 12,
                                        height: 1.4,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 22),

                        // دکمه ارسال درخواست حذف
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: dangerRed,
                              foregroundColor: Colors.white,
                              disabledBackgroundColor: dangerRed.withValues(alpha: 0.3),
                              elevation: 0,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            ),
                            icon: _isLoading
                                ? const SizedBox.shrink()
                                : const Icon(Icons.delete_forever_rounded, size: 20),
                            label: _isLoading
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                                  )
                                : Text(
                                    context.l10n.requestAccountDeletion,
                                    style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13),
                                  ),
                            onPressed: (_isConfirmed && !_isLoading) ? _submitDeletionRequest : null,
                          ),
                        ),
                        const SizedBox(height: 14),

                        // دکمه مشاهده صفحه رسمی در وب‌سایت
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: textGrey,
                              side: const BorderSide(color: cardBorder, width: 1.5),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            ),
                            icon: const Icon(Icons.open_in_browser_rounded, size: 18),
                            label: Text(
                              context.l10n.deleteAccountWebPolicy,
                              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                            ),
                            onPressed: _openWebPolicy,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Data Protection & Legal: contact@safiacademy.org • Support: support@safiacademy.org',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 11, color: Colors.black54, fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}
