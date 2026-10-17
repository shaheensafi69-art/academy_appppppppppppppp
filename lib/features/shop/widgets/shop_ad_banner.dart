import 'package:flutter/material.dart';
import 'package:unity_ads_plugin/unity_ads_plugin.dart';
import '../../../core/services/ad_service.dart';
import '../../../core/theme/app_theme_service.dart';

class ShopAdBanner extends StatefulWidget {
  const ShopAdBanner({super.key});

  @override
  State<ShopAdBanner> createState() => _ShopAdBannerState();
}

class _ShopAdBannerState extends State<ShopAdBanner> {
  bool _hasError = false;

  @override
  Widget build(BuildContext context) {
    final palette = AppThemeService.instance.current;

    // If Unity Ads is supported and hasn't errored out, show the Unity Banner Ad
    if (AdService.instance.isPlatformSupported && !_hasError) {
      return Container(
        width: double.infinity,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: palette.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: palette.cardBorder),
        ),
        child: UnityBannerAd(
          placementId: AdService.instance.bannerPlacementId,
          onLoad: (placementId) {
            if (mounted) {
              setState(() {
                _hasError = false;
              });
            }
          },
          onClick: (placementId) {
            debugPrint('[ShopAdBanner] Unity Banner clicked: $placementId');
          },
          onFailed: (placementId, error, message) {
            debugPrint('[ShopAdBanner] Banner failed: $placementId ($error - $message)');
            if (mounted) {
              setState(() {
                _hasError = true;
              });
            }
          },
        ),
      );
    }

    // Guaranteed tier: Luxurious sponsored card so the ad slot is never empty or collapsed
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            palette.primary.withValues(alpha: 0.15),
            palette.secondary.withValues(alpha: 0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: palette.primary.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: palette.primary.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.verified_rounded,
              color: palette.primary,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: palette.primary,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        'AD',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      'Safi Trading Terminal Pro',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  'تخفیف ویژه لایسنس‌های معاملاتی برای دانشجویان اکادمی صفی',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.65),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
