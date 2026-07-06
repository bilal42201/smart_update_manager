import 'package:flutter/material.dart';
import 'models/update_config.dart';
import 'models/update_state.dart';
import 'services/store_service.dart';
import 'services/update_service.dart';
import 'ui/update_dialogs.dart';

/// The main entry point for the Flutter App Update Manager.
class SmartUpdateManager {
  /// Checks for an update and shows the appropriate dialog if required.
  ///
  /// Returns the resolved [UpdateState].
  ///
  /// [config] defines the version thresholds and store identifiers.
  /// [forceUpdateTitle] custom title for force updates.
  /// [forceUpdateMessage] custom message for force updates.
  /// [softUpdateTitle] custom title for soft updates.
  /// [softUpdateMessage] custom message for soft updates.
  /// [updateButtonText] custom text for the update button.
  /// [laterButtonText] custom text for the later button (soft updates only).
  /// [barrierDismissible] whether the dialog can be dismissed by tapping outside (soft updates only).
  /// [dialogBuilder] a custom builder to provide your own dialog UI.
  /// [updateButtonStyle] optional style for the update button.
  /// [laterButtonStyle] optional style for the later button.
  /// [titleTextStyle] optional style for the dialog title.
  /// [messageTextStyle] optional style for the dialog message.
  static Future<UpdateState> checkAndShowUpdate(
    BuildContext context, {
    required UpdateConfig config,
    String? forceUpdateTitle,
    String? forceUpdateMessage,
    String? softUpdateTitle,
    String? softUpdateMessage,
    String? updateButtonText,
    String? laterButtonText,
    bool barrierDismissible = false,
    Widget Function(BuildContext context, UpdateState state,
            VoidCallback onUpdate, VoidCallback? onLater)?
        dialogBuilder,
    ButtonStyle? updateButtonStyle,
    ButtonStyle? laterButtonStyle,
    TextStyle? titleTextStyle,
    TextStyle? messageTextStyle,
  }) async {
    final state = await UpdateService.checkUpdate(config);
    final storeUrl = UpdateService.getStoreUrl(config);

    if (state == UpdateState.none || storeUrl == null || !context.mounted) {
      return state;
    }

    final isForce = state == UpdateState.force;

    await showDialog(
      context: context,
      barrierDismissible: isForce ? false : barrierDismissible,
      builder: (dialogContext) {
        final onUpdate = () async {
          if (!isForce && dialogContext.mounted) {
            Navigator.of(dialogContext).pop();
          }
          await StoreService.openStore(
            androidId: config.androidId,
            iosId: config.iosId,
            macAppStoreId: config.macAppStoreId,
            windowsStoreId: config.windowsStoreId,
            linuxUpdateUrl: config.linuxUpdateUrl,
            customUrl: config.customUrl,
          );
        };
        final onLater = isForce ? null : () => Navigator.of(dialogContext).pop();

        if (dialogBuilder != null) {
          return dialogBuilder(dialogContext, state, onUpdate, onLater);
        }

        return UpdateDialog(
          state: state,
          title: isForce
              ? (forceUpdateTitle ?? 'Update Required')
              : (softUpdateTitle ?? 'Update Available'),
          message: isForce
              ? (forceUpdateMessage ??
                  'A new version of the app is required to continue.')
              : (softUpdateMessage ??
                  'A new version is available. Would you like to update now?'),
          updateButtonText: updateButtonText ?? 'Update Now',
          laterButtonText: laterButtonText ?? 'Later',
          onUpdate: onUpdate,
          onLater: onLater,
          updateButtonStyle: updateButtonStyle,
          laterButtonStyle: laterButtonStyle,
          titleTextStyle: titleTextStyle,
          messageTextStyle: messageTextStyle,
        );
      },
    );

    return state;
  }

  /// Manually check for update state without showing UI.
  static Future<UpdateState> checkUpdate(UpdateConfig config) {
    return UpdateService.checkUpdate(config);
  }
}
