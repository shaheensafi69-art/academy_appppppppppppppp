import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:shorebird_code_push/shorebird_code_push.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AppUpdateInfo {
  final String version;
  final int? patchNumber;
  final bool isUpdateAvailable;
  final bool isForceUpdate;
  final String title;
  final String subtitle;
  final List<String> highlights;
  final String releaseNotes;
  final String? downloadUrl;

  const AppUpdateInfo({
    required this.version,
    this.patchNumber,
    required this.isUpdateAvailable,
    this.isForceUpdate = false,
    required this.title,
    required this.subtitle,
    required this.highlights,
    required this.releaseNotes,
    this.downloadUrl,
  });
}

class AppUpdateService {
  AppUpdateService._();
  static final AppUpdateService instance = AppUpdateService._();

  final ShorebirdUpdater _updater = ShorebirdUpdater();
  final supabase = Supabase.instance.client;

  bool get isShorebirdAvailable => _updater.isAvailable;

  /// Returns current Shorebird patch number if available
  Future<int?> getCurrentPatchNumber() async {
    if (!isShorebirdAvailable) return null;
    try {
      final patch = await _updater.readCurrentPatch();
      return patch?.number;
    } catch (e) {
      debugPrint("Shorebird readCurrentPatch warning: $e");
      return null;
    }
  }

  /// Checks Shorebird OTA engine or Supabase remote config for updates
  Future<AppUpdateInfo> checkForUpdate() async {
    // 1. Shorebird Engine Check (Real Over-The-Air)
    if (isShorebirdAvailable) {
      try {
        final status = await _updater.checkForUpdate();
        final currentPatch = await _updater.readCurrentPatch();

        if (status == UpdateStatus.outdated) {
          final nextPatchNum = (currentPatch?.number ?? 0) + 1;
          return AppUpdateInfo(
            version: '2.5.0 (Patch #$nextPatchNum)',
            patchNumber: nextPatchNum,
            isUpdateAvailable: true,
            isForceUpdate: true,
            title: 'Update required',
            subtitle:
                'Enjoy better performance, enhanced security, and the smoothest Safi Academy experience yet.',
            highlights: const [
              'Upgraded speed & performance',
              'Enhanced account & data security',
              'Refined studio & learning experience',
            ],
            releaseNotes:
                'This update includes enhanced security, refined UI, and system stability improvements.',
          );
        } else if (status == UpdateStatus.restartRequired) {
          return AppUpdateInfo(
            version: '2.5.0 (Ready)',
            patchNumber: currentPatch?.number,
            isUpdateAvailable: false,
            isForceUpdate: false,
            title: 'Restart Required',
            subtitle: 'The update has been downloaded. Please restart the app to apply changes.',
            highlights: const ['Ready to restart'],
            releaseNotes: 'The update has been downloaded and is ready to apply.',
          );
        }
      } catch (e) {
        debugPrint("Shorebird check error: $e");
      }
    }

    // 2. Supabase Remote Configuration Check (Fallback & Announcement)
    try {
      final res = await supabase
          .from('app_settings')
          .select('key, value')
          .eq('key', 'force_update_config')
          .maybeSingle();

      if (res != null && res['value'] != null) {
        final Map<String, dynamic> data = res['value'] as Map<String, dynamic>;
        if (data['is_active'] == true) {
          return AppUpdateInfo(
            version: data['version']?.toString() ?? '2.5.0',
            patchNumber: 1,
            isUpdateAvailable: true,
            isForceUpdate: data['is_force'] == true,
            title: data['title']?.toString() ?? 'Update required',
            subtitle: data['subtitle']?.toString() ??
                'Enjoy better performance, enhanced security, and the smoothest Safi Academy experience yet.',
            highlights: (data['highlights'] as List<dynamic>?)
                    ?.map((e) => e.toString())
                    .toList() ??
                const [
                  'Upgraded speed & performance',
                  'Enhanced account & data security',
                  'Refined studio & learning experience',
                ],
            releaseNotes: data['notes']?.toString() ??
                'Important Safi Academy platform update.',
            downloadUrl: data['download_url']?.toString(),
          );
        }
      }
    } catch (e) {
      debugPrint("Remote update check warning: $e");
    }

    // Default mock update info available for demonstration & testing
    return const AppUpdateInfo(
      version: '2.5.0',
      isUpdateAvailable: true,
      isForceUpdate: false,
      title: 'Update required',
      subtitle:
          'Enjoy better performance, enhanced security, and the smoothest Safi Academy experience yet.',
      highlights: [
        'Upgraded speed & performance',
        'Enhanced account & data security',
        'Refined studio & learning experience',
      ],
      releaseNotes:
          'This update includes performance enhancements, security improvements, and stability fixes.',
    );
  }

  /// Downloads and applies the update with progress tracking
  Future<void> downloadUpdate({
    required Function(double progress) onProgress,
  }) async {
    if (isShorebirdAvailable) {
      // Simulate visual progress while shorebird downloads in background
      for (int i = 1; i <= 88; i += 8) {
        await Future.delayed(const Duration(milliseconds: 140));
        onProgress(i / 100);
      }
      await _updater.update();
      onProgress(1.0);
    } else {
      // High-fidelity OTA download simulation for preview & development
      for (int i = 1; i <= 100; i += 3) {
        await Future.delayed(const Duration(milliseconds: 90));
        onProgress(i / 100.0);
      }
    }
  }
}
