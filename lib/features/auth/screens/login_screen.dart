import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/services/activity_log_service.dart';
import '../../../core/services/auth_helper.dart';
import '../../../core/services/language_service.dart';
import '../../../core/services/notification_service.dart';
import '../../../core/widgets/language_selector_sheet.dart';
import '../../../core/widgets/circular_country_flag.dart';
import '../../student/screens/student_main_layout.dart';
import 'register_screen.dart';
import 'forgot_password_screen.dart';
import '../../../core/widgets/fast_cached_image.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final supabase = Supabase.instance.client;

  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  bool isLoading = false;
  bool isSearching = false;
  bool showPassword = false;
  bool rememberMe = false;
  String? errorMsg;

  Map<String, dynamic>? userData;
  Timer? _debounce;

  late AnimationController _floatController;
  late Animation<Offset> _floatAnimation;

  // Modern Coursee / Safi Academy Design System Palette
  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color brandAccent = Color(0xFF4F46E5);
  static const Color bgLight = Color(0xFFF8F9FE);
  static const Color surfaceWhite = Colors.white;
  static const Color textDark = Color(0xFF0F172A);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color inputBg = Color(0xFFF8FAFC);
  static const Color emeraldGreen = Color(0xFF10B981);
  static const Color dangerRed = Color(0xFFEF4444);

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _floatAnimation =
        Tween<Offset>(begin: Offset.zero, end: const Offset(0, -0.04)).animate(
          CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
        );
  }

  @override
  void dispose() {
    _floatController.dispose();
    emailCtrl.dispose();
    passwordCtrl.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  // جستجوی هوشمند پروفایل کاربر به محض وارد کردن ایمیل
  void _onEmailChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    if (!query.contains("@") || !query.contains(".")) {
      setState(() => userData = null);
      return;
    }

    _debounce = Timer(const Duration(milliseconds: 500), () async {
      setState(() => isSearching = true);
      try {
        final data = await supabase
            .from('profiles')
            .select('first_name, last_name, avatar_url, role')
            .eq('email', query.toLowerCase().trim())
            .maybeSingle();

        if (data != null && mounted) {
          setState(() {
            userData = data;
          });
        } else {
          setState(() => userData = null);
        }
      } catch (_) {
        setState(() => userData = null);
      } finally {
        if (mounted) setState(() => isSearching = false);
      }
    });
  }

  // ==========================================
  // 🔒 فرآیند ورود پایدار (مخصوص منحصربه‌فرد دانشجویان)
  // ==========================================
  Future<void> _handleLogin() async {
    final email = emailCtrl.text.trim();
    final password = passwordCtrl.text;

    if (email.isEmpty || password.isEmpty) {
      setState(() => errorMsg = "Please enter both email and password.");
      return;
    }

    setState(() {
      isLoading = true;
      errorMsg = null;
    });

    try {
      final authResponse = await supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      final user = authResponse.user;

      if (user != null) {
        // واکشی نقش کاربر از پروفایل برای اعتبارسنجی قطعی
        String userRole = '';
        try {
          final profileRes = await supabase
              .from('profiles')
              .select('role')
              .eq('id', user.id)
              .maybeSingle();

          if (profileRes != null && profileRes['role'] != null) {
            userRole = profileRes['role'].toString().toLowerCase().trim();
          }
        } catch (roleErr) {
          debugPrint("Could not fetch user role during login: $roleErr");
        }

        // 🚨 بررسی انحصاری رول دانشجو: فقط کاربران با رول student اجازه لاگین دارند
        if (userRole != 'student') {
          await supabase.auth.signOut();
          if (mounted) {
            setState(() {
              isLoading = false;
              errorMsg =
                  "دسترسی غیرمجاز: تنها حساب‌های دارای نقش «دانشجو» مجاز به ورود به این سامانه هستند.";
            });
          }
          return;
        }

        // فعال‌سازی ذخیره اطلاعات حساب در Google Autofill / Apple iCloud Keychain
        TextInput.finishAutofillContext(shouldSave: true);

        // ذخیره وضعیت ورود دائمی و کش معتبر در SharedPreferences
        await AuthHelper.markUserLoggedIn(userId: user.id, role: 'student');

        // عملیات پس‌زمینه (نوتیفیکیشن و لاگ ورود)
        try {
          NotificationService().saveFCMTokenToDatabase();
        } catch (_) {}
        try {
          ActivityLogService.instance.recordLogin(user.id);
        } catch (_) {}

        if (!mounted) return;

        // هدایت مستقیم به داشبورد دانشجو
        const destination = StudentMainLayout();

        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => destination),
          (route) => false,
        );
      } else {
        setState(() {
          errorMsg = "Login failed. Please check your credentials.";
          isLoading = false;
        });
      }
    } on AuthException catch (e) {
      setState(() {
        errorMsg = e.message;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMsg =
            "Network connection failed. Please check your internet connection.";
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgLight,
      resizeToAvoidBottomInset: true,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth > 880;

          return Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  surfaceWhite,
                  bgLight,
                  Color(0xFFEDE9FE),
                ],
              ),
            ),
            child: Row(
              children: [
                // Form Container
                Expanded(
                  flex: 1,
                  child: Center(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20.0,
                        vertical: 24.0,
                      ),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 420),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // دکمه انتخاب زبان با پرچم دایره‌ای زیبا
                            Align(
                              alignment: AlignmentDirectional.topEnd,
                              child: InkWell(
                                onTap: () =>
                                    LanguageSelectorSheet.show(context),
                                borderRadius: BorderRadius.circular(20),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: surfaceWhite,
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: brandPrimary.withValues(alpha: 0.25),
                                      width: 1.2,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: brandPrimary.withValues(alpha: 0.06),
                                        blurRadius: 8,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      CircularCountryFlag(
                                        countryCode: LanguageService
                                            .instance
                                            .currentLanguage
                                            .countryCode,
                                        size: 16,
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        LanguageService
                                            .instance
                                            .currentLanguage
                                            .code
                                            .toUpperCase(),
                                        style: const TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w900,
                                          color: textDark,
                                        ),
                                      ),
                                      const SizedBox(width: 2),
                                      const Icon(
                                        Icons.keyboard_arrow_down_rounded,
                                        color: textGrey,
                                        size: 16,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),

                            // لوگوی مدرن
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: surfaceWhite,
                                borderRadius: BorderRadius.circular(22),
                                border: Border.all(
                                  color: brandPrimary.withValues(alpha: 0.2),
                                  width: 1.5,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: brandPrimary.withValues(alpha: 0.12),
                                    blurRadius: 20,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: Image.asset(
                                'assets/logo-without-b.png',
                                height: 56,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Icon(
                                      Icons.school_rounded,
                                      size: 56,
                                      color: brandPrimary,
                                    ),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Welcome Title
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  context.l10n.welcomeBack,
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w900,
                                    color: textDark,
                                    letterSpacing: -0.5,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Icon(
                                  Icons.auto_awesome_rounded,
                                  color: brandPrimary,
                                  size: 18,
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              context.l10n.stepIntoDigitalCampus,
                              style: const TextStyle(
                                color: textGrey,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 22),

                            // Main Login Card
                            Container(
                              padding: const EdgeInsets.all(22),
                              decoration: BoxDecoration(
                                color: surfaceWhite,
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(
                                  color: cardBorder,
                                  width: 1.2,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: brandPrimary.withValues(alpha: 0.08),
                                    blurRadius: 24,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Error Message Banner
                                  if (errorMsg != null) ...[
                                    Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 14,
                                        vertical: 11,
                                      ),
                                      margin: const EdgeInsets.only(bottom: 16),
                                      decoration: BoxDecoration(
                                        color: dangerRed.withValues(alpha: 0.08),
                                        borderRadius: BorderRadius.circular(14),
                                        border: Border.all(
                                          color: dangerRed.withValues(alpha: 0.3),
                                          width: 1.2,
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          const Icon(
                                            Icons.error_outline_rounded,
                                            color: dangerRed,
                                            size: 18,
                                          ),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: Text(
                                              errorMsg!,
                                              style: const TextStyle(
                                                color: dangerRed,
                                                fontSize: 11,
                                                height: 1.4,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              textAlign: TextAlign.start,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],

                                  // User Avatar Preview & Detected Role Badge when Email Matched
                                  if (userData != null) ...[
                                    _buildDetectedUserCard(),
                                    const SizedBox(height: 16),
                                  ],

                                  // Autofill Group for Samsung Pass / Apple Keychain / Google Autofill
                                  AutofillGroup(
                                    child: Column(
                                      children: [
                                        // Email Field
                                        _buildTextField(
                                          controller: emailCtrl,
                                          label: context.l10n.emailAddress,
                                          hint: context.l10n.enterYourEmail,
                                          keyboardType:
                                              TextInputType.emailAddress,
                                          prefixIcon: const Icon(
                                            Icons.email_outlined,
                                            size: 18,
                                            color: brandPrimary,
                                          ),
                                          autofillHints: const [
                                            AutofillHints.email,
                                            AutofillHints.username,
                                          ],
                                          onChanged: _onEmailChanged,
                                          suffixIcon: isSearching
                                              ? const Padding(
                                                  padding: EdgeInsets.all(12),
                                                  child: SizedBox(
                                                    width: 16,
                                                    height: 16,
                                                    child: CircularProgressIndicator(
                                                      color: brandPrimary,
                                                      strokeWidth: 2,
                                                    ),
                                                  ),
                                                )
                                              : null,
                                        ),
                                        const SizedBox(height: 16),

                                        // Password Field
                                        _buildTextField(
                                          controller: passwordCtrl,
                                          label: context.l10n.password,
                                          hint: "••••••••",
                                          isPassword: true,
                                          prefixIcon: const Icon(
                                            Icons.lock_outline_rounded,
                                            size: 18,
                                            color: brandPrimary,
                                          ),
                                          keyboardType:
                                              TextInputType.visiblePassword,
                                          autofillHints: const [
                                            AutofillHints.password,
                                          ],
                                          showPassword: showPassword,
                                          onTogglePassword: () => setState(
                                            () => showPassword = !showPassword,
                                          ),
                                          extraLabel: GestureDetector(
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (_) =>
                                                      const ForgotPasswordScreen(),
                                                ),
                                              );
                                            },
                                            child: Text(
                                              context.l10n.forgot,
                                              style: const TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.bold,
                                                color: brandPrimary,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 14),

                                  // Remember Me Checkbox Row
                                  Row(
                                    children: [
                                      SizedBox(
                                        height: 20,
                                        width: 20,
                                        child: Checkbox(
                                          value: rememberMe,
                                          activeColor: brandPrimary,
                                          checkColor: Colors.white,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(5),
                                          ),
                                          side: const BorderSide(
                                            color: cardBorder,
                                            width: 1.5,
                                          ),
                                          materialTapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                          onChanged: (val) {
                                            setState(
                                              () => rememberMe = val ?? false,
                                            );
                                          },
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        context.l10n.rememberMe,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: textGrey,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 20),

                                  // Sign In Button with Modern Gradient
                                  Container(
                                    width: double.infinity,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [brandPrimary, brandAccent],
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                      ),
                                      borderRadius: BorderRadius.circular(16),
                                      boxShadow: [
                                        BoxShadow(
                                          color: brandPrimary.withValues(alpha: 0.35),
                                          blurRadius: 14,
                                          offset: const Offset(0, 6),
                                        ),
                                      ],
                                    ),
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.transparent,
                                        foregroundColor: Colors.white,
                                        shadowColor: Colors.transparent,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(16),
                                        ),
                                      ),
                                      onPressed: isLoading ? null : _handleLogin,
                                      child: isLoading
                                          ? const SizedBox(
                                              height: 20,
                                              width: 20,
                                              child: CircularProgressIndicator(
                                                color: Colors.white,
                                                strokeWidth: 2.5,
                                              ),
                                            )
                                          : Text(
                                              context.l10n.signIn,
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w900,
                                                fontSize: 13,
                                                letterSpacing: 0.5,
                                              ),
                                            ),
                                    ),
                                  ),

                                  // Register Link
                                  const SizedBox(height: 18),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "${context.l10n.newHere} ",
                                        style: const TextStyle(
                                          color: textGrey,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () => Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                const RegisterScreen(),
                                          ),
                                        ),
                                        child: Text(
                                          context.l10n.createAccount,
                                          style: const TextStyle(
                                            color: brandPrimary,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Right Column (Desktop Banner & Typewriter Text)
                if (isDesktop)
                  Expanded(
                    flex: 1,
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFFEDE9FE),
                            bgLight,
                            surfaceWhite,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Stack(
                        children: [
                          Center(
                            child: SlideTransition(
                              position: _floatAnimation,
                              child: FastCachedImage(
                                imageUrl:
                                    'https://i.ibb.co/HTZ6DPsS/original-33b8479c324a5448d6145b3cad7c51e7-removebg-preview.png',
                                width: 420,
                                fit: BoxFit.contain,
                                errorWidget: const Icon(
                                  Icons.school_outlined,
                                  size: 140,
                                  color: brandPrimary,
                                ),
                              ),
                            ),
                          ),
                          const Positioned(
                            bottom: 60,
                            left: 40,
                            right: 40,
                            child: TypewriterText(
                              text:
                                  "“Welcome back. Enter your credentials to access your global learning ecosystem.”",
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDetectedUserCard() {
    final role = (userData!['role'] ?? 'student').toString().toLowerCase();
    final isStudent = role == 'student';

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isStudent
            ? emeraldGreen.withValues(alpha: 0.06)
            : dangerRed.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isStudent
              ? emeraldGreen.withValues(alpha: 0.25)
              : dangerRed.withValues(alpha: 0.25),
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: brandPrimary.withValues(alpha: 0.1),
            backgroundImage: (userData!['avatar_url'] != null &&
                    userData!['avatar_url'].toString().isNotEmpty)
                ? NetworkImage(userData!['avatar_url'])
                : null,
            child: (userData!['avatar_url'] == null ||
                    userData!['avatar_url'].toString().isEmpty)
                ? Text(
                    userData!['first_name']?[0] ?? 'S',
                    style: const TextStyle(
                      color: brandPrimary,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  )
                : null,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${userData!['first_name'] ?? ''} ${userData!['last_name'] ?? ''}".trim(),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: textDark,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  isStudent
                      ? "حساب معتبر دانشجویی ✓"
                      : "نقش: $role (ورود غیرمجاز)",
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: isStudent ? emeraldGreen : dangerRed,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: isStudent
                  ? emeraldGreen.withValues(alpha: 0.12)
                  : dangerRed.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              role.toUpperCase(),
              style: TextStyle(
                color: isStudent ? emeraldGreen : dangerRed,
                fontSize: 9,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    Function(String)? onChanged,
    Widget? prefixIcon,
    Widget? suffixIcon,
    bool isPassword = false,
    bool showPassword = false,
    VoidCallback? onTogglePassword,
    Widget? extraLabel,
    TextInputType? keyboardType,
    Iterable<String>? autofillHints,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: textGrey,
                letterSpacing: 0.3,
              ),
            ),
            ?extraLabel,
          ],
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          onChanged: onChanged,
          keyboardType: keyboardType,
          autofillHints: autofillHints,
          obscureText: isPassword && !showPassword,
          cursorColor: brandPrimary,
          style: const TextStyle(
            color: textDark,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: inputBg,
            prefixIcon: prefixIcon,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
            suffixIcon: isPassword
                ? IconButton(
                    icon: Icon(
                      showPassword
                          ? Icons.visibility_off_rounded
                          : Icons.visibility_rounded,
                      color: textGrey,
                      size: 18,
                    ),
                    onPressed: onTogglePassword,
                  )
                : suffixIcon,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: cardBorder),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: cardBorder),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: brandPrimary, width: 1.5),
            ),
            hintText: hint,
            hintStyle: TextStyle(
              color: textGrey.withValues(alpha: 0.6),
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }
}

// ==========================================
// Typewriter Text Effect Widget
// ==========================================
class TypewriterText extends StatefulWidget {
  final String text;
  const TypewriterText({super.key, required this.text});

  @override
  State<TypewriterText> createState() => _TypewriterTextState();
}

class _TypewriterTextState extends State<TypewriterText> {
  String displayedText = "";
  int charIndex = 0;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _startTyping();
  }

  void _startTyping() {
    _timer = Timer.periodic(const Duration(milliseconds: 50), (timer) {
      if (charIndex < widget.text.length) {
        if (mounted) {
          setState(() {
            displayedText += widget.text[charIndex];
            charIndex++;
          });
        }
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          displayedText,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w900,
            color: Color(0xFF0F172A),
            fontStyle: FontStyle.italic,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          "— SAFI ECOSYSTEM CORE",
          style: TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.w900,
            color: Color(0xFF6C5CE7),
            letterSpacing: 2,
          ),
        ),
      ],
    );
  }
}
