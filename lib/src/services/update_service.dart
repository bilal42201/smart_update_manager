import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../logic/update_resolver.dart';
import '../models/update_config.dart';
import '../models/update_state.dart';
import '../models/version_model.dart';

/// Orchestrates the update check process.
class UpdateService {
  /// Checks for updates and returns the [UpdateState].
  ///
  /// This fetches the current app version using [PackageInfo] and compares it
  /// with the provided [config].
  static Future<UpdateState> checkUpdate(UpdateConfig config) async {
    if (kIsWeb) return UpdateState.none;

    final packageInfo = await PackageInfo.fromPlatform();
    // Combine version and build number for robust comparison
    final currentVersion = AppVersion.parse(
      '${packageInfo.version}+${packageInfo.buildNumber}',
    );

    AppVersion? minimumRequiredVersion = config.minimumRequiredVersion;
    AppVersion? latestAvailableVersion = config.latestAvailableVersion;

    if (Platform.isAndroid) {
      minimumRequiredVersion =
          config.minimumRequiredAndroidVersion ?? minimumRequiredVersion;
      latestAvailableVersion =
          config.latestAndroidVersion ?? latestAvailableVersion;
    } else if (Platform.isIOS) {
      minimumRequiredVersion =
          config.minimumRequiredIOSVersion ?? minimumRequiredVersion;
      latestAvailableVersion =
          config.latestIOSVersion ?? latestAvailableVersion;
    } else if (Platform.isMacOS) {
      minimumRequiredVersion =
          config.minimumRequiredMacOSVersion ?? minimumRequiredVersion;
      latestAvailableVersion =
          config.latestMacOSVersion ?? latestAvailableVersion;
    } else if (Platform.isWindows) {
      minimumRequiredVersion =
          config.minimumRequiredWindowsVersion ?? minimumRequiredVersion;
      latestAvailableVersion =
          config.latestWindowsVersion ?? latestAvailableVersion;
    } else if (Platform.isLinux) {
      minimumRequiredVersion =
          config.minimumRequiredLinuxVersion ?? minimumRequiredVersion;
      latestAvailableVersion =
          config.latestLinuxVersion ?? latestAvailableVersion;
    }

    // If no versions are configured, return none
    if (minimumRequiredVersion == null && latestAvailableVersion == null) {
      return UpdateState.none;
    }

    // If we have minimum but no latest, use minimum for both to force update
    if (minimumRequiredVersion != null && latestAvailableVersion == null) {
      return UpdateResolver.resolve(
        current: currentVersion,
        minimum: minimumRequiredVersion,
        latest: minimumRequiredVersion,
      );
    }

    // Without a minimum, an available update is always optional.
    if (minimumRequiredVersion == null && latestAvailableVersion != null) {
      return UpdateResolver.resolve(
        current: currentVersion,
        minimum: currentVersion,
        latest: latestAvailableVersion,
      );
    }

    return UpdateResolver.resolve(
      current: currentVersion,
      minimum: minimumRequiredVersion!,
      latest: latestAvailableVersion!,
    );
  }

  /// Gets the store URL for the current platform based on the config.
  static Uri? getStoreUrl(UpdateConfig config) {
    if (kIsWeb) return null;

    if (config.customUrl != null) {
      return Uri.tryParse(config.customUrl!);
    }

    if (Platform.isAndroid && config.androidId != null) {
      return Uri.tryParse(
        'https://play.google.com/store/apps/details?id=${config.androidId}',
      );
    }

    if (Platform.isIOS && config.iosId != null) {
      return Uri.tryParse('https://apps.apple.com/app/id${config.iosId}');
    }

    if (Platform.isMacOS && config.macAppStoreId != null) {
      return Uri.tryParse(
        'macappstore://apps.apple.com/app/id${config.macAppStoreId}',
      );
    }

    if (Platform.isWindows && config.windowsStoreId != null) {
      return Uri.tryParse(
        'ms-windows-store://pdp/?productid=${config.windowsStoreId}',
      );
    }

    if (Platform.isLinux && config.linuxUpdateUrl != null) {
      return Uri.tryParse(config.linuxUpdateUrl!);
    }

    return null;
  }
}
