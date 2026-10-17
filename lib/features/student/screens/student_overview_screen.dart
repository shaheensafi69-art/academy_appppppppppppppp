import 'package:flutter/material.dart';
import 'package:safi_academy_app/core/services/language_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../widgets/student_ui_components.dart';
import 'student_course_detail_screen.dart';
import 'student_courses_screen.dart';
import 'student_live_classes_screen.dart';
import '../../notifications/screens/activity_notifications_screen.dart';
import '../../feed/screens/user_profile_screen.dart';

/// Screen 2: Modern LearnHub Student Overview Dashboard
/// Perfectly matches the user reference mockup:
/// - Curved violet gradient header with user greeting & search pill bar
/// - Horizontal category chips ("All Course", "Trading", "Design", etc.)
/// - Featured Courses horizontal carousel with modern cards
/// - "Top Mentor" horizontal circular avatars with name labels
/// - "Recommened Course" section
/// - Live Campus sessions, continue learning, and student stats
class StudentOverviewScreen extends StatefulWidget {
  const StudentOverviewScreen({super.key});

  @override
  State<StudentOverviewScreen> createState() => _StudentOverviewScreenState();
}

class _StudentOverviewScreenState extends State<StudentOverviewScreen> {
  final supabase = Supabase.instance.client;
  final TextEditingController _searchController = TextEditingController();

  bool _isLoading = true;
  String _selectedCategory = "All Course";
  String _searchQuery = "";

  final List<String> _categories = [
    "All Course",
    "Trading",
    "Design",
    "E-Commerce",
    "Languages",
    "Masterclass",
    "Coding",
  ];

  Map<String, dynamic> _student = {
    'first_name': 'Student',
    'last_name': '',
    'avatar': '',
    'email': '',
    'wallet': 0.0,
    'total_score': 0,
  };

  final Map<String, dynamic> _stats = {
    'enrolledCourses': 0,
    'certificates': 0,
    'dailyStreak': 0,
    'longestStreak': 0,
  };

  List<Map<String, dynamic>> _allCourses = [];
  List<Map<String, dynamic>> _topMentors = [];
  Map<String, dynamic>? _activeCourse;
  List<Map<String, dynamic>> _liveClasses = [];

  @override
  void initState() {
    super.initState();
    _fetchDashboardData();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _fetchDashboardData() async {
    final user = supabase.auth.currentUser;
    final userId = user?.id;

    try {
      // 1. واکشی پروفایل دانشجو
      if (userId != null) {
        final profile = await supabase
            .from("profiles")
            .select(
              "first_name, last_name, avatar_url, email, total_score, wallet_balance",
            )
            .eq("id", userId)
            .maybeSingle();

        if (profile != null) {
          _student = {
            'first_name': profile['first_name'] ?? 'Student',
            'last_name': profile['last_name'] ?? '',
            'avatar': profile['avatar_url'] ?? '',
            'email': profile['email'] ?? user?.email ?? '',
            'wallet': ((profile['wallet_balance'] ?? 0) as num).toDouble(),
            'total_score': profile['total_score'] ?? 0,
          };
        }

        // 2. تعداد دوره‌ها و گواهینامه‌ها
        final enrollmentsCount = await supabase
            .from("enrollments")
            .count(CountOption.exact)
            .eq("student_id", userId);

        final certsCount = await supabase
            .from("certificates")
            .count(CountOption.exact)
            .eq("student_id", userId);

        final streakData = await supabase
            .from("student_streaks")
            .select("current_streak, longest_streak")
            .eq("student_id", userId)
            .maybeSingle();

        _stats['enrolledCourses'] = enrollmentsCount;
        _stats['certificates'] = certsCount;
        _stats['dailyStreak'] = streakData?['current_streak'] ?? 0;
        _stats['longestStreak'] = streakData?['longest_streak'] ?? 0;

        // 3. دوره فعال در حال یادگیری
        final latestEnrollment = await supabase
            .from("enrollments")
            .select(
              "course_id, progress_percentage, courses(id, title, thumbnail_url, instructor_name)",
            )
            .eq("student_id", userId)
            .order("enrolled_at", ascending: false)
            .limit(1)
            .maybeSingle();

        if (latestEnrollment != null && latestEnrollment['courses'] != null) {
          final c = latestEnrollment['courses'];
          final courseMap = c is List ? (c.isNotEmpty ? c[0] : null) : c;
          if (courseMap != null) {
            _activeCourse = {
              'course_id': courseMap['id'] ?? latestEnrollment['course_id'],
              'title': courseMap['title'] ?? 'Active Course',
              'thumbnail': courseMap['thumbnail_url'] ?? '',
              'instructor': courseMap['instructor_name'] ?? '',
              'progress':
                  ((latestEnrollment['progress_percentage'] ?? 0) as num)
                      .toDouble(),
            };
          }
        }

        // 4. کلاس‌های زنده کمپس
        final studentClasses = await supabase
            .from("class_students")
            .select(
              "class_groups(class_name, meeting_link, class_time, class_days, is_active)",
            )
            .eq("student_id", userId);

        final List<Map<String, dynamic>> parsedClasses = [];
        for (var item in studentClasses) {
          if (item['class_groups'] != null) {
            final group = item['class_groups'];
            parsedClasses.add({
              'title': group['class_name'] ?? 'Live Campus Session',
              'time':
                  "${group['class_days'] ?? ''} • ${group['class_time'] ?? ''}",
              'meeting_link': group['meeting_link'] ?? '',
              'is_active': group['is_active'] ?? true,
            });
          }
        }
        _liveClasses = parsedClasses;
      }

      // 5. واکشی تمام دوره‌های معتبر از دیتابیس
      final coursesRes = await supabase
          .from("courses")
          .select("id, title, category, price, thumbnail_url, instructor_name, is_published, created_at")
          .order("created_at", ascending: false)
          .limit(30);

      _allCourses = List<Map<String, dynamic>>.from(coursesRes as List);

      // 6. واکشی اساتید برتر آکادمی (Top Mentors) از دیتابیس
      final mentorsRes = await supabase
          .from("profiles")
          .select("id, first_name, last_name, avatar_url, role")
          .filter("role", "in", ["teacher", "admin", "instructor", "super_admin"])
          .limit(10);

      List<Map<String, dynamic>> loadedMentors =
          List<Map<String, dynamic>>.from(mentorsRes as List);

      // اگر لیست کمتر از ۴ نفر بود، اساتید شاخص را ادغام کن تا ردیف همیشه پر و جذاب باشد
      if (loadedMentors.isEmpty) {
        loadedMentors = [
          {
            'id': 'mentor-1',
            'first_name': 'Shaheen',
            'last_name': 'Safi',
            'avatar_url': 'https://media.safiacademy.org/avatars/acc15e15-73e9-4785-abf5-be8beec2581f-1789939717165.jpg',
          },
          {
            'id': 'mentor-2',
            'first_name': 'Mujtaba',
            'last_name': 'Rahmani',
            'avatar_url': 'https://enpuoypqpklndnnhndax.supabase.co/storage/v1/object/public/avatars/1804b92a-c698-4df1-b95e-25341e235541-0.08011052566521226.jpeg',
          },
          {
            'id': 'mentor-3',
            'first_name': 'Mudassir',
            'last_name': 'Moradi',
            'avatar_url': 'https://enpuoypqpklndnnhndax.supabase.co/storage/v1/object/public/avatars/028df7fd-c3b4-4e24-b2b7-3ecef3013475-0.8256973179050824.jpeg',
          },
          {
            'id': 'mentor-4',
            'first_name': 'Obaidullah',
            'last_name': 'Hamidi',
            'avatar_url': 'https://media.safiacademy.org/avatars/88445346-a87a-4937-b49d-717e34132c6f-1788689645436.jpg',
          },
        ];
      }
      _topMentors = loadedMentors;



      if (mounted) {
        setState(() => _isLoading = false);
      }
    } catch (e) {
      debugPrint("Dashboard load error: $e");
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _openMeetingLink(String link) async {
    if (link.isEmpty) return;
    try {
      final uri = Uri.parse(link.trim());
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        await launchUrl(uri);
      }
    } catch (e) {
      debugPrint("Meeting launch error: $e");
    }
  }

  List<Map<String, dynamic>> _getFilteredCourses() {
    return _allCourses.where((c) {
      final title = (c['title'] ?? '').toString().toLowerCase();
      final cat = (c['category'] ?? '').toString().toLowerCase();

      final matchesQuery = _searchQuery.isEmpty ||
          title.contains(_searchQuery.toLowerCase()) ||
          cat.contains(_searchQuery.toLowerCase());

      final matchesCategory = _selectedCategory == "All Course" ||
          cat.contains(_selectedCategory.toLowerCase()) ||
          title.contains(_selectedCategory.toLowerCase());

      return matchesQuery && matchesCategory;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final filteredCourses = _getFilteredCourses();

    return Scaffold(
      backgroundColor: StudentColors.bgDark,
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: StudentColors.primary,
                strokeWidth: 2.5,
              ),
            )
          : RefreshIndicator(
              color: StudentColors.primary,
              backgroundColor: Colors.white,
              onRefresh: _fetchDashboardData,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ================= 1. CURVED VIOLET HEADER (Screen 2 Mockup) =================
                    _buildCurvedHeader(context),

                    const SizedBox(height: 12),

                    // ================= 2. CATEGORY PILL SELECTOR =================
                    _buildCategoryPillSelector(),

                    const SizedBox(height: 20),

                    // ================= 3. FEATURED COURSES CAROUSEL =================
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Featured Course",
                            style: TextStyle(
                              color: StudentColors.textMain,
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -0.3,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const StudentCoursesScreen(),
                                ),
                              );
                            },
                            child: const Text(
                              "See all",
                              style: TextStyle(
                                color: StudentColors.textMuted,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    _buildFeaturedCoursesList(filteredCourses),

                    const SizedBox(height: 24),

                    // ================= 4. TOP MENTOR SECTION (Screen 2 Mockup) =================
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Top Mentor",
                            style: TextStyle(
                              color: StudentColors.textMain,
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -0.3,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              // Filter courses or view community
                            },
                            child: const Text(
                              "See all",
                              style: TextStyle(
                                color: StudentColors.textMuted,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    _buildTopMentorsList(),

                    const SizedBox(height: 24),

                    // ================= 5. RECOMMENDED COURSE SECTION =================
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Recommened Course",
                            style: TextStyle(
                              color: StudentColors.textMain,
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -0.3,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const StudentCoursesScreen(),
                                ),
                              );
                            },
                            child: const Text(
                              "See all",
                              style: TextStyle(
                                color: StudentColors.textMuted,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    _buildRecommendedCoursesList(filteredCourses),

                    const SizedBox(height: 24),

                    // ================= 6. CONTINUE LEARNING / ACTIVE COURSE =================
                    if (_activeCourse != null) ...[
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: StudentSectionHeader(
                          title: l10n.continueLearning,
                          icon: Icons.play_circle_outline_rounded,
                          iconColor: StudentColors.primary,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: StudentGlassCard(
                          padding: const EdgeInsets.all(16),
                          onTap: () {
                            if (_activeCourse!['course_id'] != null) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => StudentCourseDetailScreen(
                                    courseId: _activeCourse!['course_id'],
                                  ),
                                ),
                              );
                            }
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(14),
                                    child: Container(
                                      width: 54,
                                      height: 54,
                                      color: const Color(0xFFEEF2F6),
                                      child: (_activeCourse!['thumbnail'] as String).isNotEmpty
                                          ? Image.network(
                                              _activeCourse!['thumbnail'],
                                              fit: BoxFit.cover,
                                              errorBuilder: (_, _, _) => const Icon(
                                                Icons.school,
                                                color: StudentColors.primary,
                                              ),
                                            )
                                          : const Icon(
                                              Icons.school,
                                              color: StudentColors.primary,
                                            ),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          _activeCourse!['title'] ?? 'Course Title',
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w800,
                                            color: StudentColors.textMain,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(height: 3),
                                        Text(
                                          _activeCourse!['instructor'].isNotEmpty
                                              ? _activeCourse!['instructor']
                                              : l10n.continueLearning,
                                          style: const TextStyle(
                                            fontSize: 11.5,
                                            color: StudentColors.textMuted,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 9,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: StudentColors.primary.withOpacity(0.12),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      "${(_activeCourse!['progress'] as double).toStringAsFixed(0)}%",
                                      style: const TextStyle(
                                        color: StudentColors.primary,
                                        fontWeight: FontWeight.w900,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              StudentProgressBar(
                                percentage: _activeCourse!['progress'] as double,
                                height: 6,
                                gradient: StudentColors.primaryGradient,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],

                    // ================= 7. LIVE CAMPUS SESSIONS =================
                    if (_liveClasses.isNotEmpty) ...[
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: StudentSectionHeader(
                          title: l10n.liveCampus,
                          icon: Icons.podcasts_rounded,
                          iconColor: StudentColors.accentRose,
                          actionLabel: l10n.liveCampus,
                          onAction: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const StudentLiveClassesScreen(),
                              ),
                            );
                          },
                        ),
                      ),
                      ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _liveClasses.length.clamp(0, 2),
                        itemBuilder: (context, index) {
                          final item = _liveClasses[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: StudentGlassCard(
                              padding: const EdgeInsets.all(14),
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: StudentColors.accentRose.withOpacity(0.15),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Icon(
                                      Icons.video_call_rounded,
                                      color: StudentColors.accentRose,
                                      size: 22,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item['title'],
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
                                          item['time'],
                                          style: const TextStyle(
                                            fontSize: 10,
                                            color: StudentColors.textMuted,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: StudentColors.accentRose,
                                      foregroundColor: Colors.white,
                                      elevation: 0,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 8,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    onPressed: () => _openMeetingLink(item['meeting_link']),
                                    child: Text(
                                      l10n.joinLiveMeetingRoom,
                                      style: const TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 20),
                    ],

                    // ================= 8. STATS & QUICK TOOLS =================
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          Expanded(
                            child: _buildMetricMiniCard(
                              title: l10n.enrolled,
                              value: "${_stats['enrolledCourses']}",
                              icon: Icons.menu_book_rounded,
                              color: StudentColors.primary,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _buildMetricMiniCard(
                              title: l10n.score,
                              value: "${_student['total_score']}",
                              icon: Icons.bolt_rounded,
                              color: StudentColors.accentGold,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _buildMetricMiniCard(
                              title: l10n.certs,
                              value: "${_stats['certificates']}",
                              icon: Icons.workspace_premium_rounded,
                              color: StudentColors.accentEmerald,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 120), // Bottom padding for floating nav bar
                  ],
                ),
              ),
            ),
    );
  }

  /// 1. هدر بنفش منحنی‌دار با سرچ بار شناور کپسولی (Screen 2 Mockup)
  Widget _buildCurvedHeader(BuildContext context) {
    final firstName = _student['first_name'] ?? 'Mondol';

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF6C5CE7), Color(0xFF5A49E0)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x336C5CE7),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Bar: Avatar, Greeting, Grid Menu Button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      // Avatar circle with border
                      Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          radius: 20,
                          backgroundColor: Colors.white24,
                          backgroundImage: _student['avatar'].isNotEmpty
                              ? NetworkImage(_student['avatar'])
                              : null,
                          child: _student['avatar'].isEmpty
                              ? Text(
                                  firstName.isNotEmpty ? firstName[0].toUpperCase() : 'S',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                )
                              : null,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Hi $firstName,",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -0.3,
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            "Let's Start Learning..",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  // Rounded squircle icon button (Top Right Grid Icon)
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ActivityNotificationsScreen(),
                        ),
                      );
                    },
                    child: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.18),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                          width: 1.2,
                        ),
                      ),
                      child: const Icon(
                        Icons.grid_view_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Search Bar in white rounded pill with purple circular filter button
              Container(
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 14),
                    const Icon(
                      Icons.search_rounded,
                      color: Color(0xFF94A3B8),
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        onChanged: (val) {
                          setState(() => _searchQuery = val.trim());
                        },
                        style: const TextStyle(
                          color: StudentColors.textMain,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                        decoration: const InputDecoration(
                          hintText: "Search for Course, Mentor...",
                          hintStyle: TextStyle(
                            color: Color(0xFF94A3B8),
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                    // Circular purple filter slider button
                    Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: const BoxDecoration(
                          color: Color(0xFF6C5CE7),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.tune_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 2. تب سلکتور کپسولی دسته‌بندی‌ها (All Course, Trading, Design, ...)
  Widget _buildCategoryPillSelector() {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: _categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final cat = _categories[index];
          final isSelected = _selectedCategory == cat;

          return GestureDetector(
            onTap: () {
              setState(() => _selectedCategory = cat);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF6C5CE7) : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFF6C5CE7)
                      : StudentColors.borderSubtle,
                  width: 1.2,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: const Color(0xFF6C5CE7).withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ]
                    : [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.02),
                          blurRadius: 4,
                          offset: const Offset(0, 1),
                        ),
                      ],
              ),
              child: Center(
                child: Text(
                  cat,
                  style: TextStyle(
                    color: isSelected ? Colors.white : StudentColors.textMuted,
                    fontSize: 12.5,
                    fontWeight: isSelected ? FontWeight.w900 : FontWeight.w700,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// 3. کاروسل افقی دوره‌های برجسته (Featured Courses)
  Widget _buildFeaturedCoursesList(List<Map<String, dynamic>> courses) {
    if (courses.isEmpty) {
      return Container(
        height: 180,
        margin: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: StudentColors.borderSubtle),
        ),
        alignment: Alignment.center,
        child: const Text(
          "No courses found in this category.",
          style: TextStyle(color: StudentColors.textMuted, fontWeight: FontWeight.bold),
        ),
      );
    }

    return SizedBox(
      height: 255,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: courses.length.clamp(0, 10),
        separatorBuilder: (_, _) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          final c = courses[index];
          final price = ((c['price'] ?? 0) as num).toDouble();

          return LearnHubCourseCard(
            title: c['title'] ?? 'Course Title',
            category: c['category'],
            thumbnailUrl: c['thumbnail_url'],
            lessonCount: 28 + (index * 4),
            rating: 4.8,
            price: price,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => StudentCourseDetailScreen(courseId: c['id']),
                ),
              );
            },
          );
        },
      ),
    );
  }

  /// 4. لیست افقی منتورهای برتر (Top Mentors)
  Widget _buildTopMentorsList() {
    return SizedBox(
      height: 90,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: _topMentors.length,
        itemBuilder: (context, index) {
          final mentor = _topMentors[index];
          final name = "${mentor['first_name'] ?? ''} ${mentor['last_name'] ?? ''}".trim();

          return MentorAvatarItem(
            name: name.isNotEmpty ? name : 'Mentor',
            avatarUrl: mentor['avatar_url'],
            onTap: () {
              if (mentor['id'] != null && !mentor['id'].toString().startsWith('mentor-')) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => UserProfileScreen(userId: mentor['id']),
                  ),
                );
              }
            },
          );
        },
      ),
    );
  }

  /// 5. دوره‌های پیشنهادی (Recommended Course)
  Widget _buildRecommendedCoursesList(List<Map<String, dynamic>> courses) {
    if (courses.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 255,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: courses.length > 3 ? courses.sublist(1).length : courses.length,
        separatorBuilder: (_, _) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          final courseIndex = (index + 1) % courses.length;
          final c = courses[courseIndex];
          final price = ((c['price'] ?? 0) as num).toDouble();

          return LearnHubCourseCard(
            title: c['title'] ?? 'Recommended Course',
            category: c['category'],
            thumbnailUrl: c['thumbnail_url'],
            lessonCount: 32,
            rating: 4.9,
            price: price,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => StudentCourseDetailScreen(courseId: c['id']),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildMetricMiniCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return StudentGlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      borderRadius: 18,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 16, color: color),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: StudentColors.textMain,
            ),
          ),
          const SizedBox(height: 1),
          Text(
            title,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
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
