import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../widgets/student_ui_components.dart';
import 'student_overview_screen.dart';
import 'student_announcements_screen.dart';
import 'student_courses_screen.dart';
import 'student_live_classes_screen.dart';
import 'student_assignments_screen.dart';
import 'student_quizzes_screen.dart';
import 'student_trading_journal_screen.dart';
import 'student_wallet_screen.dart';
import 'student_achievements_screen.dart';
import 'student_support_screen.dart';
import 'student_ai_assistant_screen.dart';
import 'student_services_hub_screen.dart';
import 'certificates_screen.dart';
import 'scholarships_screen.dart';
import 'settings_screen.dart';
import 'blogs_screen.dart';
import 'donation_campaigns_screen.dart';
import 'instructor_application_screen.dart';

import 'student_profile_screen.dart';
import '../../shop/screens/shop_screen.dart';
import '../../chat/screens/direct_chat_list_screen.dart';

import '../../../core/services/auth_helper.dart';
import '../../../core/services/app_update_service.dart';
import '../../../core/utils/system_ui_helper.dart';
import '../../../core/services/language_service.dart';
import '../../common/screens/app_update_screen.dart';

class StudentMainLayout extends StatefulWidget {
  const StudentMainLayout({super.key});

  @override
  State<StudentMainLayout> createState() => _StudentMainLayoutState();
}

class _StudentMainLayoutState extends State<StudentMainLayout> {
  final supabase = Supabase.instance.client;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  bool _isLoading = true;
  bool _isTabletSidebarOpen = true;
  int _currentIndex = 0;
  final List<int> _navHistory = [];
  Map<String, dynamic>? _userProfile;

  // Cache screens to preserve state & prevent unnecessary re-fetches
  final List<Widget?> _cachedScreens = List.filled(35, null);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadStudentProfile();
      _checkForAppUpdates();
    });
  }

  Future<void> _checkForAppUpdates() async {
    try {
      final info = await AppUpdateService.instance.checkForUpdate();
      // Only pop up automatically if a critical/force update is required
      if (info.isUpdateAvailable && info.isForceUpdate && mounted) {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => AppUpdateScreen(updateInfo: info)),
        );
      }
    } catch (e) {
      debugPrint("Startup update check notice: $e");
    }
  }

  Future<void> _loadStudentProfile() async {
    final user = supabase.auth.currentUser;
    if (user == null) {
      if (mounted) setState(() => _isLoading = false);
      return;
    }

    try {
      final profile = await supabase
          .from('profiles')
          .select(
            'first_name, last_name, avatar_url, wallet_balance, total_score, role',
          )
          .eq('id', user.id)
          .maybeSingle();

      if (mounted) {
        setState(() {
          if (profile != null) {
            _userProfile = profile;
          }
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint("Student profile fetch warning: $e");
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _navigateToTab(int index) {
    if (_currentIndex == index) return;
    HapticFeedback.lightImpact();
    _navHistory.add(_currentIndex);
    setState(() {
      _currentIndex = index;
    });
  }

  void _handleBackPress() {
    if (_navHistory.isNotEmpty) {
      setState(() {
        _currentIndex = _navHistory.removeLast();
      });
    } else if (_currentIndex != 0) {
      setState(() {
        _currentIndex = 0;
      });
    } else {
      _showExitConfirmationDialog();
    }
  }

  Future<void> _showExitConfirmationDialog() async {
    final l10n = context.l10n;
    final res = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: StudentColors.borderSubtle),
        ),
        backgroundColor: StudentColors.bgCard,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: StudentColors.primary.withOpacity(0.18),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.exit_to_app_rounded,
                color: StudentColors.primary,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              context.isRtl ? 'خروج از برنامه' : 'Exit Application',
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w900,
                color: StudentColors.textMain,
              ),
            ),
          ],
        ),
        content: Text(
          context.isRtl
              ? 'آیا مطمئن هستید که می‌خواهید از برنامه خارج شوید؟'
              : 'Are you sure you want to exit the application?',
          style: const TextStyle(fontSize: 13, color: StudentColors.textMuted),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(
              l10n.cancel,
              style: const TextStyle(
                color: StudentColors.textMuted,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: StudentColors.primary,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(
              l10n.confirmAction,
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );

    if (res == true) {
      SystemNavigator.pop();
    }
  }

  void _logout() async {
    await AuthHelper.logout(context);
  }

  Widget _createScreen(int index) {
    switch (index) {
      case 0:
        return const StudentOverviewScreen();
      case 1:
        return const StudentAnnouncementsScreen();
      case 2:
        return const StudentCoursesScreen();
      case 3:
        return const StudentCoursesScreen();
      case 4:
        return const StudentLiveClassesScreen();
      case 5:
        return const StudentAssignmentsScreen();
      case 6:
        return const StudentQuizzesScreen();
      case 7:
        return const CertificatesScreen();
      case 8:
        return const ScholarshipsScreen();
      case 9:
        return const StudentWalletScreen();
      case 10:
        return const StudentTradingJournalScreen();
      case 13:
        return const StudentWalletScreen();
      case 15:
        return const StudentAchievementsScreen();
      case 16:
        return StudentAiAssistantScreen(
          isFullScreen: true,
          onBack: _handleBackPress,
        );
      case 17:
        return const StudentSupportScreen();
      case 18:
        // Linked directly to the Gemini AI Assistant as requested
        return StudentAiAssistantScreen(
          isFullScreen: true,
          onBack: _handleBackPress,
        );
      case 19:
        return StudentProfileScreen(onExit: _handleBackPress);
      case 20:
        return const SettingsScreen();
      case 22:
        return ShopScreen(onBack: _handleBackPress);
      case 23:
        return const BlogsScreen();
      case 24:
        return const DonationCampaignsScreen();
      case 25:
        return const StudentAchievementsScreen();
      case 26:
        return const BlogsScreen();
      case 27:
        return InstructorApplicationScreen(onBack: _handleBackPress);
      case 28:
        return StudentServicesHubScreen(
          onNavigateToTab: _navigateToTab,
          onLogout: _logout,
          userProfile: _userProfile,
        );
      case 30:
        return DirectChatListScreen(onBack: _handleBackPress);
      default:
        return const StudentOverviewScreen();
    }
  }

  Widget _getScreen(int index) {
    _cachedScreens[index] ??= _createScreen(index);
    return _cachedScreens[index]!;
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: StudentColors.bgDark,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(
                color: StudentColors.primary,
                strokeWidth: 2.5,
              ),
              SizedBox(height: 16),
              Text(
                "SAFI ACADEMY",
                style: TextStyle(
                  color: StudentColors.accentCyan,
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2,
                ),
              ),
            ],
          ),
        ),
      );
    }

    final bool isTablet = MediaQuery.of(context).size.width >= 800;
    final bool isRtl = context.isRtl;
    final bool isAiAssistant = _currentIndex == 16 || _currentIndex == 18;
    SystemUiHelper.setSystemStyle(isReels: false);

    final bool showBottomNav =
        !isTablet &&
        _currentIndex != 11 &&
        _currentIndex != 31 &&
        !isAiAssistant;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        _handleBackPress();
      },
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: StudentColors.bgDark,
        drawer: isTablet ? null : _buildModernSidebar(isPermanent: false),
        bottomNavigationBar: showBottomNav ? _buildFloatingBottomNav() : null,
        body: isTablet
            ? Row(
                children: [
                  if (!isRtl) _buildCollapsibleTabletSidebar(),
                  Expanded(
                    child: Stack(
                      children: [
                        Positioned.fill(child: _getScreen(_currentIndex)),
                        // Floating Open Sidebar Button when collapsed on Tablet
                        if (!_isTabletSidebarOpen)
                          Positioned(
                            top: 16 + MediaQuery.of(context).padding.top,
                            left: !isRtl ? 16 : null,
                            right: isRtl ? 16 : null,
                            child: _buildSidebarOpenFloatingButton(),
                          ),
                      ],
                    ),
                  ),
                  if (isRtl) _buildCollapsibleTabletSidebar(),
                ],
              )
            : _getScreen(_currentIndex),
      ),
    );
  }

  /// Collapsible sidebar container with smooth sliding animation for tablets/iPads
  Widget _buildCollapsibleTabletSidebar() {
    final isRtl = context.isRtl;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 280),
      curve: Curves.fastOutSlowIn,
      width: _isTabletSidebarOpen ? 280 : 0,
      child: OverflowBox(
        minWidth: 280,
        maxWidth: 280,
        alignment: isRtl ? Alignment.topRight : Alignment.topLeft,
        child: ClipRect(child: _buildModernSidebar(isPermanent: true)),
      ),
    );
  }

  /// Floating pill button to re-open the sidebar when collapsed on tablet/iPad
  Widget _buildSidebarOpenFloatingButton() {
    final isRtl = context.isRtl;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          HapticFeedback.lightImpact();
          setState(() => _isTabletSidebarOpen = true);
        },
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            color: const Color(0xFF0F172A).withOpacity(0.92),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFF6C5CE7).withOpacity(0.4),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF6C5CE7).withOpacity(0.35),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.menu_rounded,
                color: Color(0xFF6C5CE7),
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                isRtl ? 'منو آکادمی' : 'Sidebar',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// منوی کشویی ساید بار لوکس و اختصاصی آکادمی سافی (Modern Sidebar Drawer & Permanent Sidebar for Tablet)
  Widget _buildModernSidebar({bool isPermanent = false}) {
    final isRtl = context.isRtl;

    final fName = _userProfile?['first_name']?.toString() ?? 'Safi';
    final lName = _userProfile?['last_name']?.toString() ?? 'Scholar';
    final fullName = '$fName $lName'.trim();
    final avatarUrl = _userProfile?['avatar_url']?.toString();
    final score = (_userProfile?['total_score'] ?? 0) as int;
    final balance = ((_userProfile?['wallet_balance'] ?? 0) as num)
        .toStringAsFixed(2);
    final role = (_userProfile?['role']?.toString() ?? 'student').toUpperCase();

    final sidebarContent = Container(
      width: isPermanent ? 280 : null,
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        border: Border(
          right: !isRtl
              ? const BorderSide(color: Color(0x1FFFFFFF), width: 1)
              : BorderSide.none,
          left: isRtl
              ? const BorderSide(color: Color(0x1FFFFFFF), width: 1)
              : BorderSide.none,
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // 1. USER PROFILE HEADER IN SIDEBAR
            Container(
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF1E1B4B), Color(0xFF0F172A)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                border: Border(
                  bottom: BorderSide(color: Color(0x1A6C5CE7), width: 1.5),
                ),
              ),
              child: Column(
                children: [
                  // Top Branding & Collapse Button Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: Color(0xFF00D2D3),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            "SAFI ACADEMY",
                            style: TextStyle(
                              color: Color(0xFFCBD5E1),
                              fontSize: 11,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ],
                      ),
                      // Collapse on tablet / Close on mobile
                      InkWell(
                        onTap: () {
                          HapticFeedback.lightImpact();
                          if (isPermanent) {
                            setState(() => _isTabletSidebarOpen = false);
                          } else if (Navigator.of(context).canPop()) {
                            Navigator.pop(context);
                          }
                        },
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.06),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.1),
                            ),
                          ),
                          child: Icon(
                            isPermanent
                                ? (isRtl
                                      ? Icons.chevron_right_rounded
                                      : Icons.chevron_left_rounded)
                                : Icons.close_rounded,
                            size: 16,
                            color: const Color(0xFFA29BFE),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  Row(
                    children: [
                      // Avatar with ring
                      Container(
                        padding: const EdgeInsets.all(2.5),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [Color(0xFF6C5CE7), Color(0xFF00D2D3)],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF6C5CE7).withOpacity(0.35),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          radius: 26,
                          backgroundColor: const Color(0xFF1E293B),
                          backgroundImage:
                              (avatarUrl != null && avatarUrl.isNotEmpty)
                              ? NetworkImage(avatarUrl)
                              : null,
                          child: (avatarUrl == null || avatarUrl.isEmpty)
                              ? Text(
                                  fullName.isNotEmpty
                                      ? fullName[0].toUpperCase()
                                      : 'S',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white,
                                  ),
                                )
                              : null,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              fullName,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w900,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 7,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(
                                      0xFF6C5CE7,
                                    ).withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(
                                      color: const Color(
                                        0xFF6C5CE7,
                                      ).withOpacity(0.4),
                                    ),
                                  ),
                                  child: Text(
                                    role,
                                    style: const TextStyle(
                                      color: Color(0xFFA29BFE),
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  "$score XP",
                                  style: const TextStyle(
                                    color: Color(0xFFFFB800),
                                    fontSize: 11,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Quick Wallet & Profile bar
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E293B),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0x1FFFFFFF)),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.account_balance_wallet_rounded,
                                size: 14,
                                color: Color(0xFF10B981),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                "\$$balance",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      InkWell(
                        onTap: () {
                          if (!isPermanent && Navigator.of(context).canPop()) {
                            Navigator.pop(context);
                          }
                          _navigateToTab(19);
                        },
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF6C5CE7).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: const Color(0xFF6C5CE7).withOpacity(0.4),
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.badge_rounded,
                                size: 14,
                                color: Color(0xFFA29BFE),
                              ),
                              const SizedBox(width: 5),
                              Text(
                                isRtl ? 'پروفایل' : 'Profile',
                                style: const TextStyle(
                                  color: Color(0xFFA29BFE),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),

            // 2. SCROLLABLE SIDEBAR MENU ITEMS
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                children: [
                  // Section 1: Academic Learning
                  _buildSidebarSectionHeader(
                    isRtl ? 'آموزش و تحصیل' : 'Academic Learning',
                  ),
                  _buildSidebarTile(
                    icon: Icons.home_rounded,
                    title: isRtl ? 'داشبورد اصلی' : 'Overview Dashboard',
                    index: 0,
                    color: const Color(0xFF6C5CE7),
                    isPermanent: isPermanent,
                  ),
                  _buildSidebarTile(
                    icon: Icons.school_rounded,
                    title: isRtl ? 'دوره‌های آموزشی' : 'My Courses',
                    index: 2,
                    color: const Color(0xFF00D2D3),
                    isPermanent: isPermanent,
                  ),
                  _buildSidebarTile(
                    icon: Icons.podcasts_rounded,
                    title: isRtl ? 'کلاس‌های آنلاین زنده' : 'Live Campus',
                    index: 4,
                    color: const Color(0xFFFF5252),
                    isPermanent: isPermanent,
                  ),
                  _buildSidebarTile(
                    icon: Icons.quiz_rounded,
                    title: isRtl ? 'آزمون‌ها و کوئیزها' : 'Quizzes & Exams',
                    index: 6,
                    color: const Color(0xFFFFB800),
                    isPermanent: isPermanent,
                  ),
                  _buildSidebarTile(
                    icon: Icons.assignment_rounded,
                    title: isRtl ? 'تکالیف درسی' : 'Assignments',
                    index: 5,
                    color: const Color(0xFF6C5CE7),
                    isPermanent: isPermanent,
                  ),
                  _buildSidebarTile(
                    icon: Icons.workspace_premium_rounded,
                    title: isRtl
                        ? 'سرتیفیکت‌های رسمی'
                        : 'Verified Certificates',
                    index: 7,
                    color: const Color(0xFF10B981),
                    isPermanent: isPermanent,
                  ),

                  const SizedBox(height: 14),

                  // Section 2: AI & Tools
                  _buildSidebarSectionHeader(
                    isRtl ? 'هوش مصنوعی و ابزارها' : 'AI & Advanced Tools',
                  ),
                  _buildSidebarTile(
                    icon: Icons.auto_awesome_rounded,
                    title: isRtl ? 'دستیار هوش مصنوعی' : 'AI Study Assistant',
                    index: 16,
                    color: const Color(0xFF6C5CE7),
                    badge: 'AI ✦',
                    badgeColor: const Color(0xFF6C5CE7),
                    isPermanent: isPermanent,
                  ),
                  _buildSidebarTile(
                    icon: Icons.emoji_events_rounded,
                    title: isRtl
                        ? 'تالار افتخارات و رتبه‌بندی'
                        : 'Achievements & Rank',
                    index: 15,
                    color: const Color(0xFFFFB800),
                    isPermanent: isPermanent,
                  ),
                  _buildSidebarTile(
                    icon: Icons.show_chart_rounded,
                    title: isRtl ? 'ژورنال معاملاتی' : 'Trading Journal',
                    index: 10,
                    color: const Color(0xFF10B981),
                    isPermanent: isPermanent,
                  ),
                  _buildSidebarTile(
                    icon: Icons.card_giftcard_rounded,
                    title: isRtl ? 'بورسیه‌های تحصیلی' : 'Scholarships',
                    index: 8,
                    color: const Color(0xFF00D2D3),
                    isPermanent: isPermanent,
                  ),
                  _buildSidebarTile(
                    icon: Icons.account_balance_wallet_rounded,
                    title: isRtl ? 'کیف پول و درآمد' : 'Wallet & Rewards',
                    index: 9,
                    color: const Color(0xFF10B981),
                    isPermanent: isPermanent,
                  ),

                  const SizedBox(height: 14),

                  // Section 3: Learning resources and communication
                  _buildSidebarTile(
                    icon: Icons.article_rounded,
                    title: isRtl ? 'وبلاگ‌ها و مقالات' : 'Blogs & Articles',
                    index: 23,
                    color: const Color(0xFFFF9F43),
                    isPermanent: isPermanent,
                  ),
                  _buildSidebarTile(
                    icon: Icons.volunteer_activism_rounded,
                    title: isRtl
                        ? 'کمپین‌های کمک آموزشی'
                        : 'Donation Campaigns',
                    index: 24,
                    color: const Color(0xFF00D2D3),
                    isPermanent: isPermanent,
                  ),

                  const SizedBox(height: 14),

                  // Section 4: Support & Administration
                  _buildSidebarSectionHeader(
                    isRtl ? 'پشتیبانی و عمومی' : 'Support & Admin',
                  ),
                  _buildSidebarTile(
                    icon: Icons.support_agent_rounded,
                    title: isRtl
                        ? 'تیکت‌های پشتیبانی ادمین'
                        : 'Support Tickets',
                    index: 17,
                    color: const Color(0xFF00D2D3),
                    isPermanent: isPermanent,
                  ),
                  _buildSidebarTile(
                    icon: Icons.co_present_rounded,
                    title: isRtl ? 'درخواست تدریس' : 'Teach with Us',
                    index: 27,
                    color: const Color(0xFF6C5CE7),
                    isPermanent: isPermanent,
                  ),
                  _buildSidebarTile(
                    icon: Icons.settings_rounded,
                    title: isRtl ? 'تنظیمات برنامه' : 'Settings',
                    index: 20,
                    color: const Color(0xFF94A3B8),
                    isPermanent: isPermanent,
                  ),
                ],
              ),
            ),

            // 3. SIDEBAR FOOTER: Language & Logout
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(
                color: Color(0xFF1E293B),
                border: Border(
                  top: BorderSide(color: Color(0x1FFFFFFF), width: 1),
                ),
              ),
              child: Row(
                children: [
                  // Logout Button
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        if (!isPermanent && Navigator.of(context).canPop()) {
                          Navigator.pop(context);
                        }
                        _showExitConfirmationDialog();
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0x1AEF4444),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0x3DEF4444)),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.logout_rounded,
                              color: Color(0xFFEF4444),
                              size: 16,
                            ),
                            SizedBox(width: 6),
                            Text(
                              'Sign Out',
                              style: TextStyle(
                                color: Color(0xFFEF4444),
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    if (isPermanent) {
      return sidebarContent;
    }

    return Drawer(
      backgroundColor: const Color(0xFF0F172A),
      surfaceTintColor: Colors.transparent,
      child: sidebarContent,
    );
  }

  Widget _buildSidebarSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 6),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          color: Color(0xFF64748B),
          fontSize: 10,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildSidebarTile({
    required IconData icon,
    required String title,
    required int index,
    required Color color,
    String? badge,
    Color? badgeColor,
    bool isPermanent = false,
  }) {
    final bool isSelected = _currentIndex == index;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 2),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            if (!isPermanent && Navigator.of(context).canPop()) {
              Navigator.pop(context);
            }
            _navigateToTab(index);
          },
          borderRadius: BorderRadius.circular(14),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFF6C5CE7).withOpacity(0.18)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(14),
              border: isSelected
                  ? Border.all(
                      color: const Color(0xFF6C5CE7).withOpacity(0.4),
                      width: 1.2,
                    )
                  : Border.all(color: Colors.transparent),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF6C5CE7)
                        : color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    icon,
                    size: 16,
                    color: isSelected ? Colors.white : color,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : const Color(0xFFE2E8F0),
                      fontSize: 12.5,
                      fontWeight: isSelected
                          ? FontWeight.w900
                          : FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (badge != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: (badgeColor ?? color).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: (badgeColor ?? color).withOpacity(0.5),
                      ),
                    ),
                    child: Text(
                      badge,
                      style: TextStyle(
                        color: badgeColor ?? color,
                        fontSize: 9,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Clean docked bottom navigation bar with equal spacing and SafeArea support
  Widget _buildFloatingBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: const Border(
          top: BorderSide(color: Color(0xFFE2E8F0), width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withValues(alpha: 0.06),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Row(
              children: [
                Expanded(
                  child: _buildVioletNavItem(
                    index: 0,
                    icon: Icons.home_rounded,
                    label: 'Home',
                  ),
                ),
                Expanded(
                  child: _buildVioletNavItem(
                    index: 2,
                    icon: Icons.school_rounded,
                    label: 'Courses',
                  ),
                ),
                Expanded(
                  child: _buildVioletNavItem(
                    index: 1,
                    icon: Icons.notifications_rounded,
                    label: 'Updates',
                  ),
                ),
                Expanded(
                  child: _buildVioletNavItem(
                    index: 28,
                    icon: Icons.grid_view_rounded,
                    label: 'Hub',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildVioletNavItem({
    required int index,
    required IconData icon,
    required String label,
  }) {
    final bool isSelected = _currentIndex == index;
    const Color activeColor = Color(0xFF4F46E5);
    const Color inactiveColor = Color(0xFF64748B);

    return GestureDetector(
      onTap: () => _navigateToTab(index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(
          color: isSelected
              ? activeColor.withValues(alpha: 0.10)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 22,
              color: isSelected ? activeColor : inactiveColor,
            ),
            const SizedBox(height: 3),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: isSelected ? activeColor : inactiveColor,
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
