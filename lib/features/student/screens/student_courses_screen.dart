import 'dart:async';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/services/language_service.dart';
import '../../../core/widgets/fast_cached_image.dart';
import '../widgets/student_ui_components.dart';
import 'student_course_detail_screen.dart';

class CourseModel {
  final String id;
  final String title;
  final String description;
  final String thumbnail;
  final String instructor;
  final String category;
  final double price;
  final String language;
  final int progressPercentage;
  final double rating;
  final int totalLessons;

  CourseModel({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnail,
    required this.instructor,
    required this.category,
    required this.price,
    required this.language,
    this.progressPercentage = 0,
    this.rating = 4.9,
    this.totalLessons = 0,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json, {int progress = 0}) {
    return CourseModel(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? 'Untitled Course',
      description: json['description']?.toString() ?? '',
      thumbnail: json['thumbnail_url']?.toString().isNotEmpty == true
          ? json['thumbnail_url']
          : 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?auto=format&fit=crop&q=80&w=800',
      instructor: json['instructor_name']?.toString() ?? 'Faculty of Safi Academy',
      category: json['category']?.toString() ?? 'General',
      price: json['price'] != null ? (json['price'] as num).toDouble() : 0.0,
      language: json['language']?.toString() ?? 'English',
      progressPercentage: progress,
      rating: (json['rating'] != null) ? (json['rating'] as num).toDouble() : 4.9,
      totalLessons: (json['total_lessons'] != null) ? (json['total_lessons'] as num).toInt() : 0,
    );
  }
}

class StudentCoursesScreen extends StatefulWidget {
  const StudentCoursesScreen({super.key});

  @override
  State<StudentCoursesScreen> createState() => _StudentCoursesScreenState();
}

class _StudentCoursesScreenState extends State<StudentCoursesScreen> {
  final supabase = Supabase.instance.client;
  bool _isLoading = true;

  List<CourseModel> _allCourses = [];
  List<CourseModel> _enrolledCourses = [];
  Set<String> _enrolledCourseIds = {};
  Set<String> _wishlistCourseIds = {};

  int _selectedTabIndex = 0; // 0: Explore All, 1: My Courses, 2: Wishlist
  String _selectedCategory = "all";
  String _searchQuery = "";
  final TextEditingController _searchController = TextEditingController();

  final List<String> _categories = [
    "all",
    "Programming",
    "AI & Data Science",
    "Cybersecurity",
    "Financial Markets",
    "Design & Media",
    "Languages"
  ];

  @override
  void initState() {
    super.initState();
    _fetchCourses();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _fetchCourses() async {
    setState(() => _isLoading = true);
    try {
      final user = supabase.auth.currentUser;

      final coursesRes = await supabase
          .from("courses")
          .select()
          .order("created_at", ascending: false);

      Map<String, int> progressMap = {};
      Set<String> wishlistIds = {};

      if (user != null) {
        try {
          final enrollmentsRes = await supabase
              .from("enrollments")
              .select("course_id, progress_percentage")
              .eq("student_id", user.id);

          for (var item in enrollmentsRes as List) {
            if (item['course_id'] != null) {
              progressMap[item['course_id'].toString()] =
                  (item['progress_percentage'] ?? 0).toInt();
            }
          }
        } catch (e) {
          debugPrint("Enrollment fetch warning: $e");
        }

        try {
          final wishRes = await supabase
              .from("wishlists")
              .select("course_id")
              .eq("student_id", user.id);

          for (var item in wishRes as List) {
            if (item['course_id'] != null) {
              wishlistIds.add(item['course_id'].toString());
            }
          }
        } catch (e) {
          debugPrint("Wishlist fetch warning: $e");
        }
      }

      List<CourseModel> loadedAll = [];
      List<CourseModel> loadedEnrolled = [];

      for (var item in (coursesRes as List)) {
        String cId = item['id']?.toString() ?? '';
        int progress = progressMap[cId] ?? 0;
        bool isEnrolled = progressMap.containsKey(cId);

        CourseModel model = CourseModel.fromJson(item, progress: progress);
        loadedAll.add(model);
        if (isEnrolled) {
          loadedEnrolled.add(model);
        }
      }

      if (mounted) {
        setState(() {
          _allCourses = loadedAll;
          _enrolledCourses = loadedEnrolled;
          _enrolledCourseIds = progressMap.keys.toSet();
          _wishlistCourseIds = wishlistIds;
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint("Error loading courses: $e");
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _toggleWishlist(String courseId) async {
    final user = supabase.auth.currentUser;
    if (user == null) return;

    final isWishlisted = _wishlistCourseIds.contains(courseId);

    setState(() {
      if (isWishlisted) {
        _wishlistCourseIds.remove(courseId);
      } else {
        _wishlistCourseIds.add(courseId);
      }
    });

    try {
      if (isWishlisted) {
        await supabase
            .from("wishlists")
            .delete()
            .eq("student_id", user.id)
            .eq("course_id", courseId);
      } else {
        await supabase.from("wishlists").insert({
          "student_id": user.id,
          "course_id": courseId,
        });
      }
    } catch (e) {
      debugPrint("Error toggling wishlist: $e");
      setState(() {
        if (isWishlisted) {
          _wishlistCourseIds.add(courseId);
        } else {
          _wishlistCourseIds.remove(courseId);
        }
      });
    }
  }

  List<CourseModel> _getFilteredCourses() {
    List<CourseModel> sourceList;
    if (_selectedTabIndex == 1) {
      sourceList = _enrolledCourses;
    } else if (_selectedTabIndex == 2) {
      sourceList = _allCourses.where((c) => _wishlistCourseIds.contains(c.id)).toList();
    } else {
      sourceList = _allCourses;
    }

    return sourceList.where((course) {
      final matchesSearch = _searchQuery.isEmpty ||
          course.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          course.instructor.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          course.category.toLowerCase().contains(_searchQuery.toLowerCase());

      final matchesCategory = _selectedCategory == "all" ||
          course.category.toLowerCase() == _selectedCategory.toLowerCase();

      return matchesSearch && matchesCategory;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final filteredCourses = _getFilteredCourses();
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth >= 750;

    return Scaffold(
      backgroundColor: StudentColors.bgDark,
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Column(
              children: [
                // Top Bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          gradient: StudentColors.primaryGradient,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: StudentColors.primary.withOpacity(0.35),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.auto_stories_rounded,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.courses,
                              style: const TextStyle(
                                color: StudentColors.textMain,
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                                letterSpacing: -0.3,
                              ),
                            ),
                            const SizedBox(height: 1),
                            Text(
                              "${_allCourses.length} ${l10n.totalCourses}",
                              style: const TextStyle(
                                color: StudentColors.textMuted,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: _fetchCourses,
                        icon: const Icon(
                          Icons.refresh_rounded,
                          color: StudentColors.accentCyan,
                          size: 22,
                        ),
                      ),
                    ],
                  ),
                ),

                // Tab Selector
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
                  child: StudentTabSelector(
                    tabs: [
                      "${l10n.exploreAll} (${_allCourses.length})",
                      "${l10n.myEnrolled} (${_enrolledCourses.length})",
                      "${l10n.wishlist} (${_wishlistCourseIds.length})",
                    ],
                    selectedIndex: _selectedTabIndex,
                    onTabSelected: (index) {
                      setState(() => _selectedTabIndex = index);
                    },
                  ),
                ),

                // Search Field
                Padding(
                  padding: const EdgeInsets.fromLTRB(16.0, 12.0, 16.0, 8.0),
                  child: StudentSearchField(
                    controller: _searchController,
                    hintText: l10n.searchCourses,
                    onChanged: (val) => setState(() => _searchQuery = val),
                    onClear: () => setState(() => _searchQuery = ""),
                  ),
                ),

                // Category Chips
                SizedBox(
                  height: 44,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    itemCount: _categories.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final cat = _categories[index];
                      final isSelected = _selectedCategory == cat;
                      final label = cat == "all" ? l10n.allCourses : cat;

                      return GestureDetector(
                        onTap: () => setState(() => _selectedCategory = cat),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? StudentColors.primary.withOpacity(0.2)
                                : StudentColors.bgSurface,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isSelected
                                  ? StudentColors.primary
                                  : StudentColors.borderSubtle,
                              width: 1.2,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            label,
                            style: TextStyle(
                              color: isSelected
                                  ? StudentColors.primaryLight
                                  : StudentColors.textMuted,
                              fontSize: 12,
                              fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 8),

                // Content List
                Expanded(
                  child: _isLoading
                      ? const Center(
                          child: CircularProgressIndicator(
                            color: StudentColors.primary,
                            strokeWidth: 2.5,
                          ),
                        )
                      : filteredCourses.isEmpty
                          ? StudentEmptyState(
                              icon: Icons.menu_book_rounded,
                              title: l10n.noDataFound,
                              description: l10n.academyHubSubtitle,
                              buttonText: _selectedTabIndex != 0 ? l10n.exploreAll : null,
                              onButtonPressed: () {
                                setState(() {
                                  _selectedTabIndex = 0;
                                  _selectedCategory = "all";
                                  _searchQuery = "";
                                  _searchController.clear();
                                });
                              },
                            )
                          : RefreshIndicator(
                              onRefresh: _fetchCourses,
                              color: StudentColors.primary,
                              backgroundColor: StudentColors.bgCard,
                              child: isTablet
                                  ? GridView.builder(
                                      padding: const EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 24.0),
                                      physics: const BouncingScrollPhysics(),
                                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: screenWidth >= 1100 ? 3 : 2,
                                        mainAxisExtent: 380,
                                        crossAxisSpacing: 16,
                                        mainAxisSpacing: 16,
                                      ),
                                      itemCount: filteredCourses.length,
                                      itemBuilder: (context, index) {
                                        final course = filteredCourses[index];
                                        final isEnrolled = _enrolledCourseIds.contains(course.id);
                                        final isWishlisted = _wishlistCourseIds.contains(course.id);

                                        return _buildObsidianCourseCard(
                                          course: course,
                                          isEnrolled: isEnrolled,
                                          isWishlisted: isWishlisted,
                                          l10n: l10n,
                                        );
                                      },
                                    )
                                  : ListView.separated(
                                      padding: const EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 24.0),
                                      physics: const BouncingScrollPhysics(),
                                      itemCount: filteredCourses.length,
                                      separatorBuilder: (_, _) => const SizedBox(height: 16),
                                      itemBuilder: (context, index) {
                                        final course = filteredCourses[index];
                                        final isEnrolled = _enrolledCourseIds.contains(course.id);
                                        final isWishlisted = _wishlistCourseIds.contains(course.id);

                                        return _buildObsidianCourseCard(
                                          course: course,
                                          isEnrolled: isEnrolled,
                                          isWishlisted: isWishlisted,
                                          l10n: l10n,
                                        );
                                      },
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

  Widget _buildObsidianCourseCard({
    required CourseModel course,
    required bool isEnrolled,
    required bool isWishlisted,
    required dynamic l10n,
  }) {
    return StudentGlassCard(
      padding: EdgeInsets.zero,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => StudentCourseDetailScreen(courseId: course.id),
          ),
        ).then((_) => _fetchCourses());
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Thumbnail & Badges
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
                child: SizedBox(
                  height: 175,
                  width: double.infinity,
                  child: FastCachedImage(
                    imageUrl: course.thumbnail,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              // Subtle soft vignette for badge contrast
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withOpacity(0.35),
                        Colors.transparent,
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.center,
                    ),
                  ),
                ),
              ),
              // Top Badges
              Positioned(
                top: 12,
                left: 12,
                child: Row(
                  children: [
                    StudentBadge(
                      label: course.category,
                      color: StudentColors.accentCyan,
                      isGlowing: true,
                    ),
                    const SizedBox(width: 8),
                    StudentBadge(
                      label: course.language.toUpperCase(),
                      color: StudentColors.primaryLight,
                    ),
                  ],
                ),
              ),
              // Wishlist Button
              Positioned(
                top: 12,
                right: 12,
                child: GestureDetector(
                  onTap: () => _toggleWishlist(course.id),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: StudentColors.bgDark.withOpacity(0.7),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isWishlisted
                            ? StudentColors.accentRose
                            : StudentColors.borderGlass,
                        width: 1,
                      ),
                    ),
                    child: Icon(
                      isWishlisted ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                      color: isWishlisted ? StudentColors.accentRose : Colors.white,
                      size: 18,
                    ),
                  ),
                ),
              ),
              // Price Tag at Bottom Right of Thumbnail
              Positioned(
                bottom: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: course.price == 0
                        ? StudentColors.accentEmerald.withOpacity(0.9)
                        : StudentColors.accentGold.withOpacity(0.95),
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: Text(
                    course.price == 0 ? l10n.free : "\$${course.price.toStringAsFixed(0)}",
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w900,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Course Body
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  course.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: StudentColors.textMain,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.2,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.person_pin_rounded,
                      size: 15,
                      color: StudentColors.accentCyan,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        course.instructor,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: StudentColors.textMuted,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.star_rounded,
                      size: 16,
                      color: StudentColors.accentGold,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      course.rating.toStringAsFixed(1),
                      style: const TextStyle(
                        color: StudentColors.accentGold,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),

                if (isEnrolled) ...[
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l10n.progress,
                        style: const TextStyle(
                          color: StudentColors.textMuted,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        "${course.progressPercentage}%",
                        style: const TextStyle(
                          color: StudentColors.accentCyan,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  StudentProgressBar(
                    percentage: course.progressPercentage.toDouble(),
                    height: 6,
                    gradient: StudentColors.cyanGradient,
                  ),
                ],

                const SizedBox(height: 14),

                // Action Bar
                Row(
                  children: [
                    Expanded(
                      child: isEnrolled
                          ? StudentButton(
                              text: l10n.continueLearning,
                              icon: Icons.play_circle_fill_rounded,
                              height: 40,
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        StudentCourseDetailScreen(courseId: course.id),
                                  ),
                                ).then((_) => _fetchCourses());
                              },
                            )
                          : StudentButton(
                              text: l10n.courseSyllabus,
                              icon: Icons.arrow_forward_rounded,
                              isSecondary: true,
                              height: 40,
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        StudentCourseDetailScreen(courseId: course.id),
                                  ),
                                ).then((_) => _fetchCourses());
                              },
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
}