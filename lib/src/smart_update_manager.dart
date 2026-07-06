import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'app_version.dart';
import 'update_config.dart';
import 'update_state.dart';
import 'default_update_dialog.dart';

class SmartUpdateManager {
  static Future<void> checkAndShowUpdate(
    BuildContext context, {
    required UpdateConfig config,
    Widget Function(BuildContext, UpdateState, VoidCallback, VoidCallback?)? dialogBuilder,
    Color? backgroundColor,
    double? borderRadius,
    EdgeInsets? dialogPadding,
    double? buttonBorderRadius,
    TextStyle? titleStyle,
    TextStyle? messageStyle,
    TextStyle? buttonStyle,
  }) async {
    // Get current app version using package_info_plus
    final packageInfo = await PackageInfo.fromPlatform();
    final currentVersion = AppVersion.parse(packageInfo.version);

    // Determine update state
    UpdateState state;
    if (currentVersion < config.minimumRequiredVersion) {
      state = UpdateState.force;
    } else if (currentVersion < config.latestAvailableVersion) {
      state = UpdateState.soft;
    } else {
      // No update needed
      return;
    }

    // Open store
    Future<void> openStore() async {
      Uri? uri;

      if (config.customUpdateUrl != null) {
        uri = Uri.parse(config.customUpdateUrl!);
      } else if (!kIsWeb) {
        if (defaultTargetPlatform == TargetPlatform.android &&
            config.androidId != null) {
          uri = Uri.parse(
              'https://play.google.com/store/apps/details?id=${config.androidId}');
        } else if (defaultTargetPlatform == TargetPlatform.iOS &&
            config.iosId != null) {
          uri = Uri.parse('https://apps.apple.com/app/id${config.iosId}');
        } else if (defaultTargetPlatform == TargetPlatform.macOS &&
            config.macAppStoreId != null) {
          uri =
              Uri.parse('macappstore://apps.apple.com/app/id${config.macAppStoreId}');
        } else if (defaultTargetPlatform == TargetPlatform.windows &&
            config.windowsStoreId != null) {
          uri =
              Uri.parse('ms-windows-store://pdp/?productid=${config.windowsStoreId}');
        }
      }

      if (uri != null) {
        try {
          await launchUrl(
            uri,
            mode: LaunchMode.externalApplication,
          );
        } catch (e) {
          debugPrint('Error launching store: $e');
        }
      }
    }

    // Show dialog
    if (!context.mounted) return;

    if (dialogBuilder != null) {
      await showDialog(
        context: context,
        barrierDismissible: state == UpdateState.soft,
        builder: (context) => dialogBuilder(
          context,
          state,
          () async {
            await openStore();
            if (state == UpdateState.soft && context.mounted) {
              Navigator.of(context).pop();
            }
          },
          state == UpdateState.soft
              ? () => Navigator.of(context).pop()
              : null,
        ),
      );
    } else {
      await showDialog(
        context: context,
        barrierDismissible: state == UpdateState.soft,
        builder: (context) => DefaultUpdateDialog(
          state: state,
          backgroundColor: backgroundColor,
          borderRadius: borderRadius,
          dialogPadding: dialogPadding,
          buttonBorderRadius: buttonBorderRadius,
          titleStyle: titleStyle,
          messageStyle: messageStyle,
          buttonStyle: buttonStyle,
          onUpdate: () async {
            await openStore();
            if (state == UpdateState.soft && context.mounted) {
              Navigator.of(context).pop();
            }
          },
          onLater: state == UpdateState.soft
              ? () => Navigator.of(context).pop()
              : null,
        ),
      );
    }
  }

  // Keep the original checkForUpdate() for backward compatibility
  static Future<void> checkForUpdate({
    required BuildContext context,
    String? currentVersion,
    required String latestVersion,
    String? updateUrl,
    String? androidPackageName,
    String? iOSAppStoreId,
    String? macAppStoreId,
    String? windowsStoreId,
    UpdateState? type,
    Widget Function(BuildContext, UpdateState, VoidCallback, VoidCallback?)?
        dialogBuilder,
    Color? backgroundColor,
    double? borderRadius,
    EdgeInsets? dialogPadding,
    double? buttonBorderRadius,
    TextStyle? titleStyle,
    TextStyle? messageStyle,
    TextStyle? buttonStyle,
  }) async {
    // Get current version from package_info_plus if not provided
    currentVersion ??= (await PackageInfo.fromPlatform()).version;

    // Version comparison using pub_semver
    final current = AppVersion.parse(currentVersion);
    final latest = AppVersion.parse(latestVersion);

    if (current >= latest) return;

    // Determine update state (default to soft)
    final updateState = type ?? UpdateState.soft;

    // Create config
    final config = UpdateConfig(
      minimumRequiredVersion: updateState == UpdateState.force ? latest : current,
      latestAvailableVersion: latest,
      androidId: androidPackageName,
      iosId: iOSAppStoreId,
      macAppStoreId: macAppStoreId,
      windowsStoreId: windowsStoreId,
      customUpdateUrl: updateUrl,
    );

    // Call checkAndShowUpdate
    await checkAndShowUpdate(
      context,
      config: config,
      dialogBuilder: dialogBuilder,
      backgroundColor: backgroundColor,
      borderRadius: borderRadius,
      dialogPadding: dialogPadding,
      buttonBorderRadius: buttonBorderRadius,
      titleStyle: titleStyle,
      messageStyle: messageStyle,
      buttonStyle: buttonStyle,
    );
  }
}
