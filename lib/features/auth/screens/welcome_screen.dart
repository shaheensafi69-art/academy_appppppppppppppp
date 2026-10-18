import 'package:flutter/material.dart';
import '../../../core/services/language_service.dart';
import '../../../core/widgets/language_selector_sheet.dart';
import '../../../core/widgets/circular_country_flag.dart';
import 'login_screen.dart';
import 'register_screen.dart';
import '../../feed/screens/guest_feed_layout.dart';

class OnboardingItem {
  final String title;
  final String subtitle;
  final IconData iconData;

  OnboardingItem({
    required this.title,
    required this.subtitle,
    required this.iconData,
  });
}

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  // Modern Coursee / Safi Academy Design System Palette
  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color brandAccent = Color(0xFF4F46E5);
  static const Color bgLight = Color(0xFFF8F9FE);
  static const Color surfaceWhite = Colors.white;
  static const Color textDark = Color(0xFF0F172A);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);

  List<OnboardingItem> _getPages(BuildContext context) => [
    OnboardingItem(
      title: context.l10n.welcomeOnboarding1Title,
      subtitle: context.l10n.welcomeOnboarding1Desc,
      iconData: Icons.school_rounded,
    ),
    OnboardingItem(
      title: context.l10n.welcomeOnboarding2Title,
      subtitle: context.l10n.welcomeOnboarding2Desc,
      iconData: Icons.dynamic_feed_rounded,
    ),
    OnboardingItem(
      title: context.l10n.welcomeOnboarding3Title,
      subtitle: context.l10n.welcomeOnboarding3Desc,
      iconData: Icons.play_circle_fill_rounded,
    ),
    OnboardingItem(
      title: context.l10n.welcomeOnboarding4Title,
      subtitle: context.l10n.welcomeOnboarding4Desc,
      iconData: Icons.forum_rounded,
    ),
    OnboardingItem(
      title: context.l10n.welcomeOnboarding5Title,
      subtitle: context.l10n.welcomeOnboarding5Desc,
      iconData: Icons.live_tv_rounded,
    ),
    OnboardingItem(
      title: context.l10n.welcomeOnboarding6Title,
      subtitle: context.l10n.welcomeOnboarding6Desc,
      iconData: Icons.trending_up_rounded,
    ),
    OnboardingItem(
      title: context.l10n.welcomeOnboarding7Title,
      subtitle: context.l10n.welcomeOnboarding7Desc,
      iconData: Icons.assignment_turned_in_rounded,
    ),
    OnboardingItem(
      title: context.l10n.welcomeOnboarding8Title,
      subtitle: context.l10n.welcomeOnboarding8Desc,
      iconData: Icons.verified_rounded,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNext(int totalPages) {
    if (_currentIndex < totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void _navigateToLogin() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  void _navigateToRegister() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const RegisterScreen()),
    );
  }

  void _navigateToGuestFeed() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const GuestFeedLayout()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = _getPages(context);
    final int totalPages = pages.length + 1;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFEDE9FE),
              surfaceWhite,
              bgLight,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 540),
              child: Column(
                children: [
                  // هدر بالای صفحه (برند، انتخاب زبان و دکمه Skip)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: surfaceWhite,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: brandPrimary.withValues(alpha: 0.15),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: brandPrimary.withValues(alpha: 0.1),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.school_rounded,
                                color: brandPrimary,
                                size: 18,
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              "SAFI ACADEMY",
                              style: TextStyle(
                                color: textDark,
                                fontWeight: FontWeight.w900,
                                fontSize: 13,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            // دکمه انتخاب زبان با پرچم دایره‌ای
                            InkWell(
                              onTap: () => LanguageSelectorSheet.show(context),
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
                                          .instance.currentLanguage.countryCode,
                                      size: 16,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      LanguageService
                                          .instance.currentLanguage.code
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
                            if (_currentIndex < totalPages - 1) ...[
                              const SizedBox(width: 6),
                              TextButton(
                                onPressed: _navigateToGuestFeed,
                                style: TextButton.styleFrom(foregroundColor: textGrey),
                                child: Text(
                                  context.l10n.skipToFeed,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),

                  // بدنه اصلی (PageView)
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: totalPages,
                      onPageChanged: (index) {
                        setState(() => _currentIndex = index);
                      },
                      itemBuilder: (context, index) {
                        if (index == pages.length) {
                          // صفحه نهایی (Welcome / Login / Register)
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 28.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 120,
                                  height: 120,
                                  decoration: BoxDecoration(
                                    color: surfaceWhite,
                                    borderRadius: BorderRadius.circular(32),
                                    border: Border.all(
                                      color: brandPrimary.withValues(alpha: 0.2),
                                      width: 1.5,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: brandPrimary.withValues(alpha: 0.15),
                                        blurRadius: 30,
                                        offset: const Offset(0, 12),
                                      ),
                                    ],
                                  ),
                                  alignment: Alignment.center,
                                  child: const Icon(
                                    Icons.school_rounded,
                                    size: 58,
                                    color: brandPrimary,
                                  ),
                                ),
                                const SizedBox(height: 32),
                                Text(
                                  context.l10n.readyToBegin,
                                  style: const TextStyle(
                                    color: textDark,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: -0.5,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  context.l10n.readyToBeginDesc,
                                  style: const TextStyle(
                                    color: textGrey,
                                    fontSize: 13,
                                    height: 1.6,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          );
                        }

                        // صفحات اسلایدر میانی
                        final item = pages[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 28.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Stack(
                                alignment: Alignment.center,
                                children: [
                                  Container(
                                    width: 200,
                                    height: 200,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: brandPrimary.withValues(alpha: 0.12),
                                        width: 1.5,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: 160,
                                    height: 160,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: brandPrimary.withValues(alpha: 0.06),
                                    ),
                                  ),
                                  Container(
                                    width: 120,
                                    height: 120,
                                    decoration: BoxDecoration(
                                      color: surfaceWhite,
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: brandPrimary.withValues(alpha: 0.18),
                                          blurRadius: 28,
                                          offset: const Offset(0, 8),
                                        ),
                                      ],
                                    ),
                                    alignment: Alignment.center,
                                    child: Icon(
                                      item.iconData,
                                      size: 52,
                                      color: brandPrimary,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 36),
                              Text(
                                item.title,
                                style: const TextStyle(
                                  color: textDark,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: -0.5,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                item.subtitle,
                                style: const TextStyle(
                                  color: textGrey,
                                  fontSize: 13,
                                  height: 1.6,
                                  fontWeight: FontWeight.w500,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  // فوتر پایین صفحه (نشانگرها و دکمه‌ها)
                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        // نشانگرهای صفحات (Dots Indicator)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            totalPages,
                            (index) => AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: _currentIndex == index ? 28 : 8,
                              height: 6,
                              decoration: BoxDecoration(
                                color: _currentIndex == index
                                    ? brandPrimary
                                    : cardBorder,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),

                        // دکمه‌های صفحه آخر یا دکمه Continue مراحل
                        if (_currentIndex == totalPages - 1) ...[
                          Container(
                            width: double.infinity,
                            height: 50,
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
                              onPressed: _navigateToLogin,
                              child: Text(
                                context.l10n.loginToAccount,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                foregroundColor: brandPrimary,
                                side: const BorderSide(
                                  color: brandPrimary,
                                  width: 1.5,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              onPressed: _navigateToRegister,
                              child: Text(
                                context.l10n.createNewAccount,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                foregroundColor: textDark,
                                side: const BorderSide(
                                  color: cardBorder,
                                  width: 1.2,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              onPressed: _navigateToGuestFeed,
                              icon: const Icon(
                                Icons.explore_rounded,
                                color: brandPrimary,
                                size: 18,
                              ),
                              label: Text(
                                context.l10n.exploreFeedAsGuest,
                                style: const TextStyle(
                                  color: textDark,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
                        ] else ...[
                          Container(
                            width: double.infinity,
                            height: 50,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [brandPrimary, brandAccent],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: brandPrimary.withValues(alpha: 0.3),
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
                              onPressed: () => _onNext(totalPages),
                              child: Text(
                                context.l10n.continueText,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.5,
                                ),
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
      ),
    );
  }
}
