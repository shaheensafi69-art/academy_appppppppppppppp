import 'dart:io';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/services/cloudflare_storage_service.dart';
import '../../../core/services/language_service.dart';
import '../../../core/services/media_processing_service.dart';
import '../../../core/utils/app_media_picker.dart';

class CreateStoryScreen extends StatefulWidget {
  const CreateStoryScreen({super.key});

  @override
  State<CreateStoryScreen> createState() => _CreateStoryScreenState();
}

class _CreateStoryScreenState extends State<CreateStoryScreen> {
  final supabase = Supabase.instance.client;
  final TextEditingController _mediaUrlController = TextEditingController();
  final TextEditingController _captionController = TextEditingController();

  String mediaType = 'image';
  bool isUploadingFile = false;
  bool isPublishing = false;

  final List<String> backgroundOptions = [
    "https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=800&q=80",
    "https://images.unsplash.com/photo-1579546929518-9e396f3cc809?w=800&q=80",
    "https://images.unsplash.com/photo-1557683316-973673baf926?w=800&q=80",
    "https://images.unsplash.com/photo-1531482615713-2afd69097998?w=800&q=80",
    "https://images.unsplash.com/photo-1524178232363-1fb2b075b655?w=800&q=80",
  ];

  // Modern Coursee / Safi Academy Design System Palette
  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color bgLight = Color(0xFFF8F9FE);
  static const Color surfaceWhite = Colors.white;
  static const Color textDark = Color(0xFF0F172A);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);
  static const Color emeraldGreen = Color(0xFF10B981);
  static const Color dangerRed = Color(0xFFEF4444);

  @override
  void dispose() {
    _mediaUrlController.dispose();
    _captionController.dispose();
    super.dispose();
  }

  Future<void> _pickAndUploadMedia() async {
    final File? file;
    if (mediaType == 'image') {
      file = await AppMediaPicker.instance.pickImage();
    } else {
      file = await AppMediaPicker.instance.pickVideo();
    }

    if (file == null) return;
    final pickedPath = file.path;

    if (pickedPath.isNotEmpty) {
      setState(() => isUploadingFile = true);
      try {
        File processedFile;
        if (mediaType == 'video') {
          processedFile = await MediaProcessingService.instance
              .compressVideo(pickedPath);
        } else {
          processedFile = await MediaProcessingService.instance
              .compressFeedImage(File(pickedPath));
        }

        final bytes = await processedFile.readAsBytes();
        final ext = mediaType == 'image' ? 'jpg' : 'mp4';
        final fileName = "story_${DateTime.now().millisecondsSinceEpoch}.$ext";

        final publicUrl = await CloudflareStorageService.instance.upload(
          bucket: "safiacademy-media",
          path: "story/$fileName",
          bytes: bytes,
          contentType: mediaType == 'image' ? 'image/jpeg' : 'video/mp4',
        );
        setState(() {
          _mediaUrlController.text = publicUrl;
          isUploadingFile = false;
        });
      } catch (e) {
        setState(() => isUploadingFile = false);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("${context.l10n.error}: $e"),
              backgroundColor: dangerRed,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      }
    }
  }

  Future<void> _publishStory() async {
    final mediaUrl = _mediaUrlController.text.trim();
    if (mediaUrl.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("${context.l10n.fillRequiredFields} 📸"),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final user = supabase.auth.currentUser;
    if (user == null) return;

    setState(() => isPublishing = true);

    try {
      final now = DateTime.now();
      final expiresAt = now.add(const Duration(hours: 24)).toIso8601String();

      await supabase.from("user_stories").insert({
        'user_id': user.id,
        'media_url': mediaUrl,
        'media_type': mediaType,
        'caption': _captionController.text.trim(),
        'duration_seconds': mediaType == 'video' ? 30 : 15,
        'expires_at': expiresAt,
        'created_at': now.toIso8601String(),
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.storyPublishedSuccess),
            backgroundColor: emeraldGreen,
            behavior: SnackBarBehavior.floating,
          ),
        );
        Navigator.pop(context, true);
      }
    } catch (e) {
      debugPrint("Error publishing story: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("${context.l10n.error}: $e"),
            backgroundColor: dangerRed,
            behavior: SnackBarBehavior.floating,
          ),
        );
        setState(() => isPublishing = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgLight,
      appBar: AppBar(
        backgroundColor: surfaceWhite,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: textDark, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Create 24h Story 📸",
          style: TextStyle(
            color: textDark,
            fontSize: 17,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.3,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 14, top: 10, bottom: 10),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: brandPrimary,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              onPressed:
                  (isPublishing || isUploadingFile) ? null : _publishStory,
              child: isPublishing
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Text(
                      "SHARE",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 12,
                        letterSpacing: 0.5,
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
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // کارت راهنمای ۲۴ ساعته با پالت مدرن
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: brandPrimary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: brandPrimary.withValues(alpha: 0.22),
                      width: 1.2,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: surfaceWhite,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: brandPrimary.withValues(alpha: 0.2),
                          ),
                        ),
                        child: const Icon(
                          Icons.timer_outlined,
                          color: brandPrimary,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          context.l10n.story24hNotice,
                          style: const TextStyle(
                            color: textDark,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),

                // نوع رسانه (تصویر یا ویدیو)
                const Text(
                  "Media Type",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                    color: textDark,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: ChoiceChip(
                        label: const Center(
                          child: Text(
                            "📷 Image",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        selected: mediaType == 'image',
                        selectedColor: brandPrimary,
                        backgroundColor: surfaceWhite,
                        side: BorderSide(
                          color: mediaType == 'image'
                              ? brandPrimary
                              : cardBorder,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        labelStyle: TextStyle(
                          color: mediaType == 'image'
                              ? Colors.white
                              : textDark,
                          fontWeight: FontWeight.bold,
                          fontSize: 12.5,
                        ),
                        onSelected: (val) {
                          if (val) setState(() => mediaType = 'image');
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ChoiceChip(
                        label: const Center(
                          child: Text(
                            "🎥 Video",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        selected: mediaType == 'video',
                        selectedColor: brandPrimary,
                        backgroundColor: surfaceWhite,
                        side: BorderSide(
                          color: mediaType == 'video'
                              ? brandPrimary
                              : cardBorder,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        labelStyle: TextStyle(
                          color: mediaType == 'video'
                              ? Colors.white
                              : textDark,
                          fontWeight: FontWeight.bold,
                          fontSize: 12.5,
                        ),
                        onSelected: (val) {
                          if (val) setState(() => mediaType = 'video');
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // دکمه انتخاب از گالری
                GestureDetector(
                  onTap: isUploadingFile ? null : _pickAndUploadMedia,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                      horizontal: 16,
                    ),
                    decoration: BoxDecoration(
                      color: surfaceWhite,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: brandPrimary.withValues(alpha: 0.35),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: brandPrimary.withValues(alpha: 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: brandPrimary.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            mediaType == 'image'
                                ? Icons.photo_library_rounded
                                : Icons.video_library_rounded,
                            color: brandPrimary,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            isUploadingFile
                                ? "${context.l10n.uploading} ⏳"
                                : (_mediaUrlController.text.isNotEmpty
                                    ? context.l10n.mediaUploaded
                                    : context.l10n.chooseMediaFromGallery),
                            style: const TextStyle(
                              color: brandPrimary,
                              fontWeight: FontWeight.w900,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        if (isUploadingFile)
                          const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              color: brandPrimary,
                              strokeWidth: 2,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // ورودی URL
                const Text(
                  "Media URL",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                    color: textDark,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _mediaUrlController,
                  cursorColor: brandPrimary,
                  style: const TextStyle(fontSize: 13, color: textDark),
                  decoration: InputDecoration(
                    hintText: "https://example.com/story.jpg",
                    hintStyle: const TextStyle(color: textGrey, fontSize: 12),
                    filled: true,
                    fillColor: surfaceWhite,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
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
                      borderSide: const BorderSide(
                        color: brandPrimary,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // تصاویر پیش‌فرض آزمایشی
                const Text(
                  "Or Select Quick Media Sample:",
                  style: TextStyle(
                    fontSize: 12,
                    color: textGrey,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 72,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: backgroundOptions.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 10),
                    itemBuilder: (context, index) {
                      final url = backgroundOptions[index];
                      final isSelected = _mediaUrlController.text == url;
                      return GestureDetector(
                        onTap: () {
                          _mediaUrlController.text = url;
                          setState(() {});
                        },
                        child: Container(
                          width: 64,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            image: DecorationImage(
                              image: NetworkImage(url),
                              fit: BoxFit.cover,
                            ),
                            border: Border.all(
                              color: isSelected
                                  ? brandPrimary
                                  : cardBorder,
                              width: isSelected ? 2.5 : 1,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 22),

                // توضیحات (Caption)
                const Text(
                  "Caption / Text Overlay",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                    color: textDark,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _captionController,
                  maxLines: 3,
                  cursorColor: brandPrimary,
                  style: const TextStyle(fontSize: 13, color: textDark),
                  decoration: InputDecoration(
                    hintText: "Write a message for your peers...",
                    hintStyle: const TextStyle(color: textGrey, fontSize: 12),
                    filled: true,
                    fillColor: surfaceWhite,
                    contentPadding: const EdgeInsets.all(16),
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
                      borderSide: const BorderSide(
                        color: brandPrimary,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 26),

                // پیش‌نمایش استوری
                if (_mediaUrlController.text.isNotEmpty) ...[
                  const Text(
                    "Story Preview",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w900,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    height: 280,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(
                        image: NetworkImage(_mediaUrlController.text),
                        fit: BoxFit.cover,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 16,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.2),
                            Colors.black.withValues(alpha: 0.75),
                          ],
                        ),
                      ),
                      child: Align(
                        alignment: Alignment.bottomLeft,
                        child: Text(
                          _captionController.text,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
