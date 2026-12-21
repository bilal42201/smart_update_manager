import 'package:material_ui/material_ui.dart';
import 'package:smart_update_manager/smart_update_manager.dart';

/// Pass this function to the dialogBuilder parameter of checkAndShowUpdate.
Widget buildUpdateDialog(
  BuildContext context,
  UpdateState state,
  VoidCallback onUpdate,
  VoidCallback? onLater,
) {
  final requiredUpdate = state == UpdateState.force;
  return PopScope(
    canPop: !requiredUpdate,
    child: AlertDialog(
      title: Text(requiredUpdate ? 'Update required' : 'Update available'),
      content: Text(
        requiredUpdate
            ? 'Install the latest version to continue.'
            : 'Would you like to update now?',
      ),
      actions: [
        if (!requiredUpdate && onLater != null)
          TextButton(onPressed: onLater, child: const Text('Later')),
        FilledButton(onPressed: onUpdate, child: const Text('Update')),
      ],
    ),
  );
}
