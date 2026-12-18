import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

/// Handles redirection to the appropriate app store.
class StoreService {
  /// Opens the store page for the given app ID or custom URL.
  ///
  /// On Android, it uses the [androidId] (package name).
  /// On iOS, it uses the [iosId] (App Store ID).
  /// On macOS, it uses the [macAppStoreId] (App Store ID).
  /// On Windows, it uses the [windowsStoreId] (Microsoft Store product ID).
  /// On Linux, it uses the [linuxUpdateUrl].
  /// If [customUrl] is provided, it will be used instead.
  static Future<bool> openStore({
    String? androidId,
    String? iosId,
    String? macAppStoreId,
    String? windowsStoreId,
    String? linuxUpdateUrl,
    String? customUrl,
  }) async {
    if (kIsWeb) return false;

    if (customUrl != null) {
      return _launchUrl(customUrl);
    }

    if (Platform.isAndroid && androidId != null) {
      final url = 'https://play.google.com/store/apps/details?id=$androidId';
      return _launchUrl(url);
    }

    if (Platform.isIOS && iosId != null) {
      final url = 'https://apps.apple.com/app/id$iosId';
      return _launchUrl(url);
    }

    if (Platform.isMacOS && macAppStoreId != null) {
      final url = 'macappstore://apps.apple.com/app/id$macAppStoreId';
      return _launchUrl(url);
    }

    if (Platform.isWindows && windowsStoreId != null) {
      final url = 'ms-windows-store://pdp/?productid=$windowsStoreId';
      return _launchUrl(url);
    }

    if (Platform.isLinux && linuxUpdateUrl != null) {
      return _launchUrl(linuxUpdateUrl);
    }

    return false;
  }

  static Future<bool> _launchUrl(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return false;
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Error launching store: $e');
      return false;
    }
  }
}
