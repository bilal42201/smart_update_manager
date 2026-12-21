import 'dart:io';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import '../models/update_state.dart';

/// Default dialog for update prompts.
class UpdateDialog extends StatelessWidget {
  /// The current state of the update.
  final UpdateState state;

  /// The title of the dialog.
  final String title;

  /// The message content of the dialog.
  final String message;

  /// The text for the update button.
  final String updateButtonText;

  /// The text for the later/dismiss button.
  final String? laterButtonText;

  /// Callback when the update button is pressed.
  final VoidCallback onUpdate;

  /// Callback when the later button is pressed.
  final VoidCallback? onLater;

  /// Optional style for the update button.
  final ButtonStyle? updateButtonStyle;

  /// Optional style for the later button.
  final ButtonStyle? laterButtonStyle;

  /// Optional style for the dialog title.
  final TextStyle? titleTextStyle;

  /// Optional style for the dialog message.
  final TextStyle? messageTextStyle;

  const UpdateDialog({
    super.key,
    required this.state,
    required this.title,
    required this.message,
    required this.updateButtonText,
    required this.onUpdate,
    this.laterButtonText,
    this.onLater,
    this.updateButtonStyle,
    this.laterButtonStyle,
    this.titleTextStyle,
    this.messageTextStyle,
  });

  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      return _buildCupertinoDialog(context);
    }
    return _buildMaterialDialog(context);
  }

  Widget _buildMaterialDialog(BuildContext context) {
    final bool isForce = state == UpdateState.force;

    return PopScope(
      canPop: !isForce,
      child: AlertDialog(
        title: Text(title, style: titleTextStyle),
        content: Text(message, style: messageTextStyle),
        actions: [
          if (!isForce && laterButtonText != null)
            TextButton(
              onPressed: onLater,
              style: laterButtonStyle,
              child: Text(laterButtonText!),
            ),
          ElevatedButton(
            onPressed: onUpdate,
            style: updateButtonStyle,
            child: Text(updateButtonText),
          ),
        ],
      ),
    );
  }

  Widget _buildCupertinoDialog(BuildContext context) {
    final bool isForce = state == UpdateState.force;

    return PopScope(
      canPop: !isForce,
      child: CupertinoAlertDialog(
        title: Text(title, style: titleTextStyle),
        content: Text(message, style: messageTextStyle),
        actions: [
          if (!isForce && laterButtonText != null)
            CupertinoDialogAction(
              onPressed: onLater,
              child: Text(
                laterButtonText!,
                style: laterButtonStyle != null
                    ? TextStyle(
                        color: laterButtonStyle!.foregroundColor?.resolve({}),
                      )
                    : null,
              ),
            ),
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: onUpdate,
            child: Text(
              updateButtonText,
              style: updateButtonStyle != null
                  ? TextStyle(
                      color: updateButtonStyle!.foregroundColor?.resolve({}),
                    )
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}
