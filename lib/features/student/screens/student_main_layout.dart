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

import '../../feed/screens/feed_viewer_screen.dart';
import '../../feed/screens/friends_viewer_screen.dart';
import '../../feed/screens/reels_viewer_screen.dart';
import '../../feed/screens/create_post_screen.dart';
import '../../feed/screens/upload_reel_screen.dart';
import '../../feed/screens/user_profile_screen.dart';
import '../../shop/screens/shop_screen.dart';
import '../../notifications/screens/activity_notifications_screen.dart';
import '../../chat/screens/direct_chat_list_screen.dart';

import '../../../core/services/auth_helper.dart';
import '../../../core/services/app_update_service.dart';
import '../../../core/utils/system_ui_helper.dart';
import '../../../core/services/language_service.dart';
import '../../../core/widgets/circular_country_flag.dart';
import '../../../core/widgets/language_selector_sheet.dart';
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
          MaterialPageRoute(
            builder: (_) => AppUpdateScreen(updateInfo: info),
          ),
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
          .select('first_name, last_name, avatar_url, wallet_balance, total_score, role')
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
    if (index == 11 || index == 31) {
      _cachedScreens[index] = null;
    }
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
          style: const TextStyle(
            fontSize: 13,
            color: StudentColors.textMuted,
          ),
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
      case 11:
        return CreatePostScreen(
          onPostSuccess: () => _navigateToTab(12),
          onCancel: _handleBackPress,
        );
      case 12:
        return StudentFeedScreen(onBack: _handleBackPress);
      case 13:
        return const StudentWalletScreen();
      case 14:
        return const StudentFriendsScreen();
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
        return UserProfileScreen(onExit: _handleBackPress);
      case 20:
        return const SettingsScreen();
      case 21:
        return StudentReelsScreen(isActive: _currentIndex == 21);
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
      case 29:
        return ActivityNotificationsScreen(onBack: _handleBackPress);
      case 30:
        return DirectChatListScreen(onBack: _handleBackPress);
      case 31:
        return UploadReelScreen(
          onBack: _handleBackPress,
          onPublishSuccess: () => _navigateToTab(21),
        );
      default:
        return const StudentOverviewScreen();
    }
  }

  Widget _getScreen(int index) {
    if (index == 21) {
      return StudentReelsScreen(isActive: _currentIndex == 21);
    }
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
    final bool isReels = _currentIndex == 21;
    final bool isAiAssistant = _currentIndex == 16 || _currentIndex == 18;
    SystemUiHelper.setSystemStyle(isReels: isReels);

    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final floatBottomMargin = bottomPadding > 0 ? bottomPadding + 6 : 14.0;

    final bool showBottomNav =
        !isTablet && _currentIndex != 11 && _currentIndex != 31 && !isAiAssistant && !isReels;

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
        body: isTablet
            ? Row(
                children: [
                  if (!isRtl) _buildCollapsibleTabletSidebar(),
                  Expanded(
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: _getScreen(_currentIndex),
                        ),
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
            : Stack(
                children: [
                  // Active Screen Content
                  Positioned.fill(
                    child: _getScreen(_currentIndex),
                  ),

                  // Signature Violet Floating Navigation Bar on Phones
                  if (showBottomNav)
                    Positioned(
                      bottom: floatBottomMargin,
                      left: 16,
                      right: 16,
                      child: _buildFloatingBottomNav(),
                    ),
                ],
              ),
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
        child: ClipRect(
          child: _buildModernSidebar(isPermanent: true),
        ),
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
            border: Border.all(color: const Color(0xFF6C5CE7).withOpacity(0.4), width: 1.2),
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
              const Icon(Icons.menu_rounded, color: Color(0xFF6C5CE7), size: 20),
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
    final balance = ((_userProfile?['wallet_balance'] ?? 0) as num).toStringAsFixed(2);
    final role = (_userProfile?['role']?.toString() ?? 'student').toUpperCase();

    final sidebarContent = Container(
      width: isPermanent ? 280 : null,
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        border: Border(
          right: !isRtl ? const BorderSide(color: Color(0x1FFFFFFF), width: 1) : BorderSide.none,
          left: isRtl ? const BorderSide(color: Color(0x1FFFFFFF), width: 1) : BorderSide.none,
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
                            border: Border.all(color: Colors.white.withOpacity(0.1)),
                          ),
                          child: Icon(
                            isPermanent
                                ? (isRtl ? Icons.chevron_right_rounded : Icons.chevron_left_rounded)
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
                          backgroundImage: (avatarUrl != null && avatarUrl.isNotEmpty)
                              ? NetworkImage(avatarUrl)
                              : null,
                          child: (avatarUrl == null || avatarUrl.isEmpty)
                              ? Text(
                                  fullName.isNotEmpty ? fullName[0].toUpperCase() : 'S',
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
                                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF6C5CE7).withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(color: const Color(0xFF6C5CE7).withOpacity(0.4)),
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
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E293B),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0x1FFFFFFF)),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.account_balance_wallet_rounded, size: 14, color: Color(0xFF10B981)),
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
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                          decoration: BoxDecoration(
                            color: const Color(0xFF6C5CE7).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFF6C5CE7).withOpacity(0.4)),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.badge_rounded, size: 14, color: Color(0xFFA29BFE)),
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

                  // Quick Action Studio Buttons: Create Post & Upload Video
                  Row(
                    children: [
                      // 1. Create Post Button
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            if (!isPermanent && Navigator.of(context).canPop()) {
                              Navigator.pop(context);
                            }
                            _navigateToTab(11);
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF6C5CE7), Color(0xFF5A49E0)],
                              ),
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF6C5CE7).withOpacity(0.35),
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.post_add_rounded, color: Colors.white, size: 15),
                                const SizedBox(width: 5),
                                Text(
                                  isRtl ? 'پست جدید' : 'New Post',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      // 2. Upload Video / Reel Button
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            if (!isPermanent && Navigator.of(context).canPop()) {
                              Navigator.pop(context);
                            }
                            _navigateToTab(31);
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFFF4757), Color(0xFFFF6B81)],
                              ),
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFFFF4757).withOpacity(0.35),
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.video_call_rounded, color: Colors.white, size: 16),
                                const SizedBox(width: 5),
                                Text(
                                  isRtl ? 'آپلود ویدیو' : 'Upload Video',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // 2. SCROLLABLE SIDEBAR MENU ITEMS
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                children: [
                  // Section 1: Academic Learning
                  _buildSidebarSectionHeader(isRtl ? 'آموزش و تحصیل' : 'Academic Learning'),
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
                    title: isRtl ? 'سرتیفیکت‌های رسمی' : 'Verified Certificates',
                    index: 7,
                    color: const Color(0xFF10B981),
                    isPermanent: isPermanent,
                  ),

                  const SizedBox(height: 14),

                  // Section 2: AI & Tools
                  _buildSidebarSectionHeader(isRtl ? 'هوش مصنوعی و ابزارها' : 'AI & Advanced Tools'),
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
                    title: isRtl ? 'تالار افتخارات و رتبه‌بندی' : 'Achievements & Rank',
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

                  // Section 3: Community & Social
                  _buildSidebarSectionHeader(isRtl ? 'انتشار محتوا و رسانه' : 'Studio & Community'),
                  _buildSidebarTile(
                    icon: Icons.post_add_rounded,
                    title: isRtl ? 'ارسال و ایجاد پست' : 'Create New Post',
                    index: 11,
                    color: const Color(0xFF6C5CE7),
                    isPermanent: isPermanent,
                  ),
                  _buildSidebarTile(
                    icon: Icons.video_call_rounded,
                    title: isRtl ? 'آپلود ریلز و ویدیو' : 'Upload Reel / Video',
                    index: 31,
                    color: const Color(0xFFFF4757),
                    badge: 'NEW',
                    badgeColor: const Color(0xFFFF4757),
                    isPermanent: isPermanent,
                  ),
                  _buildSidebarTile(
                    icon: Icons.dynamic_feed_rounded,
                    title: isRtl ? 'فید جامعه آکادمی' : 'Academy Feed',
                    index: 12,
                    color: const Color(0xFF6C5CE7),
                    isPermanent: isPermanent,
                  ),
                  _buildSidebarTile(
                    icon: Icons.play_circle_fill_rounded,
                    title: isRtl ? 'ریلز و ویدیوهای کوتاه' : 'Learning Reels',
                    index: 21,
                    color: const Color(0xFFFF5252),
                    badge: 'HOT',
                    badgeColor: const Color(0xFFFF5252),
                    isPermanent: isPermanent,
                  ),
                  _buildSidebarTile(
                    icon: Icons.chat_bubble_rounded,
                    title: isRtl ? 'پیام‌ها و چت مستقیم' : 'Direct Messages',
                    index: 30,
                    color: const Color(0xFF00D2D3),
                    isPermanent: isPermanent,
                  ),
                  _buildSidebarTile(
                    icon: Icons.people_alt_rounded,
                    title: isRtl ? 'شبکه همکلاسی‌ها' : 'Friends Network',
                    index: 14,
                    color: const Color(0xFF6C5CE7),
                    isPermanent: isPermanent,
                  ),
                  _buildSidebarTile(
                    icon: Icons.article_rounded,
                    title: isRtl ? 'وبلاگ‌ها و مقالات' : 'Blogs & Articles',
                    index: 23,
                    color: const Color(0xFFFF9F43),
                    isPermanent: isPermanent,
                  ),
                  _buildSidebarTile(
                    icon: Icons.volunteer_activism_rounded,
                    title: isRtl ? 'کمپین‌های کمک آموزشی' : 'Donation Campaigns',
                    index: 24,
                    color: const Color(0xFF00D2D3),
                    isPermanent: isPermanent,
                  ),

                  const SizedBox(height: 14),

                  // Section 4: Support & Administration
                  _buildSidebarSectionHeader(isRtl ? 'پشتیبانی و عمومی' : 'Support & Admin'),
                  _buildSidebarTile(
                    icon: Icons.support_agent_rounded,
                    title: isRtl ? 'تیکت‌های پشتیبانی ادمین' : 'Support Tickets',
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
                  // Language Switcher Pill
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        if (!isPermanent && Navigator.of(context).canPop()) {
                          Navigator.pop(context);
                        }
                        LanguageSelectorSheet.show(context);
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0F172A),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0x2AFFFFFF)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircularCountryFlag(
                              countryCode: LanguageService.instance.currentLanguage.countryCode,
                              size: 16,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              LanguageService.instance.currentLanguage.code.toUpperCase(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),

                  // Logout Button
                  InkWell(
                    onTap: () {
                      if (!isPermanent && Navigator.of(context).canPop()) {
                        Navigator.pop(context);
                      }
                      _showExitConfirmationDialog();
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: const Color(0x1AEF4444),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0x3DEF4444)),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.logout_rounded, color: Color(0xFFEF4444), size: 16),
                        ],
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
              color: isSelected ? const Color(0xFF6C5CE7).withOpacity(0.18) : Colors.transparent,
              borderRadius: BorderRadius.circular(14),
              border: isSelected
                  ? Border.all(color: const Color(0xFF6C5CE7).withOpacity(0.4), width: 1.2)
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
                      color: isSelected ? Colors.white : const Color(0xFFE2E8F0),
                      fontSize: 12.5,
                      fontWeight: isSelected ? FontWeight.w900 : FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (badge != null)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: (badgeColor ?? color).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: (badgeColor ?? color).withOpacity(0.5)),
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

  /// بار شناور بنفش لوکس مطابق با موکاپ فیگما (LearnHub Violet Floating Bottom Bar)
  Widget _buildFloatingBottomNav() {
    return Container(
      height: 68,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6C5CE7), Color(0xFF5A49E0), Color(0xFF4834D4)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(34),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6C5CE7).withOpacity(0.45),
            blurRadius: 26,
            offset: const Offset(0, 10),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // 1. Home / Overview
          _buildVioletNavItem(
            index: 0,
            icon: Icons.home_rounded,
            label: context.isRtl ? 'خانه' : 'Home',
          ),

          // 2. Courses
          _buildVioletNavItem(
            index: 2,
            icon: Icons.school_rounded,
            label: context.isRtl ? 'کورس‌ها' : 'Courses',
          ),

          // 3. Center Elevated Video / Reels / AI Media Button
          _buildCenterPlayButton(),

          // 4. Notifications / Bell (Activities)
          _buildVioletNavItem(
            index: 29,
            icon: Icons.notifications_rounded,
            label: context.isRtl ? 'اعلان‌ها' : 'Alerts',
          ),

          // 5. Hub / Services / Profile
          _buildVioletNavItem(
            index: 28,
            icon: Icons.grid_view_rounded,
            label: context.isRtl ? 'خدمات' : 'Hub',
          ),
        ],
      ),
    );
  }

  Widget _buildVioletNavItem({
    required int index,
    required IconData icon,
    required String label,
  }) {
    final bool isSelected = _currentIndex == index;

    return GestureDetector(
      onTap: () => _navigateToTab(index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeInOut,
        padding: EdgeInsets.symmetric(
          horizontal: isSelected ? 12 : 10,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white.withOpacity(0.22) : Colors.transparent,
          borderRadius: BorderRadius.circular(22),
          border: isSelected
              ? Border.all(color: Colors.white.withOpacity(0.3), width: 1)
              : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 22,
              color: isSelected ? Colors.white : Colors.white70,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.white60,
                fontSize: 9.5,
                fontWeight: isSelected ? FontWeight.w900 : FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showMediaSelectionSheet() {
    final isRtl = context.isRtl;

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 44,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isRtl ? "مرکز انتشار و رسانه‌های آکادمی" : "Academy Media & Studio",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        isRtl
                            ? "آپلود ویدیو، ایجاد پست و کاوش محتوا"
                            : "Upload video, create post & explore",
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.white.withOpacity(0.6),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6C5CE7).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFF6C5CE7).withOpacity(0.4)),
                    ),
                    child: const Text(
                      "STUDIO ✦",
                      style: TextStyle(
                        color: Color(0xFFA29BFE),
                        fontSize: 9.5,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // SECTION 1: CREATE & PUBLISH (Upload Video & Create Post)
              Row(
                children: [
                  // Option 1: Upload Video / Reel
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        Navigator.pop(ctx);
                        _navigateToTab(31);
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFF4757), Color(0xFFFF6B81)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFFF4757).withOpacity(0.35),
                              blurRadius: 12,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.22),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.video_call_rounded,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              isRtl ? "آپلود ویدیو و ریلز" : "Upload Video",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13.5,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              isRtl ? "انتشار ریلز آموزشی" : "Share learning reel",
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.85),
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  // Option 2: Create New Post
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        Navigator.pop(ctx);
                        _navigateToTab(11);
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF6C5CE7), Color(0xFF5A49E0)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF6C5CE7).withOpacity(0.35),
                              blurRadius: 12,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.22),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.post_add_rounded,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              isRtl ? "ارسال پست جدید" : "Create Post",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13.5,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              isRtl ? "متن، تصویر و تحلیل" : "Thoughts & charts",
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.85),
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // SECTION 2: EXPLORE & WATCH
              Row(
                children: [
                  // Option 3: Explore Reels
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        Navigator.pop(ctx);
                        _navigateToTab(21);
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E293B),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0x1FFFFFFF)),
                        ),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.play_circle_fill_rounded,
                              color: Color(0xFFFF5252),
                              size: 22,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              isRtl ? "ریلز آموزشی" : "Explore Reels",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Option 4: Community Feed
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        Navigator.pop(ctx);
                        _navigateToTab(12);
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E293B),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0x1FFFFFFF)),
                        ),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.dynamic_feed_rounded,
                              color: Color(0xFF6C5CE7),
                              size: 22,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              isRtl ? "فید آکادمی" : "Academy Feed",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Option 5: AI Study Tutor
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        Navigator.pop(ctx);
                        _navigateToTab(16);
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E293B),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0x1FFFFFFF)),
                        ),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.auto_awesome_rounded,
                              color: Color(0xFF00D2D3),
                              size: 22,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              isRtl ? "هوش مصنوعی" : "AI Tutor",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCenterPlayButton() {
    final bool isMediaActive = _currentIndex == 12 || _currentIndex == 21 || _currentIndex == 16;

    return GestureDetector(
      onTap: () {
        HapticFeedback.mediumImpact();
        _showMediaSelectionSheet();
      },
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: isMediaActive ? Colors.white : const Color(0xFFEDE9FE),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Icon(
          Icons.video_collection_rounded,
          color: Color(0xFF6C5CE7),
          size: 24,
        ),
      ),
    );
  }
}


