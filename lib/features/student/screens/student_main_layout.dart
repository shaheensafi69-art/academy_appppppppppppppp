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
import '../../feed/screens/user_profile_screen.dart';
import '../../shop/screens/shop_screen.dart';
import '../../notifications/screens/activity_notifications_screen.dart';
import '../../chat/screens/direct_chat_list_screen.dart';

import '../../../core/services/auth_helper.dart';
import '../../../core/utils/system_ui_helper.dart';
import '../../../core/services/language_service.dart';

class StudentMainLayout extends StatefulWidget {
  const StudentMainLayout({super.key});

  @override
  State<StudentMainLayout> createState() => _StudentMainLayoutState();
}

class _StudentMainLayoutState extends State<StudentMainLayout> {
  final supabase = Supabase.instance.client;

  bool _isLoading = true;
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
    });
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
        return const StudentSupportScreen();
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

    final bool isReels = _currentIndex == 21;
    final bool isAiAssistant = _currentIndex == 16;
    SystemUiHelper.setSystemStyle(isReels: isReels);

    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final floatBottomMargin = bottomPadding > 0 ? bottomPadding + 4 : 12.0;

    final bool showBottomNav =
        _currentIndex != 11 && !isAiAssistant && !isReels;
    final bool showTopBar = !isReels && _currentIndex != 11 && !isAiAssistant && _currentIndex != 0;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        _handleBackPress();
      },
      child: Scaffold(
        backgroundColor: StudentColors.bgDark,
        appBar: showTopBar ? _buildTopAppBar() : null,
        body: Stack(
          children: [
            // Active Screen Content
            Positioned.fill(
              child: _getScreen(_currentIndex),
            ),

            // LearnHub Signature Violet Floating Navigation Bar
            if (showBottomNav)
              Positioned(
                bottom: floatBottomMargin,
                left: 18,
                right: 18,
                child: _buildFloatingBottomNav(),
              ),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildTopAppBar() {
    return PreferredSize(
      preferredSize: const Size.fromHeight(60.0),
      child: Container(
        decoration: BoxDecoration(
          color: StudentColors.bgDark.withOpacity(0.95),
          border: const Border(
            bottom: BorderSide(
              color: StudentColors.borderSubtle,
              width: 1,
            ),
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Brand Identity
                GestureDetector(
                  onTap: () => _navigateToTab(0),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(7),
                        decoration: BoxDecoration(
                          gradient: StudentColors.primaryGradient,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: StudentColors.primary.withOpacity(0.4),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.school_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        "SAFI ACADEMY",
                        style: TextStyle(
                          color: StudentColors.textMain,
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),

                // Top Action Buttons: Create Post, Likes & Comments (Activity), Direct Chat
                Row(
                  children: [
                    // 1. Create Post Button
                    _buildTopActionButton(
                      icon: Icons.add_box_rounded,
                      tooltip: context.isRtl ? 'ایجاد پست جدید' : 'Create Post',
                      color: StudentColors.primary,
                      onTap: () => _navigateToTab(11),
                    ),
                    const SizedBox(width: 8),

                    // 2. Comments & Likes (Activity) Button
                    _buildTopActionButton(
                      icon: Icons.favorite_rounded,
                      tooltip: context.isRtl ? 'لایک‌ها و کامنت‌ها' : 'Activities & Likes',
                      color: StudentColors.accentRose,
                      hasBadge: true,
                      badgeColor: StudentColors.accentRose,
                      onTap: () => _navigateToTab(29),
                    ),
                    const SizedBox(width: 8),

                    // 3. Direct Messages / Chat Button
                    _buildTopActionButton(
                      icon: Icons.chat_bubble_rounded,
                      tooltip: context.isRtl ? 'پیام‌ها و چت' : 'Messages',
                      color: StudentColors.primaryLight,
                      hasBadge: true,
                      badgeColor: StudentColors.primary,
                      onTap: () => _navigateToTab(30),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopActionButton({
    required IconData icon,
    required String tooltip,
    required Color color,
    required VoidCallback onTap,
    bool hasBadge = false,
    Color badgeColor = StudentColors.accentCyan,
  }) {
    return Tooltip(
      message: tooltip,
      child: GestureDetector(
        onTap: () {
          HapticFeedback.lightImpact();
          onTap();
        },
        child: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: color.withOpacity(0.3),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.12),
                blurRadius: 8,
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(
                icon,
                color: color,
                size: 19,
              ),
              if (hasBadge)
                Positioned(
                  top: 7,
                  right: 7,
                  child: Container(
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(
                      color: badgeColor,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: badgeColor.withOpacity(0.8),
                          blurRadius: 4,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// بار شناور بنفش لوکس مطابق با موکاپ فیگما (LearnHub Violet Floating Bottom Bar)
  Widget _buildFloatingBottomNav() {
    return Container(
      height: 66,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF6C5CE7),
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6C5CE7).withOpacity(0.38),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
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
          ),

          // 2. Courses / Bookmarks
          _buildVioletNavItem(
            index: 2,
            icon: Icons.bookmark_outline_rounded,
          ),

          // 3. Center Elevated Video / Reels Play Button
          _buildCenterPlayButton(),

          // 4. Notifications / Bell (Activities)
          _buildVioletNavItem(
            index: 29,
            icon: Icons.notifications_none_rounded,
          ),

          // 5. Profile / Services
          _buildVioletNavItem(
            index: 28,
            icon: Icons.person_outline_rounded,
          ),
        ],
      ),
    );
  }

  Widget _buildVioletNavItem({
    required int index,
    required IconData icon,
  }) {
    final bool isSelected = _currentIndex == index;

    return GestureDetector(
      onTap: () => _navigateToTab(index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white.withOpacity(0.2) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Icon(
          icon,
          size: 24,
          color: isSelected ? Colors.white : Colors.white70,
        ),
      ),
    );
  }

  void _showMediaSelectionSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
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
                    color: const Color(0xFFE2E8F0),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                context.isRtl ? "انتخاب بخش رسانه آکادمی" : "Explore Academy Media",
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  // Option 1: Community Feed
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        Navigator.pop(ctx);
                        _navigateToTab(12);
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF6C5CE7), Color(0xFF5A49E0)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF6C5CE7).withOpacity(0.3),
                              blurRadius: 12,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.dynamic_feed_rounded,
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              context.isRtl ? "فید آکادمی" : "Academy Feed",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              context.isRtl ? "پست‌ها و گفتگوها" : "Posts & Discussions",
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.85),
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Option 2: Reels & Shorts
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        Navigator.pop(ctx);
                        _navigateToTab(21);
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFF5252), Color(0xFFFF7675)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFFF5252).withOpacity(0.3),
                              blurRadius: 12,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.play_circle_fill_rounded,
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              context.isRtl ? "ریلز آموزشی" : "Explore Reels",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              context.isRtl ? "ویدیوهای کوتاه" : "Shorts & Videos",
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.85),
                                fontSize: 11,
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
      ),
    );
  }

  Widget _buildCenterPlayButton() {
    final bool isMediaActive = _currentIndex == 12 || _currentIndex == 21;

    return GestureDetector(
      onTap: _showMediaSelectionSheet,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: isMediaActive ? const Color(0xFFEDE9FE) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.12),
              blurRadius: 10,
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
