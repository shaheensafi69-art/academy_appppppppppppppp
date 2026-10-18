import 'dart:io';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/services/cloudflare_storage_service.dart';
import '../../../core/services/media_processing_service.dart';
import '../../../core/utils/app_media_picker.dart';
import '../../../core/utils/text_direction_helper.dart';

class CreatePostScreen extends StatefulWidget {
  final VoidCallback? onPostSuccess;
  final VoidCallback? onCancel;
  const CreatePostScreen({super.key, this.onPostSuccess, this.onCancel});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final supabase = Supabase.instance.client;
  bool isLoadingProfile = true;
  bool isPosting = false;
  File? _selectedImageFile;
  Map<String, dynamic>? userProfile;
  String userName = "";
  String userAvatar = "";
  String userRole = "Student";

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  final TextEditingController _tagsController = TextEditingController();

  bool? _manualRtlOverride;

  bool get _isTitleRtl {
    if (_manualRtlOverride != null) return _manualRtlOverride!;
    return TextDirectionHelper.isRtl(_titleController.text);
  }

  bool get _isContentRtl {
    if (_manualRtlOverride != null) return _manualRtlOverride!;
    return TextDirectionHelper.isRtl(_contentController.text);
  }

  String selectedMood = "🚀 Excited";
  final List<String> moods = [
    "🚀 Excited",
    "🌟 Explore",
    "💡 Learning",
    "📊 Analysis",
    "🔥 Motivated",
    "📢 Announcement"
  ];

  // Modern Coursee / Safi Academy Design System Palette
  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color bgLight = Color(0xFFF8F9FE);
  static const Color surfaceWhite = Colors.white;
  static const Color textDark = Color(0xFF0F172A);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color emeraldGreen = Color(0xFF10B981);

  @override
  void initState() {
    super.initState();
    _fetchCurrentUserProfile();
    _titleController.addListener(() => setState(() {}));
    _contentController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _tagsController.dispose();
    super.dispose();
  }

  Future<void> _fetchCurrentUserProfile() async {
    try {
      final user = supabase.auth.currentUser;
      if (user != null) {
        final profile = await supabase
            .from('profiles')
            .select('full_name, first_name, last_name, avatar_url, role')
            .eq('id', user.id)
            .maybeSingle();

        if (profile != null && mounted) {
          setState(() {
            userProfile = profile;
            userName = profile['full_name'] ??
                '${profile['first_name'] ?? ''} ${profile['last_name'] ?? ''}'
                    .trim();
            userAvatar = profile['avatar_url'] ?? '';
            userRole = profile['role'] ?? 'Student';
            isLoadingProfile = false;
          });
          return;
        }
      }
      if (mounted) setState(() => isLoadingProfile = false);
    } catch (e) {
      if (mounted) setState(() => isLoadingProfile = false);
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    final file = await AppMediaPicker.instance.pickImage(source: source);
    if (file != null && mounted) {
      setState(() {
        _selectedImageFile = file;
      });
    }
  }

  Future<void> _publishPost() async {
    final title = _titleController.text.trim();
    final content = _contentController.text.trim();

    if (title.isEmpty || content.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill in both title and content fields."),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    setState(() => isPosting = true);
    try {
      final user = supabase.auth.currentUser;
      if (user == null) return;

      String? uploadedImageUrl;
      if (_selectedImageFile != null) {
        final compressedImage = await MediaProcessingService.instance
            .compressFeedImage(_selectedImageFile!);

        final fileName = "post_${DateTime.now().millisecondsSinceEpoch}.jpg";
        uploadedImageUrl = await CloudflareStorageService.instance.upload(
          bucket: "safiacademy-media",
          path: "feed/$fileName",
          file: compressedImage,
          contentType: "image/jpeg",
        );
      }

      Map<String, dynamic> insertData = {
        'student_id': user.id,
        'title': "[$selectedMood] $title",
        'content': content,
        'created_at': DateTime.now().toIso8601String(),
      };
      if (uploadedImageUrl != null) insertData['image_url'] = uploadedImageUrl;

      await supabase.from("discussion_posts").insert(insertData);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Post published successfully! 🎉"),
            backgroundColor: emeraldGreen,
            behavior: SnackBarBehavior.floating,
          ),
        );

        _titleController.clear();
        _contentController.clear();
        setState(() => _selectedImageFile = null);

        if (widget.onPostSuccess != null) {
          widget.onPostSuccess!();
        } else if (Navigator.canPop(context)) {
          Navigator.pop(context, true);
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Failed to publish post: $e"),
            backgroundColor: Colors.redAccent,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => isPosting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    String authorName = "Academy Member";
    String roleLabel = "Public Post 🌍";
    Color roleColor = brandPrimary;

    if (userProfile != null) {
      authorName =
          "${userProfile!['first_name'] ?? ''} ${userProfile!['last_name'] ?? ''}"
              .trim();
      if (userProfile!['role'] == 'teacher') {
        roleLabel = "Instructor Post 🎓";
        roleColor = const Color(0xFF3B82F6);
      } else if (userProfile!['role'] == 'admin' ||
          userProfile!['role'] == 'super_admin') {
        roleLabel = "Admin Announcement 🛡️";
        roleColor = const Color(0xFFEF4444);
      } else {
        roleLabel = "Student Post 🌍";
      }
    }
    String avatarUrl = userProfile?['avatar_url'] ?? '';

    return PopScope(
      canPop: widget.onCancel == null && Navigator.canPop(context),
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        if (widget.onCancel != null) {
          widget.onCancel!();
        } else if (Navigator.canPop(context)) {
          Navigator.pop(context);
        }
      },
      child: AcademyLoadingOverlay(
        isLoading: isPosting,
        message: "PUBLISHING POST...",
        child: Scaffold(
          backgroundColor: bgLight,
          appBar: AppBar(
            backgroundColor: surfaceWhite,
            elevation: 0,
            scrolledUnderElevation: 0,
            leading: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 18,
                color: textDark,
              ),
              tooltip: "Back",
              onPressed: () {
                if (widget.onCancel != null) {
                  widget.onCancel!();
                } else if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                }
              },
            ),
            iconTheme: const IconThemeData(color: textDark),
            title: const Text(
              "Create New Post ✍️",
              style: TextStyle(
                color: textDark,
                fontWeight: FontWeight.w900,
                fontSize: 17,
                letterSpacing: -0.3,
              ),
            ),
            centerTitle: true,
            actions: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: brandPrimary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                  ),
                  onPressed: isPosting ? null : _publishPost,
                  child: const Text(
                    "Publish",
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 12.5,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
              ),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Container(color: cardBorder, height: 1),
            ),
          ),
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 750),
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(16),
                        physics: const BouncingScrollPhysics(),
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: surfaceWhite,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: cardBorder, width: 1.5),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.02),
                                blurRadius: 16,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // پروفایل کاربر
                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 24,
                                    backgroundColor: bgLight,
                                    backgroundImage: avatarUrl.isNotEmpty
                                        ? NetworkImage(avatarUrl)
                                        : null,
                                    child: avatarUrl.isEmpty
                                        ? Text(
                                            authorName.isNotEmpty
                                                ? authorName[0].toUpperCase()
                                                : 'U',
                                            style: const TextStyle(
                                              color: brandPrimary,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                            ),
                                          )
                                        : null,
                                  ),
                                  const SizedBox(width: 14),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        authorName,
                                        style: const TextStyle(
                                          color: textDark,
                                          fontWeight: FontWeight.w900,
                                          fontSize: 15,
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 3,
                                        ),
                                        decoration: BoxDecoration(
                                          color: roleColor.withValues(alpha: 0.1),
                                          borderRadius: BorderRadius.circular(6),
                                          border: Border.all(
                                            color: roleColor.withValues(alpha: 0.25),
                                          ),
                                        ),
                                        child: Text(
                                          roleLabel,
                                          style: TextStyle(
                                            color: roleColor,
                                            fontSize: 9.5,
                                            fontWeight: FontWeight.w900,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),

                              // انتخاب Vibe / Topic
                              const Text(
                                "SELECT VIBE / TOPIC",
                                style: TextStyle(
                                  color: textGrey,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 1.2,
                                ),
                              ),
                              const SizedBox(height: 10),
                              SizedBox(
                                height: 42,
                                child: ListView.separated(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: moods.length,
                                  separatorBuilder: (_, _) =>
                                      const SizedBox(width: 8),
                                  itemBuilder: (context, index) {
                                    final m = moods[index];
                                    bool isSelected = selectedMood == m;
                                    return ChoiceChip(
                                      label: Text(
                                        m,
                                        style: TextStyle(
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w800,
                                          color: isSelected
                                              ? Colors.white
                                              : textDark,
                                        ),
                                      ),
                                      selected: isSelected,
                                      selectedColor: brandPrimary,
                                      backgroundColor: bgLight,
                                      onSelected: (selected) =>
                                          setState(() => selectedMood = m),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      side: BorderSide(
                                        color: isSelected
                                            ? brandPrimary
                                            : cardBorder,
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 6,
                                      ),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(height: 20),

                              // فیلد عنوان
                              TextField(
                                controller: _titleController,
                                cursorColor: brandPrimary,
                                textDirection: _isTitleRtl
                                    ? TextDirection.rtl
                                    : TextDirection.ltr,
                                textAlign: _isTitleRtl
                                    ? TextAlign.right
                                    : TextAlign.left,
                                style: const TextStyle(
                                  color: textDark,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w900,
                                ),
                                decoration: InputDecoration(
                                  hintText: _isTitleRtl
                                      ? "عنوان جذاب برای پست خود بنویسید..."
                                      : "Give your post a catching title...",
                                  hintStyle: const TextStyle(
                                    color: textGrey,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  border: InputBorder.none,
                                  isDense: true,
                                ),
                              ),
                              const Divider(
                                color: cardBorder,
                                height: 28,
                                thickness: 1.2,
                              ),

                              // فیلد متن اصلی
                              TextField(
                                controller: _contentController,
                                cursorColor: brandPrimary,
                                maxLines: null,
                                minLines: 6,
                                textDirection: _isContentRtl
                                    ? TextDirection.rtl
                                    : TextDirection.ltr,
                                textAlign: _isContentRtl
                                    ? TextAlign.right
                                    : TextAlign.left,
                                style: const TextStyle(
                                  color: textDark,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  height: 1.6,
                                ),
                                decoration: InputDecoration(
                                  hintText: _isContentRtl
                                      ? "در چه فکری هستید؟ تحلیل‌ها، ایده‌ها یا سوالات خود را بنویسید..."
                                      : "What's on your mind? Share trading setups, ideas, or questions with the academy...",
                                  hintStyle: const TextStyle(
                                    color: textGrey,
                                    fontSize: 13.5,
                                    height: 1.6,
                                  ),
                                  border: InputBorder.none,
                                ),
                              ),
                              const SizedBox(height: 20),

                              // پیش‌نمایش تصویر انتخاب شده
                              if (_selectedImageFile != null) ...[
                                Stack(
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(18),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withValues(alpha: 0.08),
                                            blurRadius: 15,
                                            offset: const Offset(0, 6),
                                          ),
                                        ],
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(18),
                                        child: Image.file(
                                          _selectedImageFile!,
                                          height: 240,
                                          width: double.infinity,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      top: 10,
                                      right: 10,
                                      child: GestureDetector(
                                        onTap: () => setState(
                                          () => _selectedImageFile = null,
                                        ),
                                        child: Container(
                                          padding: const EdgeInsets.all(7),
                                          decoration: BoxDecoration(
                                            color: Colors.black.withValues(alpha: 0.75),
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(
                                            Icons.close_rounded,
                                            color: Colors.white,
                                            size: 16,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 20),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),

                    // نوار ابزار پایین برای عکس و تگ
                    Container(
                      padding: EdgeInsets.only(
                        left: 20,
                        right: 20,
                        top: 12,
                        bottom: 14 + MediaQuery.of(context).padding.bottom,
                      ),
                      decoration: const BoxDecoration(
                        color: surfaceWhite,
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(22)),
                        border: Border(
                          top: BorderSide(color: cardBorder, width: 1.2),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            onTap: () => _pickImage(ImageSource.gallery),
                            borderRadius: BorderRadius.circular(14),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 9,
                              ),
                              decoration: BoxDecoration(
                                color: brandPrimary.withValues(alpha: 0.08),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: brandPrimary.withValues(alpha: 0.25),
                                  width: 1.2,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.add_photo_alternate_rounded,
                                    color: brandPrimary,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    _selectedImageFile != null
                                        ? "Change Image"
                                        : "Add Image",
                                    style: const TextStyle(
                                      color: brandPrimary,
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: Container(
                                  padding: const EdgeInsets.all(7),
                                  decoration: BoxDecoration(
                                    color: (_manualRtlOverride ?? _isContentRtl)
                                        ? brandPrimary.withValues(alpha: 0.15)
                                        : const Color(0xFFEFF6FF),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Icon(
                                    (_manualRtlOverride ?? _isContentRtl)
                                        ? Icons.format_textdirection_r_to_l_rounded
                                        : Icons.format_textdirection_l_to_r_rounded,
                                    color: (_manualRtlOverride ?? _isContentRtl)
                                        ? brandPrimary
                                        : const Color(0xFF3B82F6),
                                    size: 19,
                                  ),
                                ),
                                onPressed: () {
                                  setState(() {
                                    final current =
                                        _manualRtlOverride ?? _isContentRtl;
                                    _manualRtlOverride = !current;
                                  });
                                },
                                tooltip: "Text Direction",
                              ),
                              IconButton(
                                icon: Container(
                                  padding: const EdgeInsets.all(7),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFEFF6FF),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Icon(
                                    Icons.tag_rounded,
                                    color: Color(0xFF3B82F6),
                                    size: 19,
                                  ),
                                ),
                                onPressed: () {
                                  if (!_contentController.text
                                      .contains("#SafiAcademy")) {
                                    _contentController.text +=
                                        " #SafiAcademy #Education ";
                                  }
                                },
                                tooltip: "Add Tags",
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
      ),
    );
  }
}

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
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircularProgressIndicator(
                  color: Color(0xFF6C5CE7),
                  strokeWidth: 3,
                ),
                const SizedBox(height: 18),
                Text(
                  message,
                  style: const TextStyle(
                    color: Color(0xFF0F172A),
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2,
                    decoration: TextDecoration.none,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}