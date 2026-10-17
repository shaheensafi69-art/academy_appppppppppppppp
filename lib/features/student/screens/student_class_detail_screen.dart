import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/services/language_service.dart';
import '../../../core/services/app_translations.dart';

class StudentClassDetailScreen extends StatefulWidget {
  final Map<String, dynamic> classData;
  final bool isPaid;

  const StudentClassDetailScreen({
    super.key,
    required this.classData,
    required this.isPaid,
  });

  @override
  State<StudentClassDetailScreen> createState() => _StudentClassDetailScreenState();
}

class _StudentClassDetailScreenState extends State<StudentClassDetailScreen> {
  final supabase = Supabase.instance.client;

  List<Map<String, dynamic>> _recordings = [];
  bool _isLoadingRecordings = true;

  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color surfaceWhite = Color(0xFFF8F9FE);
  static const Color textDark = Color(0xFF1E293B);
  static const Color textGrey = Color(0xFF64748B);
  static const Color cardBorder = Color(0xFFE2E8F0);

  @override
  void initState() {
    super.initState();
    if (widget.isPaid) {
      _fetchRecordings();
    } else {
      _isLoadingRecordings = false;
    }
  }

  Future<void> _fetchRecordings() async {
    final classId = widget.classData['id'];
    if (classId == null) {
      setState(() => _isLoadingRecordings = false);
      return;
    }

    try {
      final res = await supabase
          .from('class_recordings')
          .select('*')
          .eq('class_group_id', classId)
          .order('recorded_at', ascending: false);

      if (mounted) {
        setState(() {
          _recordings = List<Map<String, dynamic>>.from(res);
          _isLoadingRecordings = false;
        });
      }
    } catch (e) {
      debugPrint('Error fetching class recordings: $e');
      if (mounted) setState(() => _isLoadingRecordings = false);
    }
  }

  Future<void> _launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $urlString');
    }
  }

  @override
  Widget build(BuildContext context) {
    final className = widget.classData['class_name'] ?? 'Class Details';
    final scheduleInfo = widget.classData['schedule_info'] ?? 'No schedule info';
    final startDate = widget.classData['start_date'] ?? 'TBD';
    final endDate = widget.classData['end_date'] ?? 'TBD';
    final classTime = widget.classData['class_time'] ?? '';
    final classDays = widget.classData['class_days'] ?? '';
    final meetingLink = widget.classData['meeting_link'];
    final signalLink = widget.classData['signal_group_link'];

    final teacherObj = widget.classData['teacher'];
    final teacherName = teacherObj is Map
        ? "${teacherObj['first_name'] ?? ''} ${teacherObj['last_name'] ?? ''}"
        : 'Faculty Instructor';

    return Scaffold(
      backgroundColor: surfaceWhite,
      appBar: AppBar(
        backgroundColor: surfaceWhite,
        elevation: 0,
        centerTitle: true,
        title: Text(
          context.l10n.classHubAndDetails,
          style: const TextStyle(
            color: textDark,
            fontSize: 13,
            fontWeight: FontWeight.w900,
            letterSpacing: 0.5,
          ),
        ),
        iconTheme: const IconThemeData(color: textDark),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // بنر لوکس کلاس با افکت‌های مدرن
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 15,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Positioned(
                    right: -20,
                    top: -20,
                    child: Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.04),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: widget.isPaid ? Colors.green : Colors.orange,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          widget.isPaid
                              ? context.l10n.enrolledAndActive
                              : context.l10n.paymentPending,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 8,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        className,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(
                            Icons.person_outline_rounded,
                            color: Colors.white70,
                            size: 14,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "${context.l10n.leadInstructor}: $teacherName",
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // مشخصات کامل کلاس
            Text(
              context.l10n.classSpecifications,
              style: const TextStyle(
                color: textDark,
                fontWeight: FontWeight.w900,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: surfaceWhite,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: cardBorder, width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildInfoRow(
                    Icons.schedule_rounded,
                    context.l10n.scheduleInfo,
                    scheduleInfo,
                  ),
                  const Divider(height: 20, color: cardBorder),
                  _buildInfoRow(
                    Icons.date_range_rounded,
                    context.l10n.duration,
                    "$startDate to $endDate",
                  ),
                  if (classTime.isNotEmpty) ...[
                    const Divider(height: 20, color: cardBorder),
                    _buildInfoRow(
                      Icons.access_time_rounded,
                      context.l10n.classTime,
                      classTime,
                    ),
                  ],
                  if (classDays.isNotEmpty) ...[
                    const Divider(height: 20, color: cardBorder),
                    _buildInfoRow(
                      Icons.calendar_view_week_rounded,
                      context.l10n.classDays,
                      classDays,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 24),

            // دکمه‌های دسترسی
            Text(
              context.l10n.accessChannels,
              style: const TextStyle(
                color: textDark,
                fontWeight: FontWeight.w900,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 12),
            widget.isPaid
                ? Column(
                    children: [
                      if (meetingLink != null && meetingLink.toString().isNotEmpty)
                        _buildActionCard(
                          title: context.l10n.joinTeamsLectureRoom,
                          subtitle: context.l10n.joinTeamsLectureRoomSubtitle,
                          icon: Icons.video_call_rounded,
                          color: const Color(0xFFD32F2F),
                          isElevated: true,
                          onTap: () => _launchURL(meetingLink),
                        ),
                      if (meetingLink != null && signalLink != null)
                        const SizedBox(height: 12),
                      if (signalLink != null && signalLink.toString().isNotEmpty)
                        _buildActionCard(
                          title: context.l10n.openSignalEncryptedGroup,
                          subtitle: context.l10n.signalEncryptedGroupSubtitle,
                          icon: Icons.message_rounded,
                          color: brandPrimary,
                          isElevated: false,
                          onTap: () => _launchURL(signalLink),
                        ),
                    ],
                  )
                : Container(
                    padding: const EdgeInsets.all(20),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: cardSurface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: brandPrimary.withOpacity(0.3),
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.lock_rounded,
                          color: brandPrimary,
                          size: 24,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          context.l10n.classLockedTuitionPending,
                          style: const TextStyle(
                            color: brandPrimary,
                            fontSize: 11,
                            fontWeight: FontWeight.w900,
                            height: 1.4,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),

            // آرشیو جلسات ضبط‌شده کلاس (Class Recordings)
            if (widget.isPaid) ...[
              const SizedBox(height: 28),
              Row(
                children: [
                  const Icon(
                    Icons.video_library_rounded,
                    color: brandPrimary,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    context.tr('recordedArchive'),
                    style: const TextStyle(
                      color: textDark,
                      fontWeight: FontWeight.w900,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (_isLoadingRecordings)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: CircularProgressIndicator(color: brandPrimary),
                  ),
                )
              else if (_recordings.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: cardSurface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: cardBorder),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.info_outline_rounded,
                        color: textGrey,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          context.tr('noRecordings'),
                          style: const TextStyle(
                            color: textGrey,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              else
                Column(
                  children: _recordings.map((rec) {
                    final videoUrl = rec['video_url'] ?? '';
                    final duration = rec['duration_minutes'] != null
                        ? '${rec['duration_minutes']} دقیقه'
                        : 'Full Session';
                    final recordedAt = rec['recorded_at'] != null
                        ? rec['recorded_at'].toString().split('T').first
                        : '';

                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: surfaceWhite,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: cardBorder),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.02),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: brandPrimary.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.play_circle_filled_rounded,
                              color: brandPrimary,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${context.tr('recordedSession')} • $duration',
                                  style: const TextStyle(
                                    color: textDark,
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                if (recordedAt.isNotEmpty)
                                  Text(
                                    recordedAt,
                                    style: const TextStyle(
                                      color: textGrey,
                                      fontSize: 11,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          if (videoUrl.isNotEmpty)
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: brandPrimary,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                              ),
                              onPressed: () => _launchURL(videoUrl),
                              child: Text(
                                context.tr('watch'),
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
            ],
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String title, String value) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: cardSurface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: brandPrimary, size: 18),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: textGrey,
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  color: textDark,
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required bool isElevated,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isElevated ? color : surfaceWhite,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isElevated ? color : cardBorder,
              width: 1.5,
            ),
            boxShadow: isElevated
                ? [
                    BoxShadow(
                      color: color.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isElevated
                      ? Colors.white.withOpacity(0.2)
                      : cardSurface,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  icon,
                  color: isElevated ? Colors.white : brandPrimary,
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: isElevated ? Colors.white : textDark,
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: isElevated ? Colors.white70 : textGrey,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14,
                color: isElevated ? Colors.white70 : textGrey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}