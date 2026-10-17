import 'dart:io';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/services/app_translations.dart';
import '../../../core/services/cloudflare_storage_service.dart';
import '../../../core/services/language_service.dart';
import '../../../core/utils/app_media_picker.dart';

class InstructorApplicationScreen extends StatefulWidget {
  final VoidCallback? onBack;
  const InstructorApplicationScreen({super.key, this.onBack});

  @override
  State<InstructorApplicationScreen> createState() =>
      _InstructorApplicationScreenState();
}

class _InstructorApplicationScreenState
    extends State<InstructorApplicationScreen> {
  final supabase = Supabase.instance.client;
  final _formKey = GlobalKey<FormState>();

  bool _isLoading = true;
  bool _isSubmitting = false;
  Map<String, dynamic>? _existingApplication;

  // Controllers
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _countryController = TextEditingController();
  final _categoryController = TextEditingController(text: 'Trading');
  final _courseTitleController = TextEditingController();
  final _courseDescController = TextEditingController();
  final _experienceController = TextEditingController(text: '3+ Years');
  final _formatController = TextEditingController(text: 'Live Online Cohort');
  final _bioController = TextEditingController();
  final _achievementsController = TextEditingController();
  final _portfolioController = TextEditingController();
  final _videoUrlController = TextEditingController();

  File? _resumeFile;
  String? _uploadedResumeUrl;

  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color surfaceWhite = Color(0xFFF8F9FE);
  static const Color textDark = Color(0xFF1E293B);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);

  final List<String> categories = [
    'Trading & Financial Markets',
    'Programming & Software Dev',
    'AI & Data Science',
    'UI/UX & Graphic Design',
    'Cybersecurity & Networks',
    'Business & Digital Marketing',
  ];

  final List<String> experienceLevels = [
    '1 - 2 Years',
    '3 - 5 Years',
    '5 - 10 Years',
    '10+ Years (Senior Faculty)',
  ];

  @override
  void initState() {
    super.initState();
    _checkExistingApplication();
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _countryController.dispose();
    _categoryController.dispose();
    _courseTitleController.dispose();
    _courseDescController.dispose();
    _experienceController.dispose();
    _formatController.dispose();
    _bioController.dispose();
    _achievementsController.dispose();
    _portfolioController.dispose();
    _videoUrlController.dispose();
    super.dispose();
  }

  Future<void> _checkExistingApplication() async {
    setState(() => _isLoading = true);
    try {
      final user = supabase.auth.currentUser;
      if (user == null) {
        if (mounted) setState(() => _isLoading = false);
        return;
      }

      // 1. Fetch user profile for default info
      final profile = await supabase
          .from('profiles')
          .select('first_name, last_name, email, phone, country')
          .eq('id', user.id)
          .maybeSingle();

      if (profile != null) {
        _firstNameController.text = profile['first_name'] ?? '';
        _lastNameController.text = profile['last_name'] ?? '';
        _emailController.text = profile['email'] ?? user.email ?? '';
        _phoneController.text = profile['phone'] ?? '';
        _countryController.text = profile['country'] ?? '';
      }

      // 2. Check if user already submitted application
      final appRes = await supabase
          .from('instructor_applications')
          .select('*')
          .eq('user_id', user.id)
          .order('created_at', ascending: false)
          .limit(1)
          .maybeSingle();

      if (mounted) {
        setState(() {
          _existingApplication = appRes;
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint("Application check error: $e");
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _pickResumeFile() async {
    final file = await AppMediaPicker.instance.pickImage();
    if (file != null && mounted) {
      setState(() => _resumeFile = file);
    }
  }

  Future<void> _submitApplication() async {
    if (!_formKey.currentState!.validate()) return;

    final user = supabase.auth.currentUser;
    if (user == null) return;

    setState(() => _isSubmitting = true);

    try {
      // 1. Upload resume/credentials to Cloudflare R2 if picked
      if (_resumeFile != null) {
        final fileName =
            "cv_${user.id}_${DateTime.now().millisecondsSinceEpoch}.jpg";
        _uploadedResumeUrl = await CloudflareStorageService.instance.upload(
          bucket: "safiacademy-media",
          path: "applications/$fileName",
          file: _resumeFile!,
          contentType: "image/jpeg",
        );
      }

      final insertData = {
        'user_id': user.id,
        'first_name': _firstNameController.text.trim(),
        'last_name': _lastNameController.text.trim(),
        'email': _emailController.text.trim(),
        'phone': _phoneController.text.trim(),
        'country': _countryController.text.trim(),
        'category': _categoryController.text.trim(),
        'course_title': _courseTitleController.text.trim(),
        'course_description': _courseDescController.text.trim(),
        'experience_level': _experienceController.text.trim(),
        'teaching_format': _formatController.text.trim(),
        'bio': _bioController.text.trim(),
        'achievements': _achievementsController.text.trim(),
        'portfolio_url': _portfolioController.text.trim(),
        'sample_video_url': _videoUrlController.text.trim(),
        'resume_url': _uploadedResumeUrl,
        'status': 'pending',
      };

      await supabase.from('instructor_applications').insert(insertData);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.isRtl
                  ? "درخواست تدریس با موفقیت ثبت شد و در حال بررسی است! 🎉"
                  : "Instructor application submitted successfully! 🎉",
            ),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
        _checkExistingApplication();
      }
    } catch (e) {
      debugPrint("Error submitting instructor application: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Submission error: $e"),
            backgroundColor: Colors.redAccent,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  void _handleBack() {
    if (widget.onBack != null) {
      widget.onBack!();
    } else if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: surfaceWhite,
      appBar: AppBar(
        backgroundColor: surfaceWhite,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: textDark,
            size: 20,
          ),
          onPressed: _handleBack,
        ),
        title: Text(
          AppTranslations.t(context, 'teachWithUs'),
          style: const TextStyle(
            color: textDark,
            fontSize: 17,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: brandPrimary,
                strokeWidth: 2.5,
              ),
            )
          : SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                physics: const BouncingScrollPhysics(),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 750),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // هدر معرفی هیئت علمی (Faculty Banner)
                        _buildHeroBanner(),
                        const SizedBox(height: 20),

                        // اگر قبلاً ثبت نام کرده باشد، وضعیت را نمایش بده
                        if (_existingApplication != null) ...[
                          _buildStatusCard(_existingApplication!),
                          const SizedBox(height: 20),
                        ],

                        // فرم ثبت نام جدید
                        _buildApplicationForm(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
    );
  }

  Widget _buildHeroBanner() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6C5CE7), Color(0xFF5A49E0)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6C5CE7).withOpacity(0.3),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.co_present_rounded,
                  color: Colors.white,
                  size: 26,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  AppTranslations.t(context, 'instructorApplicationTitle'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            AppTranslations.t(context, 'instructorApplicationSubtitle'),
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 12.5,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          // ۴ مزیت کلیدی پیوستن به هیئت علمی
          Wrap(
            spacing: 12,
            runSpacing: 8,
            children: [
              _buildBenefitChip("💰 70% Revenue Share"),
              _buildBenefitChip("🌍 Global Live Audience"),
              _buildBenefitChip("🎓 Automated LMS Tools"),
              _buildBenefitChip("⚡ Fast Payouts"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBenefitChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.18),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildStatusCard(Map<String, dynamic> app) {
    final status = (app['status'] ?? 'pending').toString().toLowerCase();
    Color statusColor;
    String statusTitle;
    String statusDesc;
    IconData statusIcon;

    if (status == 'approved') {
      statusColor = Colors.green;
      statusTitle = "Application Approved! 🎓";
      statusDesc =
          "Congratulations! You are now part of Safi Academy faculty. Check your teacher portal.";
      statusIcon = Icons.check_circle_rounded;
    } else if (status == 'rejected') {
      statusColor = Colors.redAccent;
      statusTitle = "Application Status: Update Needed";
      statusDesc = app['admin_notes'] ??
          "Your application requires additional credentials. You may update and resubmit below.";
      statusIcon = Icons.info_outline_rounded;
    } else {
      statusColor = Colors.amber;
      statusTitle = "Application Under Review ⏳";
      statusDesc =
          "Our academic admissions board is currently reviewing your syllabus and profile (48-72h).";
      statusIcon = Icons.hourglass_top_rounded;
    }

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: statusColor.withOpacity(0.5), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: statusColor.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(statusIcon, color: statusColor, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  statusTitle,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  statusDesc,
                  style: const TextStyle(
                    color: textGrey,
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
                if (app['course_title'] != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    "Course: ${app['course_title']}",
                    style: const TextStyle(
                      color: textDark,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildApplicationForm() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: cardSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: cardBorder, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Faculty Candidacy Form",
              style: TextStyle(
                color: textDark,
                fontSize: 16,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              "Please fill in your academic credentials and proposed course details.",
              style: TextStyle(color: textGrey, fontSize: 12),
            ),
            const SizedBox(height: 20),

            // 1. نام و نام خانوادگی
            Row(
              children: [
                Expanded(
                  child: _buildTextField(
                    label: "First Name",
                    controller: _firstNameController,
                    hint: "e.g. Shaheen",
                    required: true,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildTextField(
                    label: "Last Name",
                    controller: _lastNameController,
                    hint: "e.g. Safi",
                    required: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // 2. ایمیل و شماره تماس
            Row(
              children: [
                Expanded(
                  child: _buildTextField(
                    label: "Email Address",
                    controller: _emailController,
                    hint: "mentor@safiacademy.org",
                    keyboardType: TextInputType.emailAddress,
                    required: true,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildTextField(
                    label: "Phone / WhatsApp",
                    controller: _phoneController,
                    hint: "+93 ...",
                    keyboardType: TextInputType.phone,
                    required: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // 3. کشور
            _buildTextField(
              label: "Country of Residence",
              controller: _countryController,
              hint: "e.g. Afghanistan, Turkey, Germany...",
              required: true,
            ),
            const SizedBox(height: 18),

            const Divider(color: cardBorder, height: 1),
            const SizedBox(height: 18),

            // 4. انتخاب دسته‌بندی موضوعی
            const Text(
              "Primary Subject Category",
              style: TextStyle(
                color: textDark,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: categories.contains(_categoryController.text)
                  ? _categoryController.text
                  : categories.first,
              decoration: _inputDecoration("Select Subject"),
              items: categories
                  .map(
                    (c) => DropdownMenuItem(
                      value: c,
                      child: Text(
                        c,
                        style: const TextStyle(
                          fontSize: 13,
                          color: textDark,
                        ),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (val) {
                if (val != null) {
                  setState(() => _categoryController.text = val);
                }
              },
            ),
            const SizedBox(height: 14),

            // 5. سابقه تدریس
            const Text(
              "Teaching Experience",
              style: TextStyle(
                color: textDark,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: experienceLevels.contains(_experienceController.text)
                  ? _experienceController.text
                  : experienceLevels[1],
              decoration: _inputDecoration("Select Experience"),
              items: experienceLevels
                  .map(
                    (lvl) => DropdownMenuItem(
                      value: lvl,
                      child: Text(
                        lvl,
                        style: const TextStyle(
                          fontSize: 13,
                          color: textDark,
                        ),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (val) {
                if (val != null) {
                  setState(() => _experienceController.text = val);
                }
              },
            ),
            const SizedBox(height: 14),

            // 6. عنوان دوره پیشنهادی
            _buildTextField(
              label: "Proposed Course Title",
              controller: _courseTitleController,
              hint: "e.g. Master Class in Price Action & Smart Money",
              required: true,
            ),
            const SizedBox(height: 14),

            // 7. سرفصل و توضیحات دوره
            _buildTextField(
              label: "Course Description & Syllabus Outline",
              controller: _courseDescController,
              hint: "Briefly explain the topics, chapters, and student outcomes...",
              maxLines: 4,
              required: true,
            ),
            const SizedBox(height: 14),

            // 8. بیوگرافی و رزومه
            _buildTextField(
              label: "Professional Bio & Academic Qualifications",
              controller: _bioController,
              hint: "Your background, certifications, and trading/coding track record...",
              maxLines: 3,
            ),
            const SizedBox(height: 14),

            // 9. لینک ویدیوی نمونه تدریس
            _buildTextField(
              label: "Demonstration Lecture / Portfolio URL",
              controller: _videoUrlController,
              hint: "https://youtube.com/... or Google Drive link",
            ),
            const SizedBox(height: 18),

            // دکمه آپلود مدرک یا رزومه به Cloudflare R2
            InkWell(
              onTap: _pickResumeFile,
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: cardBorder.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: _resumeFile != null ? brandPrimary : cardBorder,
                    width: 1.5,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      _resumeFile != null
                          ? Icons.check_circle_rounded
                          : Icons.upload_file_rounded,
                      color: _resumeFile != null ? brandPrimary : textGrey,
                      size: 24,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _resumeFile != null
                                ? "Resume File Attached"
                                : "Attach Resume / Credentials (Optional)",
                            style: const TextStyle(
                              color: textDark,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _resumeFile != null
                                ? _resumeFile!.path.split('/').last
                                : "Upload photo/document to Cloudflare R2",
                            style: const TextStyle(
                              color: textGrey,
                              fontSize: 11,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // دکمه ارسال درخواست
            SizedBox(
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
                onPressed: _isSubmitting ? null : _submitApplication,
                child: _isSubmitting
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2.5,
                        ),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.send_rounded, size: 18),
                          const SizedBox(width: 8),
                          Text(
                            AppTranslations.t(context, 'submitApplication'),
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    String? hint,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    bool required = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: textDark,
            fontSize: 12.5,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          style: const TextStyle(color: textDark, fontSize: 13),
          decoration: _inputDecoration(hint ?? ""),
          validator: required
              ? (val) {
                  if (val == null || val.trim().isEmpty) {
                    return "This field is required";
                  }
                  return null;
                }
              : null,
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: textGrey, fontSize: 12),
      filled: true,
      fillColor: cardBorder.withOpacity(0.4),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
    );
  }
}
