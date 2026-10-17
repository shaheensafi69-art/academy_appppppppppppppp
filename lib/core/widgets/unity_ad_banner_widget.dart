import 'package:flutter/material.dart';
import 'package:unity_ads_plugin/unity_ads_plugin.dart';
import '../services/ad_service.dart';

class UnityAdBannerWidget extends StatefulWidget {
  final EdgeInsetsGeometry? margin;
  final double borderRadius;

  const UnityAdBannerWidget({
    super.key,
    this.margin,
    this.borderRadius = 16,
  });

  @override
  State<UnityAdBannerWidget> createState() => _UnityAdBannerWidgetState();
}

class _UnityAdBannerWidgetState extends State<UnityAdBannerWidget> {
  bool _hasError = false;

  static const Color brandPrimary = Color(0xFF6C5CE7);
  static const Color surfaceWhite = Colors.white;
  static const Color cardBorder = Color(0xFFEDF2F7);

  @override
  Widget build(BuildContext context) {
    if (AdService.instance.isPlatformSupported && !_hasError) {
      return Container(
        margin: widget.margin ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.symmetric(vertical: 8),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: surfaceWhite,
          borderRadius: BorderRadius.circular(widget.borderRadius),
          border: Border.all(color: cardBorder, width: 1.2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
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
            debugPrint('[UnityAdBannerWidget] Banner clicked: $placementId');
          },
          onFailed: (placementId, error, message) {
            debugPrint('[UnityAdBannerWidget] Banner failed: $placementId ($error - $message)');
            if (mounted) {
              setState(() {
                _hasError = true;
              });
            }
          },
        ),
      );
    }

    // High quality fallback sponsored banner card
    return Container(
      margin: widget.margin ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: surfaceWhite,
        borderRadius: BorderRadius.circular(widget.borderRadius),
        border: Border.all(color: cardBorder, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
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
              Icons.campaign_rounded,
              color: brandPrimary,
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
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: brandPrimary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        'SPONSORED',
                        style: TextStyle(
                          color: brandPrimary,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Expanded(
                      child: Text(
                        'Safi Academy Pro',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Color(0xFF1E293B),
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                const Text(
                  'Access verified fintech certificates, trading bots & expert courses.',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          TextButton(
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              backgroundColor: brandPrimary,
              foregroundColor: Colors.white,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {
              if (AdService.instance.isPlatformSupported) {
                AdService.instance.showInterstitialAd();
              }
            },
            child: const Text(
              'Visit',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
