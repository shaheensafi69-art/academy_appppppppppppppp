import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/services/cloudflare_storage_service.dart';
import '../../../core/widgets/fast_cached_image.dart';

class EditStudentProfileScreen extends StatefulWidget {
  final Map<String, dynamic> profile;

  const EditStudentProfileScreen({super.key, required this.profile});

  @override
  State<EditStudentProfileScreen> createState() =>
      _EditStudentProfileScreenState();
}

class _EditStudentProfileScreenState extends State<EditStudentProfileScreen> {
  final _supabase = Supabase.instance.client;
  final _picker = ImagePicker();
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _firstNameCtrl;
  late final TextEditingController _lastNameCtrl;
  late final TextEditingController _fatherNameCtrl;
  late final TextEditingController _dobCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _countryCtrl;
  late final TextEditingController _bioCtrl;

  late String _avatarUrl;
  late String _coverUrl;
  bool _isUploadingAvatar = false;
  bool _isUploadingCover = false;
  bool _isSaving = false;

  static const Color _brandPrimary = Color(0xFF4F46E5);
  static const Color _bgPage = Color(0xFFF8FAFC);
  static const Color _surface = Color(0xFFFFFFFF);
  static const Color _textDark = Color(0xFF0F172A);
  static const Color _textMuted = Color(0xFF64748B);
  static const Color _border = Color(0xFFE2E8F0);
  static const Color _emerald = Color(0xFF10B981);

  String get _userId =>
      widget.profile['id']?.toString() ??
      _supabase.auth.currentUser?.id ??
      '';

  @override
  void initState() {
    super.initState();
    _firstNameCtrl = TextEditingController(
      text: widget.profile['first_name']?.toString() ?? '',
    );
    _lastNameCtrl = TextEditingController(
      text: widget.profile['last_name']?.toString() ?? '',
    );
    _fatherNameCtrl = TextEditingController(
      text: widget.profile['father_name']?.toString() ?? '',
    );
    _dobCtrl = TextEditingController(
      text: widget.profile['date_of_birth']?.toString() ?? '',
    );
    _phoneCtrl = TextEditingController(
      text: widget.profile['phone_number']?.toString() ?? '',
    );
    _countryCtrl = TextEditingController(
      text: widget.profile['country']?.toString() ?? '',
    );
    _bioCtrl = TextEditingController(
      text: widget.profile['bio']?.toString() ?? '',
    );
    _avatarUrl = widget.profile['avatar_url']?.toString() ?? '';
    _coverUrl = widget.profile['cover_image_url']?.toString() ?? '';
  }

  @override
  void dispose() {
    _firstNameCtrl.dispose();
    _lastNameCtrl.dispose();
    _fatherNameCtrl.dispose();
    _dobCtrl.dispose();
    _phoneCtrl.dispose();
    _countryCtrl.dispose();
    _bioCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickAndUploadImage({required bool isCover}) async {
    try {
      final picked = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: isCover ? 1600 : 1000,
      );
      if (picked == null) return;

      setState(() {
        if (isCover) {
          _isUploadingCover = true;
        } else {
          _isUploadingAvatar = true;
        }
      });

      final uploadedUrl =
          await CloudflareStorageService.instance.uploadProfileImage(
        userId: _userId,
        file: File(picked.path),
        isCover: isCover,
      );

      final column = isCover ? 'cover_image_url' : 'avatar_url';
      await _supabase
          .from('profiles')
          .update({column: uploadedUrl})
          .eq('id', _userId);

      if (!mounted) return;
      setState(() {
        if (isCover) {
          _coverUrl = uploadedUrl;
        } else {
          _avatarUrl = uploadedUrl;
        }
      });

      _showSnack(
        isCover ? 'Cover photo updated.' : 'Profile photo updated.',
      );
    } catch (_) {
      if (mounted) {
        _showSnack('Failed to upload image. Please try again.', isError: true);
      }
    } finally {
      if (mounted) {
        setState(() {
          if (isCover) {
            _isUploadingCover = false;
          } else {
            _isUploadingAvatar = false;
          }
        });
      }
    }
  }

  Future<void> _pickDateOfBirth() async {
    final initial =
        DateTime.tryParse(_dobCtrl.text.trim()) ?? DateTime(2002, 1, 1);
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1940),
      lastDate: DateTime.now().subtract(const Duration(days: 365 * 8)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: _brandPrimary),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      final y = picked.year.toString().padLeft(4, '0');
      final m = picked.month.toString().padLeft(2, '0');
      final d = picked.day.toString().padLeft(2, '0');
      setState(() => _dobCtrl.text = '$y-$m-$d');
    }
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);

    try {
      final dob = _dobCtrl.text.trim();
      await _supabase.from('profiles').update({
        'first_name': _firstNameCtrl.text.trim(),
        'last_name': _lastNameCtrl.text.trim(),
        'father_name': _fatherNameCtrl.text.trim(),
        'date_of_birth': dob.isEmpty ? null : dob,
        'phone_number': _phoneCtrl.text.trim(),
        'country': _countryCtrl.text.trim(),
        'bio': _bioCtrl.text.trim(),
      }).eq('id', _userId);

      if (!mounted) return;
      _showSnack('Profile saved successfully.');
      Navigator.of(context).pop(true);
    } catch (_) {
      if (mounted) {
        _showSnack('Could not save profile changes.', isError: true);
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  void _showSnack(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? const Color(0xFFDC2626) : _emerald,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final email = widget.profile['email']?.toString() ??
        _supabase.auth.currentUser?.email ??
        '';

    return Scaffold(
      backgroundColor: _bgPage,
      appBar: AppBar(
        backgroundColor: _surface,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: _textDark),
          onPressed: () => Navigator.of(context).pop(false),
        ),
        title: const Text(
          'Edit Profile',
          style: TextStyle(
            color: _textDark,
            fontSize: 17,
            fontWeight: FontWeight.w800,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: TextButton(
              onPressed: _isSaving ? null : _saveProfile,
              style: TextButton.styleFrom(
                foregroundColor: _brandPrimary,
                textStyle: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              child: _isSaving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: _brandPrimary,
                      ),
                    )
                  : const Text('Save'),
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 36),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Cover Photo + Avatar Section
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      GestureDetector(
                        onTap: _isUploadingCover
                            ? null
                            : () => _pickAndUploadImage(isCover: true),
                        child: Container(
                          height: 165,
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
                              if (_coverUrl.isNotEmpty)
                                FastCachedImage(
                                  imageUrl: _coverUrl,
                                  fit: BoxFit.cover,
                                ),
                              Container(
                                color: Colors.black.withValues(alpha: 0.25),
                              ),
                              Center(
                                child: _isUploadingCover
                                    ? const CircularProgressIndicator(
                                        color: Colors.white,
                                      )
                                    : Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 14,
                                          vertical: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.black
                                              .withValues(alpha: 0.55),
                                          borderRadius:
                                              BorderRadius.circular(999),
                                          border: Border.all(
                                            color: Colors.white
                                                .withValues(alpha: 0.28),
                                          ),
                                        ),
                                        child: const Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              Icons.photo_camera_outlined,
                                              color: Colors.white,
                                              size: 16,
                                            ),
                                            SizedBox(width: 6),
                                            Text(
                                              'Change Cover Photo',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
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
                      Positioned(
                        left: 20,
                        bottom: -44,
                        child: GestureDetector(
                          onTap: _isUploadingAvatar
                              ? null
                              : () => _pickAndUploadImage(isCover: false),
                          child: Stack(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: _surface,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black
                                          .withValues(alpha: 0.14),
                                      blurRadius: 14,
                                      offset: const Offset(0, 6),
                                    ),
                                  ],
                                ),
                                child: CircleAvatar(
                                  radius: 44,
                                  backgroundColor: const Color(0xFFEDE9FE),
                                  backgroundImage: _avatarUrl.isNotEmpty
                                      ? NetworkImage(_avatarUrl)
                                      : null,
                                  child: _isUploadingAvatar
                                      ? const CircularProgressIndicator(
                                          color: _brandPrimary,
                                        )
                                      : _avatarUrl.isEmpty
                                          ? const Icon(
                                              Icons.person_rounded,
                                              size: 42,
                                              color: _brandPrimary,
                                            )
                                          : null,
                                ),
                              ),
                              Positioned(
                                right: 0,
                                bottom: 2,
                                child: Container(
                                  padding: const EdgeInsets.all(7),
                                  decoration: BoxDecoration(
                                    color: _brandPrimary,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: _surface,
                                      width: 2,
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.camera_alt_rounded,
                                    color: Colors.white,
                                    size: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 60),

                  // Form Sections
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _formCard(
                          title: 'Personal Identity',
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: _buildTextField(
                                    label: 'First Name',
                                    controller: _firstNameCtrl,
                                    icon: Icons.person_outline_rounded,
                                    requiredField: true,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _buildTextField(
                                    label: 'Last Name',
                                    controller: _lastNameCtrl,
                                    icon: Icons.badge_outlined,
                                    requiredField: true,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            _buildTextField(
                              label: "Father's Name",
                              controller: _fatherNameCtrl,
                              icon: Icons.family_restroom_rounded,
                            ),
                            const SizedBox(height: 14),
                            _buildTextField(
                              label: 'Date of Birth (YYYY-MM-DD)',
                              controller: _dobCtrl,
                              icon: Icons.cake_outlined,
                              readOnly: true,
                              onTap: _pickDateOfBirth,
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        _formCard(
                          title: 'Contact & Location',
                          children: [
                            if (email.isNotEmpty) ...[
                              InputDecorator(
                                decoration: _fieldDecoration(
                                  label: 'Account Email (Verified)',
                                  icon: Icons.mail_outline_rounded,
                                ).copyWith(
                                  fillColor: const Color(0xFFF1F5F9),
                                ),
                                child: Text(
                                  email,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: _textMuted,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 14),
                            ],
                            _buildTextField(
                              label: 'Phone Number',
                              controller: _phoneCtrl,
                              icon: Icons.phone_outlined,
                              keyboardType: TextInputType.phone,
                            ),
                            const SizedBox(height: 14),
                            _buildTextField(
                              label: 'Country of Residence',
                              controller: _countryCtrl,
                              icon: Icons.public_rounded,
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        _formCard(
                          title: 'Academic Bio',
                          children: [
                            _buildTextField(
                              label: 'About You',
                              hint:
                                  'Share your learning goals, interests, and background...',
                              controller: _bioCtrl,
                              icon: Icons.notes_rounded,
                              maxLines: 4,
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),

                        SizedBox(
                          height: 52,
                          child: ElevatedButton(
                            onPressed: _isSaving ? null : _saveProfile,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _brandPrimary,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            child: _isSaving
                                ? const SizedBox(
                                    width: 22,
                                    height: 22,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.5,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Text(
                                    'Save Profile Changes',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                    ),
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
        ),
      ),
    );
  }

  Widget _formCard({
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w800,
              color: _textDark,
            ),
          ),
          const SizedBox(height: 14),
          ...children,
        ],
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    String? hint,
    int maxLines = 1,
    bool requiredField = false,
    bool readOnly = false,
    TextInputType? keyboardType,
    VoidCallback? onTap,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      readOnly: readOnly,
      keyboardType: keyboardType,
      onTap: onTap,
      validator: requiredField
          ? (v) => (v == null || v.trim().isEmpty) ? 'Required' : null
          : null,
      style: const TextStyle(
        fontSize: 14,
        color: _textDark,
        fontWeight: FontWeight.w500,
      ),
      decoration: _fieldDecoration(label: label, icon: icon, hint: hint),
    );
  }

  InputDecoration _fieldDecoration({
    required String label,
    required IconData icon,
    String? hint,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      labelStyle: const TextStyle(fontSize: 13, color: _textMuted),
      hintStyle: const TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
      prefixIcon: Icon(icon, size: 19, color: _brandPrimary),
      filled: true,
      fillColor: _bgPage,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _brandPrimary, width: 1.5),
      ),
    );
  }
}
