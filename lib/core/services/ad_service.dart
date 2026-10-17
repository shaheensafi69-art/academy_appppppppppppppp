import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:unity_ads_plugin/unity_ads_plugin.dart';

/// Central Ad Service managing Unity Ads Monetization for Feed, Reels, and Shop
class AdService {
  AdService._privateConstructor();
  static final AdService instance = AdService._privateConstructor();

  bool _isInitialized = false;
  bool get isInitialized => _isInitialized;

  // Placement IDs from Unity Monetization Dashboard
  static const String defaultAndroidGameId = '800394395';
  static const String defaultBannerPlacement = 'BP_Banner_Android';
  static const String defaultInterstitialPlacement = 'BP_Interstitial_Android';
  static const String defaultRewardedPlacement = 'BP_Rewarded_Android';

  // Frequency Control for Non-intrusive User Experience
  static const int feedAdInterval = 3; // 1 ad every 3 user posts
  static const int reelsAdInterval = 5; // 1 ad every 5 reels

  // Track status of loaded video placements
  final Map<String, bool> _loadedPlacements = {};

  bool isPlacementReady(String placementId) =>
      _loadedPlacements[placementId] == true;

  /// Check if the platform supports Unity Ads (Android & iOS)
  bool get isPlatformSupported =>
      !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  /// Game ID (configured from .env or official project ID)
  String get gameId {
    final envId = dotenv.env['UNITY_GAME_ID'];
    if (envId != null && envId.isNotEmpty) return envId;
    return defaultAndroidGameId;
  }

  /// Banner Placement ID
  String get bannerPlacementId {
    final envPlacement = dotenv.env['UNITY_BANNER_PLACEMENT_ID'];
    if (envPlacement != null && envPlacement.isNotEmpty) return envPlacement;
    return defaultBannerPlacement;
  }

  /// Interstitial Video Placement ID
  String get interstitialPlacementId {
    final envPlacement = dotenv.env['UNITY_INTERSTITIAL_PLACEMENT_ID'];
    if (envPlacement != null && envPlacement.isNotEmpty) return envPlacement;
    return defaultInterstitialPlacement;
  }

  /// Rewarded Video Placement ID
  String get rewardedPlacementId {
    final envPlacement = dotenv.env['UNITY_REWARDED_PLACEMENT_ID'];
    if (envPlacement != null && envPlacement.isNotEmpty) return envPlacement;
    return defaultRewardedPlacement;
  }

  /// Test Mode flag
  bool get isTestMode {
    final envTest = dotenv.env['UNITY_TEST_MODE'];
    return envTest?.toLowerCase() == 'true';
  }

  /// Initialize Unity Ads SDK and prepare placements
  Future<void> initialize() async {
    if (_isInitialized) return;
    if (!isPlatformSupported) {
      debugPrint('[AdService] Unity Ads skipped: platform is not Android or iOS');
      return;
    }

    try {
      await UnityAds.init(
        gameId: gameId,
        testMode: isTestMode,
        onComplete: () {
          _isInitialized = true;
          debugPrint('[AdService] ✅ Unity Ads initialized successfully (Game ID: $gameId)');
          preloadAds();
        },
        onFailed: (error, message) {
          debugPrint('[AdService] ❌ Unity Ads initialization failed: $error ($message)');
        },
      );
    } catch (e) {
      debugPrint('[AdService] Exception during Unity Ads init: $e');
    }
  }

  /// Preload Interstitial and Rewarded video ads into cache
  void preloadAds() {
    loadPlacement(interstitialPlacementId);
    loadPlacement(rewardedPlacementId);
  }

  /// Load a specific placement in the background
  void loadPlacement(String placementId) {
    if (!isPlatformSupported) return;

    debugPrint('[AdService] ⏳ Preloading Unity Ad placement: $placementId');
    try {
      UnityAds.load(
        placementId: placementId,
        onComplete: (id) {
          _loadedPlacements[id] = true;
          debugPrint('[AdService] 🎯 Unity Ad placement ready: $id');
        },
        onFailed: (id, error, message) {
          _loadedPlacements[id] = false;
          debugPrint('[AdService] ❌ Unity Ad load failed for $id: $error - $message');
        },
      );
    } catch (e) {
      debugPrint('[AdService] Exception loading placement $placementId: $e');
    }
  }

  /// Show Interstitial Video Ad
  void showInterstitialAd({
    VoidCallback? onStart,
    VoidCallback? onComplete,
    VoidCallback? onFailed,
    VoidCallback? onSkipped,
  }) {
    showVideoAd(
      placementId: interstitialPlacementId,
      onStart: onStart,
      onComplete: onComplete,
      onFailed: onFailed,
      onSkipped: onSkipped,
    );
  }

  /// Show Rewarded Video Ad
  void showRewardedAd({
    VoidCallback? onStart,
    VoidCallback? onComplete,
    VoidCallback? onFailed,
    VoidCallback? onSkipped,
  }) {
    showVideoAd(
      placementId: rewardedPlacementId,
      onStart: onStart,
      onComplete: onComplete,
      onFailed: onFailed,
      onSkipped: onSkipped,
    );
  }

  /// Generic method to show a video ad and automatically replenish
  void showVideoAd({
    required String placementId,
    VoidCallback? onStart,
    VoidCallback? onComplete,
    VoidCallback? onFailed,
    VoidCallback? onSkipped,
  }) {
    if (!isPlatformSupported) {
      onFailed?.call();
      return;
    }

    _loadedPlacements[placementId] = false;

    try {
      UnityAds.showVideoAd(
        placementId: placementId,
        onStart: (id) {
          debugPrint('[AdService] ▶️ Video ad started: $id');
          onStart?.call();
        },
        onComplete: (id) {
          debugPrint('[AdService] ✅ Video ad completed: $id');
          onComplete?.call();
          // Reload immediately for the next impression
          loadPlacement(id);
        },
        onSkipped: (id) {
          debugPrint('[AdService] ⏭️ Video ad skipped: $id');
          onSkipped?.call();
          loadPlacement(id);
        },
        onFailed: (id, error, message) {
          debugPrint('[AdService] ❌ Video ad failed: $id ($error: $message)');
          onFailed?.call();
          loadPlacement(id);
        },
        onClick: (id) {
          debugPrint('[AdService] 👆 Video ad clicked: $id');
        },
      );
    } catch (e) {
      debugPrint('[AdService] Exception showing video ad: $e');
      onFailed?.call();
      loadPlacement(placementId);
    }
  }

  /// Helper to calculate total item count with ads interleaved every [interval] items
  int calculateTotalCount(int rawItemCount, int interval) {
    if (rawItemCount == 0 || interval <= 0) return 0;
    final adCount = rawItemCount ~/ interval;
    return rawItemCount + adCount;
  }

  /// Check if the index is an Ad slot
  bool isAdPosition(int index, int interval) {
    if (interval <= 0 || index < interval) return false;
    return (index + 1) % (interval + 1) == 0;
  }

  /// Map raw index (ignoring ad slots) from a combined index
  int getRawItemIndex(int index, int interval) {
    if (interval <= 0) return index;
    final adCountBefore = (index + 1) ~/ (interval + 1);
    return index - adCountBefore;
  }
}
