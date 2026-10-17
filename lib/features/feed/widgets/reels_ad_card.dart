import 'package:flutter/material.dart';
import 'package:unity_ads_plugin/unity_ads_plugin.dart';
import '../../../core/services/ad_service.dart';
import '../../../core/services/language_service.dart';

/// A full-screen non-intrusive Reel Ad card powered by Unity Ads that users can swipe past
class ReelsAdCard extends StatefulWidget {
  const ReelsAdCard({super.key});

  @override
  State<ReelsAdCard> createState() => _ReelsAdCardState();
}

class _ReelsAdCardState extends State<ReelsAdCard> {
  static const Color brandPrimary = Color(0xFF6366F1);
  static const Color bgDark = Color(0xFF0F172A);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: bgDark,
      child: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: MediaQuery.of(context).size.height * 0.25,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  width: 250,
                  height: 250,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: brandPrimary.withOpacity(0.2),
                        blurRadius: 90,
                        spreadRadius: 40,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: brandPrimary.withOpacity(0.18),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: brandPrimary.withOpacity(0.4),
                          width: 1.2,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.campaign_rounded,
                            size: 16,
                            color: brandPrimary,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            context.l10n.sponsored,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.12),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.5),
                            blurRadius: 25,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: brandPrimary.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.school_rounded,
                                color: brandPrimary,
                                size: 32,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            "Safi Academy Pro",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Learn Trading, Coding & Modern Tech Skills with certified certificates.",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.75),
                              fontSize: 13,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Unity Banner Ad in Reel Card if on supported device
                          if (AdService.instance.isPlatformSupported)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: UnityBannerAd(
                                placementId: AdService.instance.bannerPlacementId,
                                onLoad: (id) => debugPrint('[ReelsAdCard] Banner loaded: $id'),
                                onFailed: (id, error, message) => debugPrint('[ReelsAdCard] Banner failed: $id ($error)'),
                              ),
                            ),

                          const SizedBox(height: 14),
                          SizedBox(
                            width: double.infinity,
                            height: 44,
                            child: ElevatedButton.icon(
                              icon: const Icon(Icons.play_circle_fill_rounded, size: 20),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: brandPrimary,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              onPressed: () {
                                if (AdService.instance.isPlatformSupported) {
                                  AdService.instance.showInterstitialAd();
                                }
                              },
                              label: Text(
                                context.l10n.installNow,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.keyboard_double_arrow_up_rounded,
                          color: Colors.white.withOpacity(0.6),
                          size: 20,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          context.l10n.swipeUpForNextReel,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.6),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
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
    );
  }
}
