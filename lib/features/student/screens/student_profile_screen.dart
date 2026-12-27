import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/constants/academy_emails.dart';
import '../../../core/services/language_service.dart';
import '../../../core/widgets/fast_cached_image.dart';
import 'edit_student_profile_screen.dart';

class StudentProfileScreen extends StatefulWidget {
  final String? userId;
  final VoidCallback? onExit;

  const StudentProfileScreen({super.key, this.userId, this.onExit});

  @override
  State<StudentProfileScreen> createState() => _StudentProfileScreenState();
}

class _StudentProfileScreenState extends State<StudentProfileScreen> {
  final SupabaseClient _supabase = Supabase.instance.client;

  Map<String, dynamic>? _profile;
  List<Map<String, dynamic>> _enrolledCourses = [];
  int _enrollmentsCount = 0;
  int _certificatesCount = 0;
  bool _isLoading = true;
  String? _error;

  static const Color _brandPrimary = Color(0xFF4F46E5);
  static const Color _brandViolet = Color(0xFF6C5CE7);
  static const Color _bgPage = Color(0xFFF8FAFC);
  static const Color _surface = Color(0xFFFFFFFF);
  static const Color _textDark = Color(0xFF0F172A);
  static const Color _textMuted = Color(0xFF64748B);
  static const Color _border = Color(0xFFE2E8F0);
  static const Color _emerald = Color(0xFF10B981);

  String get _userId => widget.userId ?? _supabase.auth.currentUser?.id ?? '';
  bool get _isOwnProfile =>
      _userId.isNotEmpty && _userId == _supabase.auth.currentUser?.id;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    if (_userId.isEmpty) {
      setState(() {
        _isLoading = false;
        _error = 'Please sign in to view this profile.';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final profile = await _supabase
          .from('profiles')
          .select()
          .eq('id', _userId)
          .maybeSingle();

      if (profile == null) {
        if (!mounted) return;
        setState(() {
          _isLoading = false;
          _error = 'Profile not found.';
        });
        return;
      }

      int enrollmentsCount = 0;
      int certificatesCount = 0;
      List<Map<String, dynamic>> courses = [];

      try {
        final enrollmentsRes = await _supabase
            .from('enrollments')
            .select('id, courses(id, title, category, thumbnail_url)')
            .eq('user_id', _userId)
            .limit(10);
        final list = List<Map<String, dynamic>>.from(enrollmentsRes as List);
        enrollmentsCount = list.length;
        for (final row in list) {
          final course = row['courses'];
          if (course is Map<String, dynamic>) {
            courses.add(course);
          }
        }
      } catch (_) {}

      try {
        final certsRes = await _supabase
            .from('certificates')
            .select('id')
            .eq('user_id', _userId);
        certificatesCount = (certsRes as List).length;
      } catch (_) {}

      if (!mounted) return;
      setState(() {
        _profile = profile;
        _enrollmentsCount = enrollmentsCount;
        _certificatesCount = certificatesCount;
        _enrolledCourses = courses.take(4).toList();
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _error = 'Could not load this profile. Please try again.';
      });
    }
  }

  Future<void> _openEditProfileScreen() async {
    if (_profile == null) return;
    final updated = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => EditStudentProfileScreen(profile: _profile!),
      ),
    );
    if (updated == true) {
      await _loadProfile();
    }
  }

  String _formatMemberSince(dynamic createdAt) {
    if (createdAt == null) return '2026';
    final parsed = DateTime.tryParse(createdAt.toString());
    if (parsed == null) return '2026';
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[parsed.month - 1]} ${parsed.year}';
  }

  @override
  Widget build(BuildContext context) {
    final fullName = [
      _profile?['first_name'],
      _profile?['last_name'],
    ]
        .whereType<String>()
        .map((p) => LanguageService.sanitizeEnglish(p))
        .where((p) => p.isNotEmpty)
        .join(' ');

    final avatar = _profile?['avatar_url']?.toString() ?? '';
    final coverUrl = _profile?['cover_image_url']?.toString() ?? '';
    final email = _profile?['email']?.toString() ??
        _supabase.auth.currentUser?.email ??
        '—';
    final fatherName = LanguageService.sanitizeEnglish(
      _profile?['father_name']?.toString() ?? '',
    );
    final dob = _profile?['date_of_birth']?.toString() ?? '';
    final phone = _profile?['phone_number']?.toString() ?? '';
    final country = _profile?['country']?.toString() ?? '';
    final bio = LanguageService.sanitizeEnglish(
      _profile?['bio']?.toString() ?? '',
    );
    final role = (_profile?['role']?.toString() ?? 'student').toUpperCase();
    final totalScore = _profile?['total_score']?.toString() ?? '0';
    final memberSince = _formatMemberSince(_profile?['created_at']);

    return Scaffold(
      backgroundColor: _bgPage,
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: _brandPrimary),
            )
          : _error != null
              ? _buildErrorState()
              : RefreshIndicator(
                  onRefresh: _loadProfile,
                  color: _brandPrimary,
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(
                      parent: BouncingScrollPhysics(),
                    ),
                    slivers: [
                      // Editorial Hero Header
                      SliverToBoxAdapter(
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              height: 195,
                              width: double.infinity,
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Color(0xFF0F172A),
                                    Color(0xFF1E1B4B),
                                    _brandPrimary,
                                  ],
                                ),
                              ),
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  if (coverUrl.isNotEmpty)
                                    FastCachedImage(
                                      imageUrl: coverUrl,
                                      fit: BoxFit.cover,
                                    ),
                                  if (coverUrl.isNotEmpty)
                                    Container(
                                      color:
                                          Colors.black.withValues(alpha: 0.28),
                                    ),
                                  SafeArea(
                                    bottom: false,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 8,
                                      ),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          _headerIconButton(
                                            icon: Icons.arrow_back_rounded,
                                            tooltip: 'Back',
                                            onTap: widget.onExit ??
                                                () => Navigator.of(context)
                                                    .maybePop(),
                                          ),
                                          Row(
                                            children: [
                                              if (_isOwnProfile)
                                                _headerIconButton(
                                                  icon: Icons.edit_outlined,
                                                  tooltip: 'Edit Profile',
                                                  onTap:
                                                      _openEditProfileScreen,
                                                ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Positioned(
                              left: 0,
                              right: 0,
                              bottom: -48,
                              child: Center(
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: _surface,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: const Color(0xFF0F172A)
                                            .withValues(alpha: 0.14),
                                        blurRadius: 20,
                                        offset: const Offset(0, 8),
                                      ),
                                    ],
                                  ),
                                  child: Stack(
                                    children: [
                                      CircleAvatar(
                                        radius: 48,
                                        backgroundColor:
                                            const Color(0xFFEDE9FE),
                                        backgroundImage: avatar.isNotEmpty
                                            ? NetworkImage(avatar)
                                            : null,
                                        child: avatar.isEmpty
                                            ? const Icon(
                                                Icons.person_rounded,
                                                size: 46,
                                                color: _brandViolet,
                                              )
                                            : null,
                                      ),
                                      Positioned(
                                        right: 2,
                                        bottom: 2,
                                        child: Container(
                                          padding: const EdgeInsets.all(4),
                                          decoration: BoxDecoration(
                                            color: _emerald,
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: _surface,
                                              width: 2,
                                            ),
                                          ),
                                          child: const Icon(
                                            Icons.check_rounded,
                                            color: Colors.white,
                                            size: 12,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Profile Identity & Content
                      SliverToBoxAdapter(
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 680),
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(
                                18,
                                60,
                                18,
                                32,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  // Name & Badge
                                  Text(
                                    fullName.isEmpty
                                        ? 'Safi Academy Student'
                                        : fullName,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 23,
                                      fontWeight: FontWeight.w800,
                                      color: _textDark,
                                      letterSpacing: -0.4,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: _brandPrimary
                                              .withValues(alpha: 0.10),
                                          borderRadius:
                                              BorderRadius.circular(999),
                                        ),
                                        child: Text(
                                          'VERIFIED $role',
                                          style: const TextStyle(
                                            fontSize: 10.5,
                                            fontWeight: FontWeight.w800,
                                            color: _brandPrimary,
                                            letterSpacing: 0.7,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        'Member since $memberSince',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: _textMuted,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 22),

                                  // 3-Column Metrics Strip
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 16,
                                      horizontal: 12,
                                    ),
                                    decoration: BoxDecoration(
                                      color: _surface,
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(color: _border),
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xFF0F172A)
                                              .withValues(alpha: 0.03),
                                          blurRadius: 14,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: _statTile(
                                            value: totalScore,
                                            label: 'Total XP',
                                            icon: Icons.bolt_rounded,
                                            color: const Color(0xFFF59E0B),
                                          ),
                                        ),
                                        _verticalDivider(),
                                        Expanded(
                                          child: _statTile(
                                            value: '$_enrollmentsCount',
                                            label: 'Courses',
                                            icon: Icons.school_rounded,
                                            color: _brandPrimary,
                                          ),
                                        ),
                                        _verticalDivider(),
                                        Expanded(
                                          child: _statTile(
                                            value: '$_certificatesCount',
                                            label: 'Certificates',
                                            icon: Icons.verified_rounded,
                                            color: _emerald,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 18),

                                  // Bio & Academic Details Card
                                  _sectionCard(
                                    title: 'Academic Profile',
                                    trailing: _isOwnProfile
                                        ? TextButton.icon(
                                            onPressed: _openEditProfileScreen,
                                            icon: const Icon(
                                              Icons.edit_rounded,
                                              size: 15,
                                            ),
                                            label: const Text('Edit'),
                                            style: TextButton.styleFrom(
                                              foregroundColor: _brandPrimary,
                                              visualDensity:
                                                  VisualDensity.compact,
                                            ),
                                          )
                                        : null,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          bio.isNotEmpty
                                              ? bio
                                              : 'Safi Academy student committed to continuous growth and technical mastery.',
                                          style: const TextStyle(
                                            fontSize: 13.5,
                                            color: _textMuted,
                                            height: 1.5,
                                          ),
                                        ),
                                        const Padding(
                                          padding: EdgeInsets.symmetric(
                                            vertical: 14,
                                          ),
                                          child: Divider(
                                            color: _border,
                                            height: 1,
                                          ),
                                        ),
                                        _infoRow(
                                          icon: Icons.mail_outline_rounded,
                                          label: 'Email',
                                          value: email,
                                          onTap: () {
                                            Clipboard.setData(
                                              ClipboardData(text: email),
                                            );
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              const SnackBar(
                                                content: Text(
                                                  'Email copied to clipboard.',
                                                ),
                                                behavior:
                                                    SnackBarBehavior.floating,
                                              ),
                                            );
                                          },
                                        ),
                                        if (fatherName.isNotEmpty) ...[
                                          const SizedBox(height: 10),
                                          _infoRow(
                                            icon: Icons.family_restroom_rounded,
                                            label: "Father's Name",
                                            value: fatherName,
                                          ),
                                        ],
                                        if (dob.isNotEmpty) ...[
                                          const SizedBox(height: 10),
                                          _infoRow(
                                            icon: Icons.cake_outlined,
                                            label: 'Date of Birth',
                                            value: dob,
                                          ),
                                        ],
                                        if (phone.isNotEmpty) ...[
                                          const SizedBox(height: 10),
                                          _infoRow(
                                            icon: Icons.phone_outlined,
                                            label: 'Phone',
                                            value: phone,
                                          ),
                                        ],
                                        if (country.isNotEmpty) ...[
                                          const SizedBox(height: 10),
                                          _infoRow(
                                            icon: Icons.public_rounded,
                                            label: 'Country',
                                            value: country,
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 18),

                                  // Enrolled Courses Preview
                                  _sectionCard(
                                    title: 'Enrolled Courses',
                                    child: _enrolledCourses.isEmpty
                                        ? const Padding(
                                            padding: EdgeInsets.symmetric(
                                              vertical: 8,
                                            ),
                                            child: Text(
                                              'No enrolled courses yet. Explore the Courses catalog to start learning.',
                                              style: TextStyle(
                                                fontSize: 13,
                                                color: _textMuted,
                                              ),
                                            ),
                                          )
                                        : Column(
                                            children: _enrolledCourses
                                                .map(_courseTile)
                                                .toList(),
                                          ),
                                  ),
                                  const SizedBox(height: 20),

                                  // Support Footer
                                  GestureDetector(
                                    onTap: () => AcademyEmails.launchEmail(
                                      AcademyEmails.support,
                                      subject: 'Student Profile Support',
                                    ),
                                    child: const Text(
                                      'Need help with your account? support@safiacademy.org',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: _textMuted,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
    );
  }

  Widget _headerIconButton({
    required IconData icon,
    required String tooltip,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white.withValues(alpha: 0.14),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Tooltip(
          message: tooltip,
          child: SizedBox(
            width: 40,
            height: 40,
            child: Icon(icon, color: Colors.white, size: 20),
          ),
        ),
      ),
    );
  }

  Widget _statTile({
    required String value,
    required String label,
    required IconData icon,
    required Color color,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: _textDark,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11.5,
            color: _textMuted,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _verticalDivider() => Container(
        width: 1,
        height: 42,
        color: _border,
      );

  Widget _sectionCard({
    required String title,
    required Widget child,
    Widget? trailing,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _border),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withValues(alpha: 0.03),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w800,
                  color: _textDark,
                ),
              ),
              ?trailing,
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _infoRow({
    required IconData icon,
    required String label,
    required String value,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: _bgPage,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: _border),
            ),
            child: Icon(icon, size: 17, color: _brandPrimary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11,
                    color: _textMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: _textDark,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          if (onTap != null)
            const Icon(Icons.copy_rounded, size: 15, color: _textMuted),
        ],
      ),
    );
  }

  Widget _courseTile(Map<String, dynamic> course) {
    final title = LanguageService.sanitizeEnglish(
      course['title']?.toString() ?? '',
      fallback: 'Safi Academy Course',
    );
    final category = LanguageService.sanitizeEnglish(
      course['category']?.toString() ?? '',
      fallback: 'Program',
    );
    final thumb = course['thumbnail_url']?.toString() ?? '';

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 54,
              height: 44,
              child: thumb.isNotEmpty
                  ? FastCachedImage(imageUrl: thumb, fit: BoxFit.cover)
                  : Container(
                      color: const Color(0xFFEDE9FE),
                      child: const Icon(
                        Icons.play_lesson_rounded,
                        color: _brandPrimary,
                        size: 20,
                      ),
                    ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: _textDark,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  category,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: _textMuted,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.person_off_outlined,
              size: 46,
              color: _textMuted,
            ),
            const SizedBox(height: 12),
            Text(
              _error!,
              textAlign: TextAlign.center,
              style: const TextStyle(color: _textDark, fontSize: 14),
            ),
            const SizedBox(height: 14),
            OutlinedButton.icon(
              onPressed: _loadProfile,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Try again'),
            ),
          ],
        ),
      ),
    );
  }
}
