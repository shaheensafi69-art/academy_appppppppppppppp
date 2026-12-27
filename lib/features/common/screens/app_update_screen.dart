import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/services/app_update_service.dart';
import '../../../core/services/language_service.dart';

class AppUpdateScreen extends StatefulWidget {
  final AppUpdateInfo? updateInfo;
  final bool isModal;

  const AppUpdateScreen({
    super.key,
    this.updateInfo,
    this.isModal = false,
  });

  @override
  State<AppUpdateScreen> createState() => _AppUpdateScreenState();
}

class _AppUpdateScreenState extends State<AppUpdateScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final Animation<double> _pulseAnimation;

  late AppUpdateInfo _info;
  bool _isDownloading = false;
  bool _isCompleted = false;
  double _progress = 0.0;

  @override
  void initState() {
    super.initState();

    _info = widget.updateInfo ??
        const AppUpdateInfo(
          version: '2.5.0',
          isUpdateAvailable: true,
          isForceUpdate: true,
          title: 'Update required',
          subtitle:
              'Enjoy better performance, enhanced security, and the smoothest Safi Academy experience yet.',
          highlights: [
            'Collapsible sidebar on tablets and iPad',
            'Reels upload studio & new post composer',
            'Enhanced wallet security & faster feed',
          ],
          releaseNotes:
              'This update includes a redesigned media experience, responsive layout, and stability improvements.',
        );

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.95, end: 1.08).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    // If update is force, auto-start download after a short delay
    if (_info.isForceUpdate) {
      Future.delayed(const Duration(milliseconds: 700), () {
        if (mounted) _startDownload();
      });
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  Future<void> _startDownload() async {
    if (_isDownloading || _isCompleted) return;

    setState(() {
      _isDownloading = true;
      _progress = 0.05;
    });

    HapticFeedback.mediumImpact();

    await AppUpdateService.instance.downloadUpdate(
      onProgress: (prog) {
        if (mounted) {
          setState(() {
            _progress = prog;
            if (prog >= 1.0) {
              _isDownloading = false;
              _isCompleted = true;
            }
          });
        }
      },
    );

    if (mounted) {
      HapticFeedback.heavyImpact();
    }
  }

  void _handleRestart() {
    HapticFeedback.mediumImpact();
    if (widget.isModal && Navigator.of(context).canPop()) {
      Navigator.of(context).pop(true);
    } else {
      // Exit or pop to force re-entry
      SystemNavigator.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isRtl = context.isRtl;

    return PopScope(
      canPop: !_info.isForceUpdate && !_isDownloading,
      child: Scaffold(
        backgroundColor: const Color(0xFF070913),
        body: AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.light,
          child: Stack(
            children: [
              // 1. Subtle Ambient Background Glow
              Positioned(
                top: -120,
                right: -60,
                child: Container(
                  width: 340,
                  height: 340,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        const Color(0xFF6C5CE7).withOpacity(0.22),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: -100,
                left: -80,
                child: Container(
                  width: 320,
                  height: 320,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        const Color(0xFF00D2D3).withOpacity(0.12),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),

              // 2. Main Content
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Column(
                    children: [
                      // Top Bar (Optional dismiss if not force)
                      SizedBox(
                        height: 56,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF00D2D3),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Text(
                                  "SAFI ACADEMY OTA",
                                  style: TextStyle(
                                    color: Color(0xFF94A3B8),
                                    fontSize: 11,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 2,
                                  ),
                                ),
                              ],
                            ),
                            if (!_info.isForceUpdate && !_isDownloading)
                              IconButton(
                                icon: const Icon(Icons.close_rounded, color: Colors.white70),
                                onPressed: () => Navigator.of(context).pop(),
                              ),
                          ],
                        ),
                      ),

                      const Spacer(flex: 3),

                      // 3. Center Glowing Phone Icon (Directly matching Wirex One layout)
                      AnimatedBuilder(
                        animation: _pulseAnimation,
                        builder: (context, child) {
                          return Transform.scale(
                            scale: _pulseAnimation.value,
                            child: child,
                          );
                        },
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF6C5CE7).withOpacity(0.45),
                                blurRadius: 36,
                                spreadRadius: 6,
                              ),
                              BoxShadow(
                                color: Colors.white.withOpacity(0.3),
                                blurRadius: 18,
                              ),
                            ],
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.phone_android_rounded,
                              color: Color(0xFF070913),
                              size: 40,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 36),

                      // 4. Update Title
                      Text(
                        isRtl ? "به‌روزرسانی ضروری" : "Update required",
                        style: const TextStyle(
                          fontSize: 27,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: -0.5,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 14),

                      // 5. Update Description (Exact quote from Wirex One)
                      Text(
                        isRtl
                            ? "از عملکرد سریع‌تر، امنیت ارتقایافته و تجربه روان‌تر آکادمی سافی لذت ببرید."
                            : "Enjoy better performance, enhanced security, and the smoothest Safi Academy experience yet.",
                        style: TextStyle(
                          fontSize: 15,
                          height: 1.55,
                          fontWeight: FontWeight.w500,
                          color: Colors.white.withOpacity(0.72),
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 28),

                      // 6. Highlight Chips / Feature Badges
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 8,
                        runSpacing: 8,
                        children: _info.highlights.map((h) {
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1E293B).withOpacity(0.85),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color(0xFF6C5CE7).withOpacity(0.35),
                                width: 1,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.check_circle_rounded,
                                  color: Color(0xFF00D2D3),
                                  size: 14,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  h,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),

                      const Spacer(flex: 4),

                      // 7. Bottom Capsule Progress Bar / Action Button
                      _buildBottomAction(isRtl),

                      const SizedBox(height: 18),

                      // Version Indicator Tag
                      Text(
                        "CodePush Engine • v${_info.version}",
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.35),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1,
                        ),
                      ),

                      const SizedBox(height: 14),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds the signature capsule progress bar (Matching "Downloading 63%")
  Widget _buildBottomAction(bool isRtl) {
    if (_isCompleted) {
      return Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF6C5CE7), Color(0xFF5A49E0)],
          ),
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6C5CE7).withOpacity(0.5),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: _handleRestart,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.restart_alt_rounded, color: Colors.white, size: 22),
              const SizedBox(width: 8),
              Text(
                isRtl ? "راه‌اندازی مجدد برنامه" : "Restart to Apply Update",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (_isDownloading) {
      final percentage = (_progress * 100).clamp(0, 100).toInt();

      return Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          color: const Color(0xFF1E2433),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: Colors.white.withOpacity(0.08)),
        ),
        child: Stack(
          children: [
            // Smooth Progress Fill
            FractionallySizedBox(
              widthFactor: _progress.clamp(0.02, 1.0),
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF4834D4), Color(0xFF6C5CE7)],
                  ),
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6C5CE7).withOpacity(0.4),
                      blurRadius: 10,
                    ),
                  ],
                ),
              ),
            ),
            // Text matching "Downloading 63%"
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    isRtl ? "در حال دریافت $percentage٪" : "Downloading $percentage%",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    // Idle state: Download & Install button
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: _startDownload,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF1E2433),
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
            side: BorderSide(color: const Color(0xFF6C5CE7).withOpacity(0.4)),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.download_rounded, color: Color(0xFF6C5CE7), size: 20),
            const SizedBox(width: 8),
            Text(
              isRtl ? "دریافت به‌روزرسانی (OTA)" : "Download Update (OTA)",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14.5,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
