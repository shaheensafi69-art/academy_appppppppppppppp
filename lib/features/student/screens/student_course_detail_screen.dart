import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/services.dart';
import '../../../core/services/language_service.dart';
import '../widgets/student_ui_components.dart';

class StudentCourseDetailScreen extends StatefulWidget {
  final String courseId;
  const StudentCourseDetailScreen({super.key, required this.courseId});

  @override
  State<StudentCourseDetailScreen> createState() =>
      _StudentCourseDetailScreenState();
}

class _StudentCourseDetailScreenState extends State<StudentCourseDetailScreen> {
  final supabase = Supabase.instance.client;
  bool isLoading = true;
  bool isEnrolling = false;
  bool isAlreadyEnrolled = false;
  Map<String, dynamic>? courseData;
  List<Map<String, dynamic>> classGroups = [];
  List<Map<String, dynamic>> courseReviews = [];
  List<Map<String, dynamic>> lessonsList = [];
  double averageRating = 4.8;
  bool isSubmittingReview = false;
  bool isDescriptionExpanded = false;
  int selectedDetailTab = 0; // 0: Lesson, 1: Curriculum, 2: Mentor

  // استیت‌های فرم ثبت‌نام
  bool showRegistrationForm = false;
  String selectedClassGroupId = "";
  final _fullNameController = TextEditingController();
  final _fatherNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _notesController = TextEditingController();
  String selectedInstructor = "";

  // پالت رنگی پرمیوم و هماهنگ با دیزاین مرجع LearnHub / Coursee Figma
  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color surfaceWhite = Color(0xFFF8F9FE);
  static const Color textDark = Color(0xFF1E293B);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);

  @override
  void initState() {
    super.initState();
    _fetchCourseDetailsAndClasses();
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _fatherNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _fetchCourseDetailsAndClasses() async {
    setState(() => isLoading = true);
    try {
      final user = supabase.auth.currentUser;

      // ۱. واکشی جزئیات دوره از جدول courses
      final res = await supabase
          .from("courses")
          .select("*")
          .eq("id", widget.courseId)
          .single();

      // ۲. واکشی کلاس‌های فعال جدول class_groups برای این دوره
      final groupsRes = await supabase
          .from("class_groups")
          .select("id, class_name, class_time, class_days, schedule_info")
          .eq("course_id", widget.courseId)
          .eq("is_active", true);

      // ۳. بررسی وضعیت ثبت‌نام دانشجو در این دوره
      bool enrolled = false;
      if (user != null) {
        final enrollRes = await supabase
            .from("enrollments")
            .select("id")
            .eq("student_id", user.id)
            .eq("course_id", widget.courseId)
            .maybeSingle();
        if (enrollRes != null) {
          enrolled = true;
        }
      }

      // ۴. واکشی دروس دوره از جدول lessons
      List<Map<String, dynamic>> loadedLessons = [];
      try {
        final lessonsRes = await supabase
            .from("lessons")
            .select("*")
            .eq("course_id", widget.courseId)
            .order("order_index", ascending: true);
        loadedLessons = List<Map<String, dynamic>>.from(lessonsRes as List);
      } catch (err) {
        debugPrint("Lessons fetch non-fatal note: $err");
      }

      List<Map<String, dynamic>> groups = [];
      groups = List<Map<String, dynamic>>.from(groupsRes as List);

      String initialInstructor =
          res['instructor_name'] ?? res['instructor'] ?? 'Safi Academy Faculty';

      setState(() {
        courseData = res;
        classGroups = groups;
        lessonsList = loadedLessons;
        isAlreadyEnrolled = enrolled;
        if (groups.isNotEmpty) {
          selectedClassGroupId = groups[0]['id'].toString();
        }
        selectedInstructor = initialInstructor;
        isLoading = false;
      });

      // پر کردن خودکار ایمیل کاربر اگر لاگین باشد
      if (user != null && user.email != null) {
        _emailController.text = user.email!;
      }

      _fetchCourseReviews();
    } catch (e) {
      debugPrint("Error fetching course details: $e");
      if (mounted) setState(() => isLoading = false);
    }
  }

  Future<void> _fetchCourseReviews() async {
    try {
      final res = await supabase
          .from("course_reviews")
          .select("id, rating, comment_text, created_at, student_id")
          .eq("course_id", widget.courseId)
          .eq("is_approved", true)
          .order("created_at", ascending: false);

      final list = List<Map<String, dynamic>>.from(res as List);
      final studentIds = list
          .map((e) => e['student_id']?.toString())
          .whereType<String>()
          .toSet()
          .toList();

      Map<String, Map<String, dynamic>> profilesMap = {};
      if (studentIds.isNotEmpty) {
        try {
          final profilesRes = await supabase
              .from("profiles")
              .select("id, first_name, last_name, avatar_url")
              .filter("id", "in", studentIds);
          for (var p in profilesRes as List) {
            profilesMap[p['id'].toString()] = p as Map<String, dynamic>;
          }
        } catch (_) {}
      }

      for (var r in list) {
        final sId = r['student_id']?.toString();
        if (sId != null && profilesMap.containsKey(sId)) {
          r['profile'] = profilesMap[sId];
        }
      }

      double avg = 5.0;
      if (list.isNotEmpty) {
        final sum = list.fold<num>(
          0,
          (prev, curr) => prev + (curr['rating'] as num? ?? 5),
        );
        avg = sum / list.length;
      }

      if (mounted) {
        setState(() {
          courseReviews = list;
          averageRating = avg;
        });
      }
    } catch (e) {
      debugPrint("Course reviews fetch non-fatal error: $e");
    }
  }

  void _showAddReviewSheet() {
    final user = supabase.auth.currentUser;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isRtl
                ? "برای ثبت نظر، لطفاً ابتدا وارد حساب کاربری خود شوید."
                : "Please log in first to write a review.",
          ),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    int selectedRating = 5;
    final commentController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                ),
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: brandPrimary.withValues(alpha: 0.12),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.star_rounded,
                            color: brandPrimary,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            isRtl ? "ثبت نظر و امتیاز برای این دوره" : "Write a Course Review",
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                              color: textDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(5, (starIdx) {
                          final ratingValue = starIdx + 1;
                          final isFilled = ratingValue <= selectedRating;
                          return IconButton(
                            iconSize: 36,
                            icon: Icon(
                              isFilled ? Icons.star_rounded : Icons.star_outline_rounded,
                              color: isFilled ? Colors.amber : Colors.grey[300],
                            ),
                            onPressed: () {
                              setSheetState(() => selectedRating = ratingValue);
                            },
                          );
                        }),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      isRtl ? "تجربه و دیدگاه شما درباره این دوره:" : "Your review & thoughts:",
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: textGrey,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: commentController,
                      maxLines: 4,
                      style: const TextStyle(color: textDark, fontSize: 13),
                      decoration: InputDecoration(
                        hintText: isRtl
                            ? "کیفیت تدریس، تسلط استاد و تجارب خود را بنویسید..."
                            : "Share your experience with the instructor, course content...",
                        hintStyle: const TextStyle(color: textGrey, fontSize: 12),
                        filled: true,
                        fillColor: cardBorder.withValues(alpha: 0.6),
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
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: brandPrimary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 0,
                        ),
                        onPressed: isSubmittingReview
                            ? null
                            : () async {
                                if (commentController.text.trim().isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        isRtl
                                            ? "لطفاً متن نظر خود را وارد کنید."
                                            : "Please write your review comment.",
                                      ),
                                      backgroundColor: Colors.redAccent,
                                    ),
                                  );
                                  return;
                                }

                                Navigator.pop(ctx);
                                setState(() => isSubmittingReview = true);

                                try {
                                  await supabase.from("course_reviews").upsert({
                                    "course_id": widget.courseId,
                                    "student_id": user.id,
                                    "rating": selectedRating,
                                    "comment_text": commentController.text.trim(),
                                    "is_approved": true,
                                  });

                                  await _fetchCourseReviews();

                                  if (mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          isRtl
                                              ? "نظر شما با موفقیت ثبت شد!"
                                              : "Review submitted successfully!",
                                        ),
                                        backgroundColor: Colors.green,
                                      ),
                                    );
                                  }
                                } catch (e) {
                                  debugPrint("Review submit error: $e");
                                  if (mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          isRtl
                                              ? "خطا در ثبت نظر: $e"
                                              : "Failed to submit review: $e",
                                        ),
                                        backgroundColor: Colors.redAccent,
                                      ),
                                    );
                                  }
                                } finally {
                                  if (mounted) setState(() => isSubmittingReview = false);
                                }
                              },
                        child: Text(
                          isRtl ? "ارسال و ثبت نظر" : "Submit Review",
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _handleRegistrationSubmit() async {
    if (_fullNameController.text.isEmpty || _phoneController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.fillRequiredFields),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    setState(() => isEnrolling = true);
    try {
      final user = supabase.auth.currentUser;
      if (user == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.authRequired),
            backgroundColor: Colors.redAccent,
          ),
        );
        return;
      }

      // درج در جدول enrollments
      await supabase.from("enrollments").insert({
        'student_id': user.id,
        'course_id': widget.courseId,
        'progress_percentage': 0,
      });

      // اگر گروه کلاسی انتخاب شده بود، دانشجو را در کلاس مربوطه ثبت‌نام می‌کنیم
      if (selectedClassGroupId.isNotEmpty) {
        await supabase.from("class_students").insert({
          'class_group_id': selectedClassGroupId,
          'student_id': user.id,
          'is_paid': (courseData!['price'] ?? 0) == 0,
        }).select();
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.registrationSuccess),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context, true);
      }
    } catch (e) {
      debugPrint("Registration error: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.enrollmentError),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => isEnrolling = false);
    }
  }

  void _shareCourse() {
    final link = "https://safiacademy.org/courses/${widget.courseId}";
    Clipboard.setData(ClipboardData(text: link));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.l10n.courseLinkCopied),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (courseData == null) {
      return AcademyLoadingOverlay(
        isLoading: isLoading,
        message: context.l10n.loadingCourseDetails,
        child: Scaffold(
          backgroundColor: surfaceWhite,
          appBar: AppBar(
            backgroundColor: surfaceWhite,
            elevation: 0,
            iconTheme: const IconThemeData(color: textDark),
          ),
          body: Center(
            child: Text(
              context.l10n.courseNotFound,
              style: const TextStyle(color: textDark, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      );
    }

    // استخراج اساتید دوره از فیلدهای دیتابیس
    List<String> instructorOptions = [];
    if (courseData!['instructor_name'] != null &&
        courseData!['instructor_name'].toString().isNotEmpty) {
      instructorOptions.add(courseData!['instructor_name']);
    }
    if (courseData!['instructor_2_name'] != null &&
        courseData!['instructor_2_name'].toString().isNotEmpty) {
      instructorOptions.add(courseData!['instructor_2_name']);
    }
    if (instructorOptions.isEmpty) {
      instructorOptions.add("Safi Academy Faculty");
    }

    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final isTablet = MediaQuery.of(context).size.width >= 850;

    return AcademyLoadingOverlay(
      isLoading: isLoading,
      message: "LOADING COURSE DETAILS...",
      child: Scaffold(
        backgroundColor: surfaceWhite,
        appBar: AppBar(
          backgroundColor: surfaceWhite,
          elevation: 0,
          scrolledUnderElevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: textDark, size: 18),
            onPressed: () => Navigator.pop(context),
          ),
          centerTitle: true,
          title: Text(
            courseData!['title'] ?? (isRtl ? "جزئیات دوره" : "Course Details"),
            style: const TextStyle(
              color: textDark,
              fontSize: 16,
              fontWeight: FontWeight.w900,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.share_outlined, color: textDark, size: 20),
              onPressed: _shareCourse,
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: isTablet ? 24 : 20,
                vertical: isTablet ? 20 : 12,
              ),
              physics: const BouncingScrollPhysics(),
              child: isTablet
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Left Column (flex: 6): Video, Title, Description, Tabs & Content, Reviews
                        Expanded(
                          flex: 6,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildVideoPreview(),
                              const SizedBox(height: 18),
                              _buildTitleAndRating(isRtl),
                              const SizedBox(height: 20),
                              _buildDescription(),
                              const SizedBox(height: 20),
                              _buildTabsHeader(),
                              const SizedBox(height: 18),
                              _buildActiveTabContent(),
                              const SizedBox(height: 32),
                              _buildCourseReviewsSection(),
                              const SizedBox(height: 40),
                            ],
                          ),
                        ),
                        const SizedBox(width: 28),
                        // Right Column (flex: 4): Executive Specs & Registration Form
                        Expanded(
                          flex: 4,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildTabletSidebarCard(instructorOptions, isRtl),
                              if (showRegistrationForm && !isAlreadyEnrolled) ...[
                                const SizedBox(height: 20),
                                _buildRegistrationFormCard(instructorOptions, isRtl),
                              ],
                              const SizedBox(height: 40),
                            ],
                          ),
                        ),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildVideoPreview(),
                        const SizedBox(height: 18),
                        _buildTitleAndRating(isRtl),
                        const SizedBox(height: 20),
                        _buildQuickSpecs(isRtl),
                        const SizedBox(height: 20),
                        _buildDescription(),
                        const SizedBox(height: 20),
                        _buildTabsHeader(),
                        const SizedBox(height: 18),
                        _buildActiveTabContent(),
                        const SizedBox(height: 20),
                        if (!isAlreadyEnrolled)
                          _buildToggleRegistrationButton(),
                        if (showRegistrationForm && !isAlreadyEnrolled) ...[
                          const SizedBox(height: 20),
                          _buildRegistrationFormCard(instructorOptions, isRtl),
                        ],
                        const SizedBox(height: 32),
                        _buildCourseReviewsSection(),
                        const SizedBox(height: 40),
                      ],
                    ),
            ),
          ),
        ),
        bottomNavigationBar: isTablet
            ? null
            : Container(
                padding: EdgeInsets.fromLTRB(20, 12, 20, 16 + MediaQuery.of(context).padding.bottom),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 16,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                child: _buildActionButton(isRtl),
              ),
      ),
    );
  }

  Widget _buildTabletSidebarCard(List<String> instructorOptions, bool isRtl) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: cardBorder, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isRtl ? "مشخصات دوره" : "Course Specifications",
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: textDark,
            ),
          ),
          const SizedBox(height: 16),
          _buildQuickSpecs(isRtl),
          const SizedBox(height: 20),
          const Divider(color: cardBorder, height: 1),
          const SizedBox(height: 20),
          _buildActionButton(isRtl),
        ],
      ),
    );
  }

  Widget _buildActionButton(bool isRtl) {
    return SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: brandPrimary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    if (isAlreadyEnrolled) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("You are actively enrolled in this course! 🎉"),
                          backgroundColor: Colors.green,
                        ),
                      );
                    } else {
                      setState(() => showRegistrationForm = true);
                    }
                  },
                  child: Text(
                    isAlreadyEnrolled
                        ? (isRtl ? "ورود به دوره و صنف 🎓" : "Continue Learning")
                        : (isRtl ? "ثبت‌نام در دوره" : "Enroll Now"),
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              );
  }

  Widget _buildVideoPreview() {
    return Stack(
                alignment: Alignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: AspectRatio(
                      aspectRatio: 16 / 9,
                      child: Image.network(
                        courseData!['thumbnail_url'] ??
                            'https://images.unsplash.com/photo-1611974789855-9c2a0a7236a3?auto=format&fit=crop&q=80&w=800',
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Container(color: cardBorder),
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.35),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                  ),
                  // دکمه دایره‌ای پخش ویدیو در مرکز
                  GestureDetector(
                    onTap: () {
                      final videoUrl = courseData!['preview_video_url'] ??
                          (lessonsList.isNotEmpty ? lessonsList[0]['video_url'] : null);
                      if (videoUrl != null && videoUrl.toString().isNotEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Playing Course Preview: $videoUrl"),
                            backgroundColor: brandPrimary,
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Course preview is ready! Enroll now to unlock all full HD lessons."),
                            backgroundColor: brandPrimary,
                          ),
                        );
                      }
                    },
                    child: Container(
                      width: 58,
                      height: 58,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.92),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 16,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.play_arrow_rounded,
                        color: brandPrimary,
                        size: 38,
                      ),
                    ),
                  ),
                ],
              );
  }

  Widget _buildTitleAndRating(bool isRtl) {
    return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      courseData!['title'] ?? 'UI/UX Design Mastery',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: textDark,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star_rounded, color: Colors.amber, size: 20),
                      const SizedBox(width: 4),
                      Text(
                        "(${averageRating.toStringAsFixed(1)})",
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: textGrey,
                        ),
                      ),
                    ],
                  ),
                ],
              );
  }

  Widget _buildQuickSpecs(bool isRtl) {
    return Column(children: [Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 12,
                          backgroundColor: brandPrimary.withOpacity(0.12),
                          backgroundImage: courseData!['instructor_image_url'] != null
                              ? NetworkImage(courseData!['instructor_image_url'])
                              : null,
                          child: courseData!['instructor_image_url'] == null
                              ? const Icon(Icons.person, size: 14, color: brandPrimary)
                              : null,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            courseData!['instructor_name'] ?? 'Safi Academy Faculty',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: textGrey,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        const Icon(Icons.access_time_rounded, size: 16, color: textGrey),
                        const SizedBox(width: 8),
                        Text(
                          "${courseData!['duration_weeks'] ?? 2}h 30min",
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: textGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        const Icon(Icons.people_alt_outlined, size: 16, color: textGrey),
                        const SizedBox(width: 8),
                        Text(
                          "${courseData!['enrolled_count'] ?? 150}+ Student's",
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: textGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        const Icon(Icons.signal_cellular_alt_rounded, size: 16, color: textGrey),
                        const SizedBox(width: 8),
                        Text(
                          courseData!['level'] ?? 'Advance',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: textGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),]);
  }

  Widget _buildDescription() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text(
                "Description",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  color: textDark,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                courseData!['description'] ??
                    "Conveniently build adaptive users with front-end human capital. Appropriately unleash team building technology for.",
                maxLines: isDescriptionExpanded ? null : 3,
                overflow: isDescriptionExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  color: textGrey,
                  height: 1.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
              GestureDetector(
                onTap: () => setState(() => isDescriptionExpanded = !isDescriptionExpanded),
                child: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    isDescriptionExpanded ? "Read Less" : "Read More",
                    style: const TextStyle(
                      color: brandPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),]);
  }

  Widget _buildTabsHeader() {
    return Row(
                children: [
                  _buildTabHeader(0, "Lesson"),
                  const SizedBox(width: 28),
                  _buildTabHeader(1, "Curriculum"),
                  const SizedBox(width: 28),
                  _buildTabHeader(2, "Mentor"),
                ],
              );
  }

  Widget _buildActiveTabContent() {
    if (selectedDetailTab == 0) return _buildLessonsTabContent();
    if (selectedDetailTab == 1) return _buildCurriculumTabContent();
    if (selectedDetailTab == 2) return _buildMentorTabContent();
    return const SizedBox.shrink();
  }

  Widget _buildToggleRegistrationButton() {
    return SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: showRegistrationForm ? cardBorder : brandPrimary,
                      foregroundColor: showRegistrationForm ? textDark : Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    onPressed: () => setState(() => showRegistrationForm = !showRegistrationForm),
                    child: Text(
                      showRegistrationForm ? context.l10n.closeRegistrationForm : context.l10n.reserveSeatAndClass,
                      style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12, letterSpacing: 0.8),
                    ),
                  ),
                );
  }

  Widget _buildRegistrationFormCard(List<String> instructorOptions, bool isRtl) {
    return Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: surfaceWhite,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: brandPrimary.withValues(alpha: 0.3),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: brandPrimary.withValues(alpha: 0.06),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.l10n.secureRegistrationTitle,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w900,
                              color: textDark,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            context.l10n.secureRegistrationSubtitle,
                            style: const TextStyle(
                              fontSize: 10,
                              color: textGrey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Full Name
                          Text(
                            context.l10n.fullNameField,
                            style: const TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w900,
                              color: textGrey,
                            ),
                          ),
                          const SizedBox(height: 6),
                          TextField(
                            controller: _fullNameController,
                            style: const TextStyle(
                              color: textDark,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                            decoration: _inputDecoration("John Doe"),
                          ),
                          const SizedBox(height: 14),

                          // Father's Name
                          Text(
                            context.l10n.fatherNameField,
                            style: const TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w900,
                              color: textGrey,
                            ),
                          ),
                          const SizedBox(height: 6),
                          TextField(
                            controller: _fatherNameController,
                            style: const TextStyle(
                              color: textDark,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                            decoration: _inputDecoration("Michael Doe"),
                          ),
                          const SizedBox(height: 14),

                          // Email
                          Text(
                            context.l10n.emailAddressField,
                            style: const TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w900,
                              color: textGrey,
                            ),
                          ),
                          const SizedBox(height: 6),
                          TextField(
                            controller: _emailController,
                            style: const TextStyle(
                              color: textDark,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                            decoration: _inputDecoration("you@example.com"),
                          ),
                          const SizedBox(height: 14),

                          // WhatsApp Number
                          Text(
                            context.l10n.whatsappNumberField,
                            style: const TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w900,
                              color: brandPrimary,
                            ),
                          ),
                          const SizedBox(height: 6),
                          TextField(
                            controller: _phoneController,
                            keyboardType: TextInputType.phone,
                            style: const TextStyle(
                              color: textDark,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                            decoration: _inputDecoration("+1 234 567 8900"),
                          ),
                          const SizedBox(height: 14),

                          // Preferred Instructor
                          Text(
                            context.l10n.preferredInstructor,
                            style: const TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w900,
                              color: textGrey,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              color: cardBorder,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                dropdownColor: surfaceWhite,
                                icon: const Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  color: brandPrimary,
                                ),
                                value:
                                    instructorOptions.contains(
                                      selectedInstructor,
                                    )
                                    ? selectedInstructor
                                    : instructorOptions[0],
                                isExpanded: true,
                                items: instructorOptions.map((inst) {
                                  return DropdownMenuItem(
                                    value: inst,
                                    child: Text(
                                      inst,
                                      style: const TextStyle(
                                        color: textDark,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (val) {
                                  if (val != null) {
                                    setState(() => selectedInstructor = val);
                                  }
                                },
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),

                          // Class Group Selection
                          Text(
                            context.l10n.selectClassSchedule,
                            style: const TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w900,
                              color: brandPrimary,
                            ),
                          ),
                          const SizedBox(height: 6),
                          classGroups.isNotEmpty
                              ? Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                  decoration: BoxDecoration(
                                    color: cardBorder,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      dropdownColor: surfaceWhite,
                                      icon: const Icon(
                                        Icons.keyboard_arrow_down_rounded,
                                        color: brandPrimary,
                                      ),
                                      value:
                                          classGroups.any(
                                            (g) =>
                                                g['id'].toString() ==
                                                selectedClassGroupId,
                                          )
                                          ? selectedClassGroupId
                                          : classGroups[0]['id'].toString(),
                                      isExpanded: true,
                                      items: classGroups.map((group) {
                                        return DropdownMenuItem(
                                          value: group['id'].toString(),
                                          child: Text(
                                            "${group['class_name']} | ⏰ ${group['class_time']} | 📅 ${group['class_days']}",
                                            style: const TextStyle(
                                              color: textDark,
                                              fontSize: 11,
                                              fontWeight: FontWeight.bold,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        );
                                      }).toList(),
                                      onChanged: (val) {
                                        if (val != null) {
                                          setState(
                                            () => selectedClassGroupId = val,
                                          );
                                        }
                                      },
                                    ),
                                  ),
                                )
                              : Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: cardSurface,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: brandPrimary.withValues(alpha: 0.3),
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Text(
                                    context.l10n.noActiveSchedule,
                                    style: const TextStyle(
                                      color: brandPrimary,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      height: 1.4,
                                    ),
                                  ),
                                ),
                          const SizedBox(height: 14),

                          // Notes
                          Text(
                            context.l10n.additionalNotesOptional,
                            style: const TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w900,
                              color: textGrey,
                            ),
                          ),
                          const SizedBox(height: 6),
                          TextField(
                            controller: _notesController,
                            maxLines: 3,
                            style: const TextStyle(
                              color: textDark,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                            decoration: _inputDecoration(
                              "Any specific questions...",
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Submit Registration Button (بدون شکستن متن و با طراحی حرفه‌ای)
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: brandPrimary,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                shadowColor: brandPrimary.withValues(alpha: 0.3),
                              ),
                              onPressed: isEnrolling
                                  ? null
                                  : _handleRegistrationSubmit,
                              child: isEnrolling
                                  ? const SizedBox(
                                      height: 18,
                                      width: 18,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2.5,
                                      ),
                                    )
                                  : Text(
                                      context.l10n.finalizeRegistration,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w900,
                                        fontSize: 12,
                                        letterSpacing: 0.8,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                            ),
                          ),
                        ],
                      ),
                    );
  }


  Widget _buildTabHeader(int index, String label) {
    final isSelected = selectedDetailTab == index;
    return GestureDetector(
      onTap: () => setState(() => selectedDetailTab = index),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.w900 : FontWeight.w600,
              color: isSelected ? brandPrimary : textGrey,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            height: 2.5,
            width: 28,
            decoration: BoxDecoration(
              color: isSelected ? brandPrimary : Colors.transparent,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLessonsTabContent() {
    if (lessonsList.isNotEmpty) {
      return Column(
        children: List.generate(lessonsList.length, (idx) {
          final l = lessonsList[idx];
          final title = l['title'] ?? 'Lesson ${idx + 1}';
          final duration = "${l['duration_minutes'] ?? 30}min";
          final isLocked = !isAlreadyEnrolled && idx > 0;
          return LessonNumberedTile(
            orderNumber: idx + 1,
            title: title,
            duration: duration,
            isLocked: isLocked,
            onTap: () {
              if (isLocked) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Enroll in this course to unlock all lessons! 🚀"),
                    backgroundColor: brandPrimary,
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Opening lesson: $title"),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            },
          );
        }),
      );
    }

    final defaultLessons = [
      {"title": "Introduction", "duration": "0h 30min"},
      {"title": "Getting Started", "duration": "1h 15min"},
      {"title": "Learn Figma & UI Principles", "duration": "2h 20min"},
      {"title": "Advanced Prototyping & Systems", "duration": "1h 45min"},
      {"title": "Real-world Project & Mentorship", "duration": "2h 00min"},
    ];

    return Column(
      children: List.generate(defaultLessons.length, (idx) {
        final l = defaultLessons[idx];
        final isLocked = !isAlreadyEnrolled && idx > 0;
        return LessonNumberedTile(
          orderNumber: idx + 1,
          title: l['title']!,
          duration: l['duration']!,
          isLocked: isLocked,
          onTap: () {
            if (isLocked) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Enroll in this course to unlock all lessons! 🚀"),
                  backgroundColor: brandPrimary,
                ),
              );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Opening lesson: ${l['title']}"),
                  backgroundColor: Colors.green,
                ),
              );
            }
          },
        );
      }),
    );
  }

  Widget _buildCurriculumTabContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (classGroups.isNotEmpty) ...[
          const Text(
            "Live Class Groups & Schedules",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w900,
              color: textDark,
            ),
          ),
          const SizedBox(height: 12),
          ...classGroups.map((group) {
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: cardBorder, width: 1.2),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: brandPrimary.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.calendar_today_rounded, color: brandPrimary, size: 20),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          group['class_name'] ?? 'Class Group',
                          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13, color: textDark),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "⏰ ${group['class_time'] ?? ''} | 📅 ${group['class_days'] ?? ''}",
                          style: const TextStyle(fontSize: 11, color: textGrey, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
        const SizedBox(height: 12),
        Row(
          children: [
            _buildDetailBadge(
              Icons.emoji_events_rounded,
              (courseData!['includes_certificate'] ?? true)
                  ? "Certified Course"
                  : "Certificate on request",
            ),
            const SizedBox(width: 10),
            _buildDetailBadge(
              Icons.language_rounded,
              courseData!['language'] ?? 'English / Farsi',
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMentorTabContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildInstructorCard(
          name: courseData!['instructor_name'] ?? 'Shaheen Safi',
          bio: courseData!['instructor_bio'] ?? 'Senior Academy Faculty & Market Specialist.',
          imageUrl: courseData!['instructor_image_url'],
        ),
        if (courseData!['instructor_2_name'] != null &&
            courseData!['instructor_2_name'].toString().isNotEmpty) ...[
          const SizedBox(height: 12),
          _buildInstructorCard(
            name: courseData!['instructor_2_name'],
            bio: courseData!['instructor_2_bio'] ?? 'Senior Co-Instructor.',
            imageUrl: courseData!['instructor_2_image_url'],
          ),
        ],
        const SizedBox(height: 24),
        _buildCourseReviewsSection(),
      ],
    );
  }

  Widget _buildCourseReviewsSection() {
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: cardBorder, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: brandPrimary.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.rate_review_rounded,
                      color: brandPrimary,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    isRtl ? "نظرات و امتیازات دانشجویان" : "Student Reviews",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w900,
                      color: textDark,
                    ),
                  ),
                ],
              ),
              InkWell(
                onTap: _showAddReviewSheet,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: brandPrimary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.add_comment_rounded, color: Colors.white, size: 14),
                      const SizedBox(width: 6),
                      Text(
                        isRtl ? "ثبت نظر" : "Write Review",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Rating summary banner
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cardSurface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: brandPrimary.withValues(alpha: 0.2)),
            ),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      courseReviews.isEmpty ? "5.0" : averageRating.toStringAsFixed(1),
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                        color: textDark,
                      ),
                    ),
                    Row(
                      children: List.generate(5, (i) {
                        return Icon(
                          i < averageRating.round() ? Icons.star_rounded : Icons.star_outline_rounded,
                          color: Colors.amber,
                          size: 16,
                        );
                      }),
                    ),
                  ],
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Text(
                    isRtl
                        ? "${courseReviews.length} نظر ثبت‌شده از دانشجویان فارغ‌التحصیل و حاضر آکادمی صفی"
                        : "${courseReviews.length} verified reviews from Safi Academy students",
                    style: const TextStyle(
                      fontSize: 11,
                      color: textGrey,
                      fontWeight: FontWeight.w600,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Reviews List or Empty State
          if (courseReviews.isEmpty)
            Container(
              padding: const EdgeInsets.all(24),
              alignment: Alignment.center,
              child: Column(
                children: [
                  Icon(
                    Icons.chat_bubble_outline_rounded,
                    size: 40,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    isRtl
                        ? "هنوز نظری برای این دوره ثبت نشده است."
                        : "No reviews for this course yet.",
                    style: const TextStyle(
                      color: textGrey,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isRtl
                        ? "اولین دانشجویی باشید که تجربه خود را به اشتراک می‌گذارد!"
                        : "Be the first student to share your experience!",
                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: courseReviews.length,
              separatorBuilder: (_, _) => const Divider(height: 24),
              itemBuilder: (context, index) {
                final r = courseReviews[index];
                final rating = (r['rating'] as num?)?.toInt() ?? 5;
                final comment = r['comment_text'] ?? '';
                final profile = r['profile'] as Map<String, dynamic>?;
                final name = profile != null
                    ? "${profile['first_name'] ?? ''} ${profile['last_name'] ?? ''}".trim()
                    : (isRtl ? "دانشجوی آکادمی" : "Academy Student");
                final avatarUrl = profile?['avatar_url'] as String?;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 16,
                          backgroundColor: brandPrimary.withValues(alpha: 0.15),
                          backgroundImage:
                              avatarUrl != null && avatarUrl.isNotEmpty ? NetworkImage(avatarUrl) : null,
                          child: avatarUrl == null || avatarUrl.isEmpty
                              ? const Icon(Icons.person_rounded, size: 16, color: brandPrimary)
                              : null,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name.isEmpty ? (isRtl ? "دانشجوی آکادمی" : "Student") : name,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w900,
                                  color: textDark,
                                ),
                              ),
                              Row(
                                children: List.generate(5, (s) {
                                  return Icon(
                                    s < rating ? Icons.star_rounded : Icons.star_outline_rounded,
                                    color: Colors.amber,
                                    size: 13,
                                  );
                                }),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    if (comment.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Text(
                          comment,
                          style: const TextStyle(
                            fontSize: 11,
                            color: textDark,
                            height: 1.45,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildDetailBadge(IconData icon, String text) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: surfaceWhite,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: cardBorder, width: 1.5),
        ),
        child: Row(
          children: [
            Icon(icon, color: brandPrimary, size: 18),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  color: textDark,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInstructorCard({
    required String name,
    required String bio,
    String? imageUrl,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cardBorder, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: cardSurface,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: imageUrl != null && imageUrl.isNotEmpty
                  ? Image.network(
                      imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) =>
                          const Icon(Icons.person, color: brandPrimary),
                    )
                  : const Icon(Icons.person, color: brandPrimary),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: textDark,
                    fontWeight: FontWeight.w900,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  bio,
                  style: const TextStyle(
                    color: textGrey,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: textGrey, fontSize: 11),
      filled: true,
      fillColor: cardBorder.withValues(alpha: 0.6),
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
    );
  }
}

// ============================================================================
// ویجت کاستوم لودینگ آکادمی
// ============================================================================

class AcademyLoadingOverlay extends StatelessWidget {
  final bool isLoading;
  final String message;
  final Widget child;

  const AcademyLoadingOverlay({
    super.key,
    required this.isLoading,
    required this.child,
    this.message = "LOADING...",
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (isLoading)
          Container(
            color: Colors.white.withValues(alpha: 0.95),
            alignment: Alignment.center,
            child: _AcademyThinkingLoadingAnimation(message: message),
          ),
      ],
    );
  }
}

class _AcademyThinkingLoadingAnimation extends StatefulWidget {
  final String message;
  const _AcademyThinkingLoadingAnimation({required this.message});

  @override
  State<_AcademyThinkingLoadingAnimation> createState() =>
      _AcademyThinkingLoadingAnimationState();
}

class _AcademyThinkingLoadingAnimationState
    extends State<_AcademyThinkingLoadingAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            RotationTransition(
              turns: _controller,
              child: Container(
                width: 130,
                height: 130,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: SweepGradient(
                    colors: [
                      const Color(0xFF6366F1).withValues(alpha: 0.0),
                      const Color(0xFF6366F1).withValues(alpha: 0.8),
                      const Color(0xFF6366F1),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              width: 110,
              height: 110,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: const Color(0xFF161F36),
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFF6366F1).withValues(alpha: 0.25),
                  width: 2,
                ),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Icon(
                    Icons.girl_rounded,
                    size: 54,
                    color: Color(0xFF6366F1),
                  ),
                  Positioned(
                    bottom: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.12),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.menu_book_rounded,
                        size: 14,
                        color: Color(0xFF6366F1),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          widget.message,
          style: const TextStyle(
            color: Color(0xFF111827),
            fontSize: 11,
            fontWeight: FontWeight.w900,
            letterSpacing: 2,
            decoration: TextDecoration.none,
          ),
        ),
      ],
    );
  }
}
