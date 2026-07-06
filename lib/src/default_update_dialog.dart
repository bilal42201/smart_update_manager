import 'package:flutter/material.dart';
import 'update_state.dart';

class DefaultUpdateDialog extends StatelessWidget {
  final UpdateState state;
  final VoidCallback onUpdate;
  final VoidCallback? onLater;
  final Color? backgroundColor;
  final double? borderRadius;
  final EdgeInsets? dialogPadding;
  final double? buttonBorderRadius;
  final TextStyle? titleStyle;
  final TextStyle? messageStyle;
  final TextStyle? buttonStyle;

  const DefaultUpdateDialog({
    super.key,
    required this.state,
    required this.onUpdate,
    this.onLater,
    this.backgroundColor,
    this.borderRadius,
    this.dialogPadding,
    this.buttonBorderRadius,
    this.titleStyle,
    this.messageStyle,
    this.buttonStyle,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius ?? 12.0),
      ),
      contentPadding: dialogPadding ??
          const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      title: Text(
        state == UpdateState.force ? 'Required Update' : 'Update Available',
        style: titleStyle ??
            const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
      ),
      content: Text(
        state == UpdateState.force
            ? 'A new version of the app is required to continue.'
            : 'A new version of the app is available.',
        style: messageStyle,
      ),
      actions: [
        if (state == UpdateState.soft && onLater != null)
          TextButton(
            onPressed: onLater,
            style: TextButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(buttonBorderRadius ?? 8.0),
              ),
            ),
            child: Text(
              'Later',
              style: buttonStyle,
            ),
          ),
        ElevatedButton(
          onPressed: onUpdate,
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(buttonBorderRadius ?? 8.0),
            ),
          ),
          child: Text(
            'Update Now',
            style: buttonStyle,
          ),
        ),
      ],
    );
  }
}
