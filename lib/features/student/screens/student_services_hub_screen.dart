import 'package:flutter/material.dart';
import '../widgets/student_ui_components.dart';
import '../../../core/services/app_translations.dart';
import '../../../core/services/language_service.dart';
import '../../../core/widgets/circular_country_flag.dart';
import '../../../core/widgets/language_selector_sheet.dart';

/// صفحه هاب جامع خدمات، ابزارها و تنظیمات شاگرد - با پالت مدرن دارک و پشتیبانی ۱۹ زبان
class StudentServicesHubScreen extends StatelessWidget {
  final Function(int) onNavigateToTab;
  final VoidCallback onLogout;
  final Map<String, dynamic>? userProfile;

  const StudentServicesHubScreen({
    super.key,
    required this.onNavigateToTab,
    required this.onLogout,
    this.userProfile,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth >= 750;
    final gridCount = isTablet ? (screenWidth >= 1100 ? 4 : 3) : 2;
    final cardAspect = isTablet ? 1.55 : 1.45;

    return Scaffold(
      backgroundColor: StudentColors.bgDark,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // Top App Bar
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.helpCenter,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            color: StudentColors.textMain,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.studentPortalMenu,
                          style: const TextStyle(
                            fontSize: 12,
                            color: StudentColors.accentCyan,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    // Language switcher button
                    InkWell(
                      onTap: () => LanguageSelectorSheet.show(context),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: StudentColors.bgCard,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: StudentColors.borderSubtle),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircularCountryFlag(
                              countryCode: LanguageService.instance.currentLanguage.countryCode,
                              size: 16,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              LanguageService.instance.currentLanguage.code.toUpperCase(),
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: StudentColors.textMain,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Profile Mini Card
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: StudentGlassCard(
                  padding: const EdgeInsets.all(16),
                  onTap: () => onNavigateToTab(19), // User Profile
                  gradient: const LinearGradient(
                    colors: [Color(0xFF9066FF), Color(0xFF6C5CE7)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                          color: Colors.white.withOpacity(0.2),
                        ),
                        child: ClipOval(
                          child: (userProfile?['avatar_url'] != null && userProfile!['avatar_url'].isNotEmpty)
                              ? Image.network(
                                  userProfile!['avatar_url'],
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, _, _) => const Icon(Icons.person, color: Colors.white, size: 28),
                                )
                              : const Icon(Icons.person, color: Colors.white, size: 28),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${userProfile?['first_name'] ?? 'Student'} ${userProfile?['last_name'] ?? ''}",
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Row(
                              children: [
                                const Icon(Icons.account_balance_wallet_rounded, size: 13, color: Colors.white70),
                                const SizedBox(width: 4),
                                Text(
                                  "\$${((userProfile?['wallet_balance'] ?? 0) as num).toStringAsFixed(2)}",
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.white70),
                    ],
                  ),
                ),
              ),
            ),

            // Section 1: Learning & Examination Tools
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                child: StudentSectionHeader(
                  title: l10n.myCourses,
                  icon: Icons.school_rounded,
                  iconColor: StudentColors.primary,
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              sliver: SliverGrid.count(
                crossAxisCount: gridCount,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: cardAspect,
                children: [
                  _buildHubTile(
                    title: l10n.assignments,
                    subtitle: l10n.assignments,
                    icon: Icons.assignment_rounded,
                    color: StudentColors.primaryLight,
                    onTap: () => onNavigateToTab(5),
                  ),
                  _buildHubTile(
                    title: l10n.examsQuizzes,
                    subtitle: l10n.examsQuizzes,
                    icon: Icons.quiz_rounded,
                    color: StudentColors.accentCyan,
                    onTap: () => onNavigateToTab(6),
                  ),
                  _buildHubTile(
                    title: l10n.liveCampus,
                    subtitle: l10n.liveCampusSession,
                    icon: Icons.podcasts_rounded,
                    color: StudentColors.accentRose,
                    onTap: () => onNavigateToTab(4),
                  ),
                  _buildHubTile(
                    title: l10n.certificates,
                    subtitle: l10n.certificates,
                    icon: Icons.workspace_premium_rounded,
                    color: StudentColors.accentGold,
                    onTap: () => onNavigateToTab(7),
                  ),
                  _buildHubTile(
                    title: l10n.tradingJournal,
                    subtitle: l10n.tradingJournal,
                    icon: Icons.show_chart_rounded,
                    color: StudentColors.accentEmerald,
                    onTap: () => onNavigateToTab(10),
                  ),
                  _buildHubTile(
                    title: context.isRtl ? 'پیام‌ها و چت مستقیم' : 'Direct Messages',
                    subtitle: context.isRtl ? 'گفتگوی خصوصی با اساتید و دانشجویان' : 'Chat with Peers & Faculty',
                    icon: Icons.chat_bubble_rounded,
                    color: StudentColors.accentCyan,
                    onTap: () => onNavigateToTab(30),
                  ),
                ],
              ),
            ),

            // Section 2: Finance & Rewards
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
                child: StudentSectionHeader(
                  title: l10n.walletReferral,
                  icon: Icons.account_balance_wallet_rounded,
                  iconColor: StudentColors.accentEmerald,
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              sliver: SliverGrid.count(
                crossAxisCount: gridCount,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: cardAspect,
                children: [
                  _buildHubTile(
                    title: l10n.walletReferral,
                    subtitle: l10n.walletBalance,
                    icon: Icons.account_balance_wallet_rounded,
                    color: StudentColors.accentEmerald,
                    onTap: () => onNavigateToTab(13),
                  ),
                  _buildHubTile(
                    title: l10n.scholarships,
                    subtitle: l10n.scholarships,
                    icon: Icons.school_rounded,
                    color: StudentColors.accentGold,
                    onTap: () => onNavigateToTab(8),
                  ),
                  _buildHubTile(
                    title: context.isRtl ? 'لایک‌ها و کامنت‌ها' : 'Activities & Likes',
                    subtitle: context.isRtl ? 'نوتیفیکیشن تعاملات و پیام‌ها' : 'Interactions & Notifications',
                    icon: Icons.favorite_rounded,
                    color: StudentColors.accentRose,
                    onTap: () => onNavigateToTab(29),
                  ),
                  _buildHubTile(
                    title: l10n.achievements,
                    subtitle: l10n.achievements,
                    icon: Icons.emoji_events_rounded,
                    color: Colors.amber,
                    onTap: () => onNavigateToTab(15),
                  ),
                ],
              ),
            ),

            // Section 3: Community & Knowledge
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
                child: StudentSectionHeader(
                  title: l10n.socialFeed,
                  icon: Icons.public_rounded,
                  iconColor: StudentColors.accentCyan,
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              sliver: SliverGrid.count(
                crossAxisCount: gridCount,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: cardAspect,
                children: [
                  _buildHubTile(
                    title: context.isRtl ? 'فید آکادمی' : 'Academy Feed',
                    subtitle: context.isRtl ? 'پست‌ها و گفتگوی اعضا' : 'Community Posts',
                    icon: Icons.dynamic_feed_rounded,
                    color: const Color(0xFF6C5CE7),
                    onTap: () => onNavigateToTab(12),
                  ),
                  _buildHubTile(
                    title: l10n.friendsNetwork,
                    subtitle: l10n.friendsNetwork,
                    icon: Icons.people_alt_rounded,
                    color: StudentColors.accentCyan,
                    onTap: () => onNavigateToTab(14),
                  ),
                  _buildHubTile(
                    title: AppTranslations.t(context, 'blogsTitle'),
                    subtitle: AppTranslations.t(context, 'blogsTitle'),
                    icon: Icons.article_rounded,
                    color: Colors.deepOrange,
                    onTap: () => onNavigateToTab(23),
                  ),
                  _buildHubTile(
                    title: context.isRtl ? 'ایجاد پست در فید' : 'Create New Post',
                    subtitle: context.isRtl ? 'اشتراک دانش و دستاوردها' : 'Share Posts & Insights',
                    icon: Icons.add_box_rounded,
                    color: StudentColors.primaryLight,
                    onTap: () => onNavigateToTab(11),
                  ),
                  _buildHubTile(
                    title: AppTranslations.t(context, 'donationsTitle'),
                    subtitle: AppTranslations.t(context, 'donationsTitle'),
                    icon: Icons.volunteer_activism_rounded,
                    color: Colors.tealAccent,
                    onTap: () => onNavigateToTab(24),
                  ),
                  _buildHubTile(
                    title: AppTranslations.t(context, 'shop'),
                    subtitle: AppTranslations.t(context, 'shop'),
                    icon: Icons.storefront_rounded,
                    color: Colors.blueGrey,
                    onTap: () => onNavigateToTab(22),
                  ),
                  _buildHubTile(
                    title: l10n.announcements,
                    subtitle: l10n.announcements,
                    icon: Icons.campaign_rounded,
                    color: StudentColors.accentGold,
                    onTap: () => onNavigateToTab(1),
                  ),
                ],
              ),
            ),

            // Section 4: Settings & Support
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
                child: StudentSectionHeader(
                  title: l10n.supportTickets,
                  icon: Icons.support_agent_rounded,
                  iconColor: Colors.blueAccent,
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              sliver: SliverGrid.count(
                crossAxisCount: gridCount,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: cardAspect,
                children: [
                  _buildHubTile(
                    title: l10n.supportTickets,
                    subtitle: context.isRtl ? 'ارتباط با ادمین آکادمی' : 'Contact Administration',
                    icon: Icons.support_agent_rounded,
                    color: Colors.blueAccent,
                    onTap: () => onNavigateToTab(17),
                  ),
                  _buildHubTile(
                    title: context.isRtl ? 'دستیار هوش مصنوعی' : 'AI Study Assistant',
                    subtitle: context.isRtl ? 'پاسخگویی هوشمند و رفع اشکال' : 'Smart Gemini Tutor',
                    icon: Icons.auto_awesome_rounded,
                    color: const Color(0xFF6C5CE7),
                    onTap: () => onNavigateToTab(16),
                  ),
                  _buildHubTile(
                    title: AppTranslations.t(context, 'teachWithUs'),
                    subtitle: AppTranslations.t(context, 'teachWithUs'),
                    icon: Icons.co_present_rounded,
                    color: Colors.deepPurpleAccent,
                    onTap: () => onNavigateToTab(27),
                  ),
                  _buildHubTile(
                    title: l10n.settings,
                    subtitle: l10n.appSettings,
                    icon: Icons.settings_rounded,
                    color: Colors.blueGrey,
                    onTap: () => onNavigateToTab(20),
                  ),
                ],
              ),
            ),

            // Logout Button (Elevated well above floating bottom nav)
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(16, 20, 16, isTablet ? 40 : 120),
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.redAccent,
                      side: const BorderSide(color: Color(0x4DEF4444), width: 1.5),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      backgroundColor: const Color(0x14EF4444),
                    ),
                    onPressed: onLogout,
                    icon: const Icon(Icons.logout_rounded, size: 18),
                    label: Text(
                      l10n.logOut,
                      style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
                    ),
                  ),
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

  Widget _buildHubTile({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return StudentGlassCard(
      padding: const EdgeInsets.all(12),
      onTap: onTap,
      borderRadius: 18,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.18),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, size: 20, color: color),
              ),
              const Spacer(),
              Icon(Icons.arrow_forward_ios_rounded, size: 11, color: StudentColors.textSubtle.withOpacity(0.5)),
            ],
          ),
          const Spacer(),
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: StudentColors.textMain,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: StudentColors.textMuted,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
