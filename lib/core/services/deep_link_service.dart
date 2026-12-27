import 'dart:async';
import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';

class DeepLinkService {
  static final DeepLinkService _instance = DeepLinkService._internal();
  factory DeepLinkService() => _instance;
  DeepLinkService._internal();

  final AppLinks _appLinks = AppLinks();
  StreamSubscription<Uri>? _linkSubscription;

  Future<void> init(GlobalKey<NavigatorState> navKey) async {
    // 1. دریافت لینک اولیه (در صورتی که برنامه با کلیک روی لینک باز شده باشد)
    try {
      final initialUri = await _appLinks.getInitialLink();
      if (initialUri != null) {
        _handleUri(initialUri, navKey);
      }
    } catch (e) {
      debugPrint('[DeepLinkService] Initial link error: $e');
    }

    // 2. گوش دادن به لینک‌های دریافتی هنگام باز بودن یا در پس‌زمینه بودن برنامه
    _linkSubscription = _appLinks.uriLinkStream.listen(
      (uri) {
        _handleUri(uri, navKey);
      },
      onError: (err) {
        debugPrint('[DeepLinkService] Stream error: $err');
      },
    );
  }

  void _handleUri(Uri uri, GlobalKey<NavigatorState> navKey) {
    debugPrint('[DeepLinkService] Ignoring unsupported deep link: $uri');
  }

  void dispose() {
    _linkSubscription?.cancel();
  }
}
