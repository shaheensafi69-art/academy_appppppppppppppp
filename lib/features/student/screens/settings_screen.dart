import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:local_auth/local_auth.dart';
import '../../../core/constants/academy_emails.dart';
import '../../../core/services/auth_helper.dart';
import '../../../core/services/language_service.dart';
import '../../../core/services/security_service.dart';
import '../../auth/screens/activity_log_screen.dart';
import '../../auth/screens/delete_account_screen.dart';
import '../../common/screens/app_update_screen.dart';

/// 19-Language Dictionary for Settings Screen Supplementary Strings
class _SettingsStrings {
  static String get(String key, String langCode) {
    final Map<String, Map<String, String>> dict = {
      'en': {
        'pageTitle': 'Account Settings',
        'subtitle': 'Manage your security, preferences & learning experience',
        'verifiedStudent': 'Verified Scholar',
        'pointsXP': '{points} XP',
        'securitySection': 'Security & Protection',
        'securitySubtitle': 'Multi-factor authentication & device access',
        'pinActive': 'Active & Encrypted',
        'pinDisabled': 'Not Configured',
        'changePin': 'Change PIN',
        'passwordManagement': 'Password & Credentials',
        'passwordSubtitle': 'Update your account login password',
        'showPassword': 'Show Password',
        'hidePassword': 'Hide Password',
        'appPreferences': 'App Preferences',
        'appPreferencesSubtitle': 'Language, alerts & media experience',
        'hapticFeedback': 'Haptic Feedback',
        'hapticDesc': 'Vibrations on taps & key interactions',
        'soundEffects': 'Learning Sounds',
        'soundDesc': 'Audio feedback on completed lessons & quizzes',
        'aboutSection': 'About Safi Academy',
        'aboutSubtitle': 'Mission, version & academic policies',
        'appVersion': 'Platform Version',
        'academicMission': 'Global Afghan Girls Education Initiative',
        'academicMissionDesc': 'Empowering students worldwide with accessible, high-tech education.',
        'helpCenter': 'Student Support & Help Center',
        'helpCenterDesc': '24/7 Academic assistance & ticketing',
        'termsAndPrivacy': 'Terms of Service & Privacy Policy',
        'dangerZone': 'Account Actions',
        'logoutConfirmTitle': 'Log Out of Safi Academy?',
        'logoutConfirmDesc': 'You will need to sign in again to access your enrolled courses, quizzes, and certificates.',
        'logoutButton': 'Confirm Log Out',
        'cancel': 'Cancel',
        'copyUid': 'User ID copied to clipboard',
      },
      'fa': {
        'pageTitle': 'تنظیمات حساب کاربری',
        'subtitle': 'مدیریت امنیت، ترجیحات و تجربه یادگیری',
        'verifiedStudent': 'شاگرد رسمی آکادمی',
        'pointsXP': '{points} امتیاز',
        'securitySection': 'امنیت و محافظت',
        'securitySubtitle': 'احراز هویت چندمرحله‌ای و مدیریت دسترسی‌ها',
        'pinActive': 'فعال و رمزنگاری‌شده',
        'pinDisabled': 'تنظیم‌نشده',
        'changePin': 'تغییر پین',
        'passwordManagement': 'رمز عبور و اعتبارنامه',
        'passwordSubtitle': 'به‌روزرسانی رمز ورود به حساب کاربری',
        'showPassword': 'نمایش رمز عبور',
        'hidePassword': 'مخفی‌سازی رمز عبور',
        'appPreferences': 'ترجیحات برنامه',
        'appPreferencesSubtitle': 'زبان، اعلانات و تجربه کاربری',
        'hapticFeedback': 'بازخورد لمسی (Haptic)',
        'hapticDesc': 'لرزش ملایم هنگام لمس دکمه‌ها و گزینه‌ها',
        'soundEffects': 'صداهای آموزشی',
        'soundDesc': 'پخش صدای تبریک پس از اتمام موفق درس‌ها و کوئیزها',
        'aboutSection': 'درباره سافی آکادمی',
        'aboutSubtitle': 'رسالت آموزشی، نسخه برنامه و قوانین',
        'appVersion': 'نسخه پلتفرم',
        'academicMission': 'طرح جهانی آموزش دختران افغانستان',
        'academicMissionDesc': 'توانمندسازی شاگردان در سراسر جهان با آموزش پیشرفته و بدون مرز.',
        'helpCenter': 'مرکز راهنمایی و پشتیبانی شاگردان',
        'helpCenterDesc': 'پاسخگویی ۲۴ ساعته به سوالات آموزشی و فنی',
        'termsAndPrivacy': 'شرایط استفاده و حریم خصوصی',
        'dangerZone': 'مدیریت و خروج از حساب',
        'logoutConfirmTitle': 'خروج از حساب کاربری؟',
        'logoutConfirmDesc': 'برای دسترسی مجدد به دوره‌ها، کوئیزها و سرتیفیکت‌ها باید دوباره وارد حساب خود شوید.',
        'logoutButton': 'خروج قطعی',
        'cancel': 'انصراف',
        'copyUid': 'شناسه کاربری در کلیپ‌بورد کپی شد',
      },
      'ps': {
        'pageTitle': 'د حساب تنظیمات',
        'subtitle': 'د امنیت، غوره توبونو او زده کړې تجربې اداره کول',
        'verifiedStudent': 'د اکاډمۍ رسمي زده کوونکی',
        'pointsXP': '{points} نومرې',
        'securitySection': 'امنیت او ساتنه',
        'securitySubtitle': 'څو پړاویز پیژندنه او د وسایلو لاسرسی',
        'pinActive': 'فعال او کوډ شوی',
        'pinDisabled': 'نه دی ټاکل شوی',
        'changePin': 'پین بدلول',
        'passwordManagement': 'پټنوم او اسناد',
        'passwordSubtitle': 'د حساب پټنوم تازه کول',
        'showPassword': 'پټنوم ښودل',
        'hidePassword': 'پټنوم پټول',
        'appPreferences': 'د اپلیکیشن غوراوي',
        'appPreferencesSubtitle': 'ژبه، خبرتیاوې او رسنیزې تجربې',
        'hapticFeedback': 'لمسي غبرګون (Haptic)',
        'hapticDesc': 'د بټنو په لمس کولو سره ملایم وایبریشن',
        'soundEffects': 'تعلیمي غږونه',
        'soundDesc': 'د درسونو په بشپړیدو سره ځانګړی غږ',
        'aboutSection': 'د سافي اکاډمۍ په اړه',
        'aboutSubtitle': 'تعلیمي موخه، نسخه او قوانین',
        'appVersion': 'د پلیټفارم نسخه',
        'academicMission': 'د افغان نجونو د نړیوالې زده کړې نوښت',
        'academicMissionDesc': 'په ټوله نړۍ کې د لوړې کچې زده کړې وړیا چمتو کول.',
        'helpCenter': 'د ملاتړ او لارښوونې مرکز',
        'helpCenterDesc': '۲۴ ساعته اکاډمیک ملاتړ',
        'termsAndPrivacy': 'د کارونې شرایط او محرمیت',
        'dangerZone': 'د حساب کړنې',
        'logoutConfirmTitle': 'له حساب څخه وتل غواړئ؟',
        'logoutConfirmDesc': 'خپلو کورسونو او ازموینو ته د لاسرسي لپاره به بیا ننوتلو ته اړتیا ولرئ.',
        'logoutButton': 'بشپړ وتل',
        'cancel': 'لغوه',
        'copyUid': 'کارن پیژند کاپي شو',
      },
      'ar': {
        'pageTitle': 'إعدادات الحساب',
        'subtitle': 'إدارة الأمان والتفضيلات وتجربة التعلم',
        'verifiedStudent': 'طالب معتمد',
        'pointsXP': '{points} نقطة',
        'securitySection': 'الأمان والحماية',
        'securitySubtitle': 'المصادقة المتعددة وإدارة الأجهزة',
        'pinActive': 'نشط ومشفر',
        'pinDisabled': 'غير معين',
        'changePin': 'تغيير رمز PIN',
        'passwordManagement': 'كلمة المرور والبيانات',
        'passwordSubtitle': 'تحديث كلمة مرور الدخول لحسابك',
        'showPassword': 'إظهار كلمة المرور',
        'hidePassword': 'إخفاء كلمة المرور',
        'appPreferences': 'تفضيلات التطبيق',
        'appPreferencesSubtitle': 'اللغة والإشعارات وتجربة الوسائط',
        'hapticFeedback': 'الاستجابة اللمسية',
        'hapticDesc': 'اهتزاز لطيف عند النقر على الأزرار',
        'soundEffects': 'أصوات التعلم',
        'soundDesc': 'تأثيرات صوتية عند إكمال الدروس والاختبارات',
        'aboutSection': 'حول أكاديمية صافي',
        'aboutSubtitle': 'الرسالة التعليمية والإصدار والسياسات',
        'appVersion': 'إصدار المنصة',
        'academicMission': 'مبادرة تعليم الفتيات الأفغانيات عالمياً',
        'academicMissionDesc': 'تمكين الطلاب حول العالم من خلال التعليم التقني المتقدم.',
        'helpCenter': 'مركز المساعدة والدعم الأكاديمي',
        'helpCenterDesc': 'دعم على مدار الساعة للطلاب',
        'termsAndPrivacy': 'شروط الخدمة وسياسة الخصوصية',
        'dangerZone': 'إجراءات الحساب',
        'logoutConfirmTitle': 'تسجيل الخروج من الحساب؟',
        'logoutConfirmDesc': 'ستحتاج لتسجيل الدخول مرة أخرى للوصول إلى دوراتك وشهاداتك.',
        'logoutButton': 'تسجيل الخروج',
        'cancel': 'إلغاء',
        'copyUid': 'تم نسخ معرف المستخدم',
      },
    };

    final lang = dict.containsKey(langCode) ? langCode : 'en';
    return dict[lang]?[key] ?? dict['en']?[key] ?? key;
  }
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final supabase = Supabase.instance.client;
  final LocalAuthentication auth = LocalAuthentication();

  bool isLoading = true;
  bool isSaving = false;

  // Profile data
  Map<String, dynamic>? _userProfile;

  // Controllers
  final TextEditingController _newPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isPasswordSectionExpanded = false;

  // Security and App settings
  bool _notificationsEnabled = true;
  bool _biometricEnabled = false;
  bool _pinLockEnabled = false;
  bool _hapticEnabled = true;
  bool _soundEnabled = true;
  String _userPin = "";

  // Design Tokens
  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color brandSecondary = Color(0xFF5A49E0);
  static const Color brandSoft = Color(0xFFF1F0FF);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color surfaceWhite = Color(0xFFF8FAFC);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color emeraldGreen = Color(0xFF10B981);
  static const Color amberWarning = Color(0xFFF59E0B);
  static const Color roseDanger = Color(0xFFEF4444);
  static const Color skyBlue = Color(0xFF0EA5E9);

  String _s(String key) {
    final langCode = LanguageService.instance.currentLanguage.code;
    return _SettingsStrings.get(key, langCode);
  }

  @override
  void initState() {
    super.initState();
    _loadAllSettings();
  }

  @override
  void dispose() {
    _newPasswordController.dispose();
    super.dispose();
  }

  Future<void> _loadAllSettings() async {
    setState(() => isLoading = true);
    await Future.wait([
      _fetchUserProfile(),
      _fetchSecuritySettings(),
    ]);
    if (mounted) setState(() => isLoading = false);
  }

  Future<void> _fetchUserProfile() async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) return;

      final res = await supabase
          .from('profiles')
          .select('first_name, last_name, avatar_url, total_score, role, email')
          .eq('id', user.id)
          .maybeSingle();

      if (mounted && res != null) {
        setState(() => _userProfile = res);
      }
    } catch (e) {
      debugPrint("Settings profile fetch warning: $e");
    }
  }

  Future<void> _fetchSecuritySettings() async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) return;

      final res = await supabase
          .from('student_security_settings')
          .select('pin_code, is_biometric_enabled')
          .eq('student_id', user.id)
          .maybeSingle();

      if (res != null) {
        setState(() {
          _userPin = res['pin_code']?.toString() ?? '';
          _pinLockEnabled = _userPin.isNotEmpty;
          _biometricEnabled = res['is_biometric_enabled'] ?? false;
        });
      }
    } catch (e) {
      debugPrint("Error fetching security settings: $e");
    }
  }

  Future<void> _saveSecuritySettingsToDb({String? pin, bool? biometric}) async {
    try {
      final user = supabase.auth.currentUser;
      if (user == null) return;

      final updateData = {
        'student_id': user.id,
        'pin_code': pin ?? _userPin,
        'is_biometric_enabled': biometric ?? _biometricEnabled,
        'updated_at': DateTime.now().toIso8601String(),
      };

      await supabase.from('student_security_settings').upsert(updateData);
    } catch (e) {
      debugPrint("Error saving security settings: $e");
    }
  }

  Future<void> _changePassword() async {
    if (_newPasswordController.text.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.passwordMinLength),
          backgroundColor: roseDanger,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    setState(() => isSaving = true);
    try {
      await supabase.auth.updateUser(
        UserAttributes(password: _newPasswordController.text.trim()),
      );
      _newPasswordController.clear();
      FocusScope.of(context).unfocus();

      if (mounted) {
        setState(() => _isPasswordSectionExpanded = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.passwordChangedSuccess),
            backgroundColor: emeraldGreen,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error changing password: $e"),
            backgroundColor: roseDanger,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => isSaving = false);
    }
  }

  Future<void> _toggleBiometric(bool value) async {
    if (_hapticEnabled) HapticFeedback.lightImpact();
    try {
      if (value) {
        final String? existingPin = await SecurityService.instance.getPinCode();
        if (existingPin == null || existingPin.length != 4) {
          if (!mounted) return;
          _showSetPinDialog(andEnableBiometric: true);
          return;
        }

        bool canAuthenticate = await SecurityService.instance.canCheckBiometrics();
        if (canAuthenticate) {
          bool authenticated = await SecurityService.instance.authenticateBiometric(
            reason: 'Authenticate to enable biometric security',
          );
          if (authenticated) {
            setState(() {
              _biometricEnabled = true;
              _pinLockEnabled = true;
            });
            await SecurityService.instance.saveSecuritySettings(
              enabled: true,
              pin: existingPin,
            );
            await _saveSecuritySettingsToDb(biometric: true);
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(context.l10n.biometricLoginEnabled),
                  backgroundColor: emeraldGreen,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            }
          }
        } else {
          if (!mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(context.l10n.biometricsNotSupported),
                backgroundColor: roseDanger,
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        }
      } else {
        setState(() => _biometricEnabled = false);
        await SecurityService.instance.disableSecurity();
        await _saveSecuritySettingsToDb(biometric: false);
      }
    } catch (e) {
      debugPrint("Biometric error: $e");
    }
  }

  void _showSetPinDialog({bool andEnableBiometric = false}) {
    final TextEditingController pinController = TextEditingController();
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: cardSurface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        contentPadding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
        title: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: brandPrimary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.dialpad_rounded, color: brandPrimary, size: 36),
            ),
            const SizedBox(height: 16),
            Text(
              context.l10n.pinLock,
              style: const TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 19,
                color: textDark,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              context.l10n.pinLockDesc,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                color: textGrey,
                height: 1.4,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            TextField(
              controller: pinController,
              keyboardType: TextInputType.number,
              maxLength: 4,
              obscureText: true,
              obscuringCharacter: '⬤',
              textAlign: TextAlign.center,
              autofocus: true,
              style: const TextStyle(
                fontSize: 26,
                letterSpacing: 20,
                fontWeight: FontWeight.bold,
                color: brandPrimary,
              ),
              decoration: InputDecoration(
                hintText: "••••",
                hintStyle: TextStyle(
                  color: textGrey.withValues(alpha: 0.4),
                  letterSpacing: 20,
                ),
                filled: true,
                fillColor: surfaceWhite,
                counterText: "",
                contentPadding: const EdgeInsets.symmetric(vertical: 18),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: const BorderSide(color: cardBorder, width: 1.5),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: const BorderSide(color: cardBorder, width: 1.5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: const BorderSide(color: brandPrimary, width: 2),
                ),
              ),
            ),
          ],
        ),
        actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        actions: [
          Row(
            children: [
              Expanded(
                child: TextButton(
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                    if (!andEnableBiometric) {
                      setState(() => _pinLockEnabled = false);
                    }
                  },
                  child: Text(
                    _s('cancel'),
                    style: const TextStyle(
                      color: textGrey,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: brandPrimary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () async {
                    if (pinController.text.length == 4) {
                      if (_hapticEnabled) HapticFeedback.mediumImpact();
                      setState(() {
                        _userPin = pinController.text;
                        _pinLockEnabled = true;
                        if (andEnableBiometric) _biometricEnabled = true;
                      });
                      await SecurityService.instance.saveSecuritySettings(
                        enabled: andEnableBiometric || _biometricEnabled,
                        pin: _userPin,
                      );
                      await _saveSecuritySettingsToDb(
                        pin: _userPin,
                        biometric: andEnableBiometric ? true : null,
                      );
                      if (mounted) {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(context.l10n.pinSavedSuccess),
                            backgroundColor: emeraldGreen,
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      }
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(context.l10n.pinMustBe4Digits),
                          backgroundColor: roseDanger,
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    }
                  },
                  child: Text(
                    context.l10n.savePin,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showLogoutConfirmationDialog() {
    if (_hapticEnabled) HapticFeedback.selectionClick();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: cardSurface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        contentPadding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
        title: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: roseDanger.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.logout_rounded, color: roseDanger, size: 36),
            ),
            const SizedBox(height: 16),
            Text(
              _s('logoutConfirmTitle'),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 18,
                color: textDark,
              ),
            ),
          ],
        ),
        content: Text(
          _s('logoutConfirmDesc'),
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: textGrey,
            fontSize: 12.5,
            height: 1.5,
          ),
        ),
        actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        actions: [
          Row(
            children: [
              Expanded(
                child: TextButton(
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    _s('cancel'),
                    style: const TextStyle(
                      color: textGrey,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: roseDanger,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () async {
                    Navigator.pop(context);
                    await AuthHelper.logout(context);
                  },
                  child: Text(
                    _s('logoutButton'),
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        backgroundColor: surfaceWhite,
        body: Center(
          child: CircularProgressIndicator(color: brandPrimary, strokeWidth: 2.5),
        ),
      );
    }

    return Scaffold(
      backgroundColor: surfaceWhite,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isTablet = constraints.maxWidth >= 760;
            final horizontalPadding = isTablet ? 32.0 : 16.0;

            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(horizontalPadding, 16, horizontalPadding, 100),
              physics: const BouncingScrollPhysics(),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: isTablet ? 1120 : 720),
                  child: isTablet
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Left Column: Identity & Danger Zone (360px)
                            SizedBox(
                              width: 360,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  _buildHeaderBanner(),
                                  const SizedBox(height: 18),
                                  _buildProfileIdentityCard(),
                                  const SizedBox(height: 24),
                                  _buildDangerZone(),
                                ],
                              ),
                            ),
                            const SizedBox(width: 24),

                            // Right Column: Security, Preferences, About
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  // SECTION 1: SECURITY
                                  _buildSectionHeader(
                                    title: _s('securitySection'),
                                    subtitle: _s('securitySubtitle'),
                                    icon: Icons.shield_rounded,
                                    color: brandPrimary,
                                  ),
                                  const SizedBox(height: 12),
                                  _buildSecurityCard(),
                                  const SizedBox(height: 24),

                                  // SECTION 2: PREFERENCES
                                  _buildSectionHeader(
                                    title: _s('appPreferences'),
                                    subtitle: _s('appPreferencesSubtitle'),
                                    icon: Icons.tune_rounded,
                                    color: skyBlue,
                                  ),
                                  const SizedBox(height: 12),
                                  _buildPreferencesCard(),
                                  const SizedBox(height: 24),

                                  // SECTION 3: ABOUT & SUPPORT
                                  _buildSectionHeader(
                                    title: _s('aboutSection'),
                                    subtitle: _s('aboutSubtitle'),
                                    icon: Icons.info_outline_rounded,
                                    color: emeraldGreen,
                                  ),
                                  const SizedBox(height: 12),
                                  _buildAboutCard(),
                                ],
                              ),
                            ),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // ================= TOP HEADER =================
                            _buildHeaderBanner(),
                            const SizedBox(height: 20),

                            // ================= USER PROFILE CARD =================
                            _buildProfileIdentityCard(),
                            const SizedBox(height: 24),

                            // ================= SECTION 1: SECURITY =================
                            _buildSectionHeader(
                              title: _s('securitySection'),
                              subtitle: _s('securitySubtitle'),
                              icon: Icons.shield_rounded,
                              color: brandPrimary,
                            ),
                            const SizedBox(height: 12),
                            _buildSecurityCard(),
                            const SizedBox(height: 24),

                            // ================= SECTION 2: PREFERENCES =================
                            _buildSectionHeader(
                              title: _s('appPreferences'),
                              subtitle: _s('appPreferencesSubtitle'),
                              icon: Icons.tune_rounded,
                              color: skyBlue,
                            ),
                            const SizedBox(height: 12),
                            _buildPreferencesCard(),
                            const SizedBox(height: 24),

                            // ================= SECTION 3: ABOUT & SUPPORT =================
                            _buildSectionHeader(
                              title: _s('aboutSection'),
                              subtitle: _s('aboutSubtitle'),
                              icon: Icons.info_outline_rounded,
                              color: emeraldGreen,
                            ),
                            const SizedBox(height: 12),
                            _buildAboutCard(),
                            const SizedBox(height: 28),

                            // ================= SECTION 4: DANGER ZONE =================
                            _buildDangerZone(),
                            const SizedBox(height: 40),
                          ],
                        ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // ===========================================================================
  // 1. TOP HEADER BANNER
  // ===========================================================================
  Widget _buildHeaderBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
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
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [brandPrimary, brandSecondary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: brandPrimary.withValues(alpha: 0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(Icons.settings_suggest_rounded, color: Colors.white, size: 26),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.appSettings,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                    color: textDark,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _s('subtitle'),
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: textGrey,
                    fontWeight: FontWeight.w500,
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
  // 2. USER PROFILE IDENTITY CARD
  // ===========================================================================
  Widget _buildProfileIdentityCard() {
    final user = supabase.auth.currentUser;
    final firstName = _userProfile?['first_name']?.toString() ?? '';
    final lastName = _userProfile?['last_name']?.toString() ?? '';
    final fullName = (firstName.isEmpty && lastName.isEmpty)
        ? (user?.email?.split('@').first ?? 'Safi Scholar')
        : '$firstName $lastName'.trim();
    final email = _userProfile?['email']?.toString() ?? user?.email ?? '';
    final avatarUrl = _userProfile?['avatar_url']?.toString();
    final totalScore = (_userProfile?['total_score'] ?? 0).toString();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            cardSurface,
            brandSoft.withValues(alpha: 0.4),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: brandPrimary.withValues(alpha: 0.2), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: brandPrimary.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          // Avatar with gradient border
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [brandPrimary, skyBlue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: brandPrimary.withValues(alpha: 0.25),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: CircleAvatar(
              radius: 30,
              backgroundColor: cardSurface,
              backgroundImage: (avatarUrl != null && avatarUrl.isNotEmpty)
                  ? NetworkImage(avatarUrl)
                  : null,
              child: (avatarUrl == null || avatarUrl.isEmpty)
                  ? Text(
                      fullName.isNotEmpty ? fullName[0].toUpperCase() : 'S',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: brandPrimary,
                      ),
                    )
                  : null,
            ),
          ),
          const SizedBox(width: 16),
          // Info Column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        fullName,
                        style: const TextStyle(
                          fontSize: 16.5,
                          fontWeight: FontWeight.w900,
                          color: textDark,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(Icons.verified_rounded, color: brandPrimary, size: 17),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  email,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: textGrey,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    // Verified Student Badge
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3.5),
                      decoration: BoxDecoration(
                        color: emeraldGreen.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.school_rounded, color: emeraldGreen, size: 12),
                          const SizedBox(width: 4),
                          Text(
                            _s('verifiedStudent'),
                            style: const TextStyle(
                              color: emeraldGreen,
                              fontSize: 10.5,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Points XP Badge
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3.5),
                      decoration: BoxDecoration(
                        color: amberWarning.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star_rounded, color: amberWarning, size: 13),
                          const SizedBox(width: 3),
                          Text(
                            _s('pointsXP').replaceAll('{points}', totalScore),
                            style: const TextStyle(
                              color: Color(0xFFB45309),
                              fontSize: 10.5,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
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

  // ===========================================================================
  // 3. SECTION HEADER HELPER
  // ===========================================================================
  Widget _buildSectionHeader({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w900,
                    color: textDark,
                    letterSpacing: -0.2,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 10.5,
                    color: textGrey,
                    fontWeight: FontWeight.w500,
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
  // 4. SECTION 1: SECURITY CARD
  // ===========================================================================
  Widget _buildSecurityCard() {
    return Container(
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
          // 1. Biometric Unlock
          _buildSettingsTile(
            icon: Icons.fingerprint_rounded,
            iconColor: brandPrimary,
            title: context.l10n.biometricAuth,
            subtitle: context.l10n.biometricAuthDesc,
            trailing: Switch.adaptive(
              value: _biometricEnabled,
              activeColor: brandPrimary,
              onChanged: _toggleBiometric,
            ),
          ),
          const Divider(color: cardBorder, height: 1, indent: 64, endIndent: 20),

          // 2. 4-Digit Security PIN
          _buildSettingsTile(
            icon: Icons.dialpad_rounded,
            iconColor: emeraldGreen,
            title: context.l10n.pinLock,
            subtitle: _pinLockEnabled ? _s('pinActive') : _s('pinDisabled'),
            statusBadge: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: (_pinLockEnabled ? emeraldGreen : textGrey).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                _pinLockEnabled ? context.l10n.active : context.l10n.pending,
                style: TextStyle(
                  color: _pinLockEnabled ? emeraldGreen : textGrey,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (_pinLockEnabled) ...[
                  TextButton(
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      visualDensity: VisualDensity.compact,
                    ),
                    onPressed: () => _showSetPinDialog(),
                    child: Text(
                      _s('changePin'),
                      style: const TextStyle(
                        fontSize: 11,
                        color: brandPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
                Switch.adaptive(
                  value: _pinLockEnabled,
                  activeColor: brandPrimary,
                  onChanged: (val) {
                    if (val) {
                      _showSetPinDialog();
                    } else {
                      if (_hapticEnabled) HapticFeedback.lightImpact();
                      setState(() {
                        _pinLockEnabled = false;
                        _userPin = "";
                      });
                      _saveSecuritySettingsToDb(pin: "");
                    }
                  },
                ),
              ],
            ),
          ),
          const Divider(color: cardBorder, height: 1, indent: 64, endIndent: 20),

          // 3. Active Sessions / Activity Log
          _buildSettingsTile(
            icon: Icons.devices_rounded,
            iconColor: skyBlue,
            title: context.l10n.activityLog,
            subtitle: context.l10n.activeSessions,
            onTap: () {
              if (_hapticEnabled) HapticFeedback.lightImpact();
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ActivityLogScreen()),
              );
            },
            trailing: const Icon(Icons.arrow_forward_ios_rounded, color: textGrey, size: 14),
          ),
          const Divider(color: cardBorder, height: 1, indent: 64, endIndent: 20),

          // 4. Expandable Password Management
          _buildPasswordAccordionTile(),
        ],
      ),
    );
  }

  Widget _buildPasswordAccordionTile() {
    return Column(
      children: [
        InkWell(
          onTap: () {
            if (_hapticEnabled) HapticFeedback.selectionClick();
            setState(() => _isPasswordSectionExpanded = !_isPasswordSectionExpanded);
          },
          borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: amberWarning.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(Icons.lock_reset_rounded, color: amberWarning, size: 20),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _s('passwordManagement'),
                        style: const TextStyle(
                          color: textDark,
                          fontWeight: FontWeight.bold,
                          fontSize: 13.5,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _s('passwordSubtitle'),
                        style: const TextStyle(color: textGrey, fontSize: 11),
                      ),
                    ],
                  ),
                ),
                AnimatedRotation(
                  turns: _isPasswordSectionExpanded ? 0.5 : 0.0,
                  duration: const Duration(milliseconds: 200),
                  child: const Icon(Icons.keyboard_arrow_down_rounded, color: textGrey, size: 22),
                ),
              ],
            ),
          ),
        ),
        if (_isPasswordSectionExpanded) ...[
          Container(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Divider(color: cardBorder, height: 1),
                const SizedBox(height: 16),
                Text(
                  context.l10n.newPassword,
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: _newPasswordController,
                  obscureText: _obscurePassword,
                  style: const TextStyle(color: textDark, fontSize: 13.5, fontWeight: FontWeight.w600),
                  decoration: InputDecoration(
                    hintText: context.l10n.enterStrongPassword,
                    hintStyle: const TextStyle(color: textGrey, fontSize: 12),
                    filled: true,
                    fillColor: surfaceWhite,
                    prefixIcon: const Icon(Icons.password_rounded, color: brandPrimary, size: 20),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword ? Icons.visibility_off_rounded : Icons.visibility_rounded,
                        color: textGrey,
                        size: 20,
                      ),
                      tooltip: _obscurePassword ? _s('showPassword') : _s('hidePassword'),
                      onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: brandPrimary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    onPressed: isSaving ? null : _changePassword,
                    child: isSaving
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                          )
                        : Text(
                            context.l10n.updatePassword,
                            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w900),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  // ===========================================================================
  // 5. SECTION 2: APP PREFERENCES CARD
  // ===========================================================================
  Widget _buildPreferencesCard() {
    return Container(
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
          // 1. Push Notifications
          _buildSettingsTile(
            icon: Icons.notifications_active_rounded,
            iconColor: amberWarning,
            title: context.l10n.pushNotifications,
            subtitle: "Exam reminders, live lectures & announcements",
            trailing: Switch.adaptive(
              value: _notificationsEnabled,
              activeColor: brandPrimary,
              onChanged: (val) {
                if (_hapticEnabled) HapticFeedback.lightImpact();
                setState(() => _notificationsEnabled = val);
              },
            ),
          ),
          const Divider(color: cardBorder, height: 1, indent: 64, endIndent: 20),

          // 3. Haptic Feedback
          _buildSettingsTile(
            icon: Icons.vibration_rounded,
            iconColor: emeraldGreen,
            title: _s('hapticFeedback'),
            subtitle: _s('hapticDesc'),
            trailing: Switch.adaptive(
              value: _hapticEnabled,
              activeColor: brandPrimary,
              onChanged: (val) {
                if (val) HapticFeedback.mediumImpact();
                setState(() => _hapticEnabled = val);
              },
            ),
          ),
          const Divider(color: cardBorder, height: 1, indent: 64, endIndent: 20),

          // 4. Learning Audio Sounds
          _buildSettingsTile(
            icon: Icons.volume_up_rounded,
            iconColor: skyBlue,
            title: _s('soundEffects'),
            subtitle: _s('soundDesc'),
            trailing: Switch.adaptive(
              value: _soundEnabled,
              activeColor: brandPrimary,
              onChanged: (val) {
                if (_hapticEnabled) HapticFeedback.lightImpact();
                setState(() => _soundEnabled = val);
              },
            ),
          ),
        ],
      ),
    );
  }

  // ===========================================================================
  // 6. SECTION 3: ABOUT & SUPPORT CARD
  // ===========================================================================
  Widget _buildAboutCard() {
    return Container(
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
          // 1. Academic Mission
          _buildSettingsTile(
            icon: Icons.school_rounded,
            iconColor: brandPrimary,
            title: _s('academicMission'),
            subtitle: _s('academicMissionDesc'),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: brandPrimary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                "Global Non-Profit",
                style: TextStyle(
                  color: brandPrimary,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const Divider(color: cardBorder, height: 1, indent: 64, endIndent: 20),

          // 2. App Version & Build
          _buildSettingsTile(
            icon: Icons.auto_awesome_rounded,
            iconColor: emeraldGreen,
            title: _s('appVersion'),
            subtitle: "Safi Academy Mobile Suite • OTA CodePush",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const AppUpdateScreen(isModal: true),
                ),
              );
            },
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: emeraldGreen.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "v2.5.0 • OTA",
                    style: TextStyle(
                      color: emeraldGreen,
                      fontSize: 10.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.arrow_forward_ios_rounded, color: emeraldGreen, size: 10),
                ],
              ),
            ),
          ),
          const Divider(color: cardBorder, height: 1, indent: 64, endIndent: 20),

          // 3. Student Support & Official Email Directory
          _buildSettingsTile(
            icon: Icons.headset_mic_rounded,
            iconColor: skyBlue,
            title: _s('helpCenter'),
            subtitle: 'support@safiacademy.org • Official Departments',
            onTap: _showOfficialEmailDirectory,
            trailing: const Icon(Icons.arrow_forward_ios_rounded, color: textGrey, size: 14),
          ),
        ],
      ),
    );
  }

  void _showOfficialEmailDirectory() {
    final departments = [
      (
        title: 'Technical & Student Support',
        email: AcademyEmails.support,
        icon: Icons.support_agent_rounded,
        color: skyBlue,
      ),
      (
        title: 'Admissions & Scholarships',
        email: AcademyEmails.admissions,
        icon: Icons.school_rounded,
        color: brandPrimary,
      ),
      (
        title: 'Billing, Wallet & Receipts',
        email: AcademyEmails.billing,
        icon: Icons.receipt_long_rounded,
        color: emeraldGreen,
      ),
      (
        title: 'General Inquiries',
        email: AcademyEmails.info,
        icon: Icons.info_outline_rounded,
        color: Colors.amber.shade700,
      ),
      (
        title: 'Legal & Partnerships',
        email: AcademyEmails.contact,
        icon: Icons.verified_user_outlined,
        color: Colors.indigo,
      ),
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: cardSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: cardBorder,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Official Contact Directory',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: textDark,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Tap any department to send an email directly.',
                style: TextStyle(fontSize: 12.5, color: textGrey),
              ),
              const SizedBox(height: 14),
              ...departments.map(
                (dept) => ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: dept.color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(dept.icon, color: dept.color, size: 20),
                  ),
                  title: Text(
                    dept.title,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: textDark,
                    ),
                  ),
                  subtitle: Text(
                    dept.email,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: brandPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  trailing: const Icon(Icons.open_in_new_rounded, size: 16, color: textGrey),
                  onTap: () {
                    Navigator.pop(ctx);
                    AcademyEmails.launchEmail(dept.email);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ===========================================================================
  // 7. SECTION 4: DANGER ZONE & ACCOUNT MANAGEMENT
  // ===========================================================================
  Widget _buildDangerZone() {
    return Column(
      children: [
        // Log Out Button
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: cardSurface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: roseDanger.withValues(alpha: 0.3), width: 1.2),
            boxShadow: [
              BoxShadow(
                color: roseDanger.withValues(alpha: 0.04),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: _showLogoutConfirmationDialog,
              borderRadius: BorderRadius.circular(20),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: roseDanger.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.logout_rounded, color: roseDanger, size: 18),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      context.l10n.logOut,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                        color: roseDanger,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Delete Account Link
        Center(
          child: TextButton.icon(
            style: TextButton.styleFrom(
              foregroundColor: textGrey,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            ),
            icon: const Icon(Icons.delete_outline_rounded, size: 16, color: textGrey),
            label: Text(
              context.l10n.deleteAccount,
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
                decorationColor: textGrey,
              ),
            ),
            onPressed: () {
              if (_hapticEnabled) HapticFeedback.selectionClick();
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DeleteAccountScreen()),
              );
            },
          ),
        ),
      ],
    );
  }

  // ===========================================================================
  // HELPER: GENERIC SETTINGS TILE
  // ===========================================================================
  Widget _buildSettingsTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    String? subtitle,
    Widget? statusBadge,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            title,
                            style: const TextStyle(
                              color: textDark,
                              fontWeight: FontWeight.bold,
                              fontSize: 13.5,
                            ),
                          ),
                        ),
                        if (statusBadge != null) ...[
                          const SizedBox(width: 8),
                          statusBadge,
                        ],
                      ],
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: textGrey,
                          fontSize: 11,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: 10),
                trailing,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
