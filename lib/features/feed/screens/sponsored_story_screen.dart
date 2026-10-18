import 'dart:async';
import 'package:flutter/material.dart';
import 'package:unity_ads_plugin/unity_ads_plugin.dart';
import '../../../core/services/ad_service.dart';
import '../../../core/theme/app_theme_service.dart';

class SponsoredStoryScreen extends StatefulWidget {
  const SponsoredStoryScreen({super.key});

  @override
  State<SponsoredStoryScreen> createState() => _SponsoredStoryScreenState();
}

class _SponsoredStoryScreenState extends State<SponsoredStoryScreen> {
  Timer? _timer;
  double _progress = 0.0;
  static const int _durationSeconds = 6;
  bool _bannerFailed = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    const tick = Duration(milliseconds: 50);
    final totalTicks = (_durationSeconds * 1000) / 50;
    _timer = Timer.periodic(tick, (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      setState(() {
        _progress += 1.0 / totalTicks;
        if (_progress >= 1.0) {
          t.cancel();
          Navigator.pop(context);
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppThemeService.instance.current;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0F1D),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: GestureDetector(
              onTapDown: (_) => _timer?.cancel(),
              onTapUp: (_) => _startTimer(),
              child: Stack(
                children: [
              // Top Progress Bar
              Positioned(
                top: 8,
                left: 12,
                right: 12,
                child: LinearProgressIndicator(
                  value: _progress.clamp(0.0, 1.0),
                  backgroundColor: Colors.white24,
                  valueColor: AlwaysStoppedAnimation<Color>(palette.primary),
                  minHeight: 3.5,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),

              // Header: Sponsored Info + Close
              Positioned(
                top: 20,
                left: 16,
                right: 16,
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        gradient: palette.gradient,
                        shape: BoxShape.circle,
                      ),
                      child: const CircleAvatar(
                        radius: 18,
                        backgroundColor: Colors.black,
                        child: Icon(
                          Icons.campaign_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Safi Academy Official Partner',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 1,
                          ),
                          decoration: BoxDecoration(
                            color: palette.primary.withValues(alpha: 0.25),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            'Sponsored Ad • تبلیغات ویژه',
                            style: TextStyle(
                              color: palette.primary,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white70),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),

              // Center: Unity Banner Ad or Sponsored Card
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: (AdService.instance.isPlatformSupported && !_bannerFailed)
                      ? Container(
                          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                          decoration: BoxDecoration(
                            color: palette.surface,
                            borderRadius: BorderRadius.circular(28),
                            border: Border.all(color: palette.cardBorder),
                            boxShadow: [
                              BoxShadow(
                                color: palette.primary.withValues(alpha: 0.15),
                                blurRadius: 30,
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              UnityBannerAd(
                                placementId: AdService.instance.bannerPlacementId,
                                onLoad: (id) => debugPrint('[SponsoredStory] Banner loaded: $id'),
                                onFailed: (id, error, message) {
                                  debugPrint('[SponsoredStory] Banner failed: $id ($error)');
                                  if (mounted) setState(() => _bannerFailed = true);
                                },
                              ),
                            ],
                          ),
                        )
                      : _buildSponsoredCard(palette),
                ),
              ),

              // Bottom CTA
              Positioned(
                bottom: 24,
                left: 24,
                right: 24,
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: palette.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 8,
                    ),
                    onPressed: () {
                      if (AdService.instance.isPlatformSupported) {
                        AdService.instance.showInterstitialAd();
                      }
                    },
                    icon: const Icon(Icons.open_in_new, size: 18),
                    label: const Text(
                      'مشاهده جزییات پیشنهاد • View Offer',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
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

  Widget _buildSponsoredCard(LuxuryPalette palette) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: palette.cardBorder),
        boxShadow: [
          BoxShadow(
            color: palette.primary.withValues(alpha: 0.15),
            blurRadius: 30,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: palette.gradient,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.star_rounded,
              color: Colors.white,
              size: 42,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Safi Elite Trader Club',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'دسترسی ویژه به ربات‌های سودده الگوریتمی، سیگنال‌های کریپتو و متاتریدر با ضمانت بازگشت وجه.',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 13,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _featureChip('بک‌تست ۳ ساله', palette),
              const SizedBox(width: 8),
              _featureChip('پشتیبانی ۲۴/۷', palette),
            ],
          ),
        ],
      ),
    );
  }

  Widget _featureChip(String label, LuxuryPalette palette) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: palette.primary.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: palette.primary.withValues(alpha: 0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: palette.primary,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
