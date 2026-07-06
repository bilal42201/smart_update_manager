# Smart Update Manager

A smart and user-friendly update manager for Flutter applications with customizable dialogs and multi-platform support.

## Installation

Add `smart_update_manager` to your `pubspec.yaml`:

```yaml
dependencies:
  smart_update_manager: ^0.1.0
```

**Important**: After adding this package, stop your application completely and run it again using:

```bash
flutter run
```

A Hot Reload or Hot Restart is not sufficient because the package depends on native plugins.

## Usage

### Basic Usage

```dart
import 'package:smart_update_manager/smart_update_manager.dart';

// Check for updates
await SmartUpdateManager.checkForUpdate(
  context: context,
  currentVersion: '1.0.0',
  latestVersion: '2.0.0',
  updateUrl: 'https://example.com/update',
  androidPackageName: 'com.example.app',
  iOSAppStoreId: '123456789',
);
```

### Custom Update Dialog

```dart
await SmartUpdateManager.checkForUpdate(
  context: context,
  currentVersion: '1.0.0',
  latestVersion: '2.0.0',
  updateUrl: 'https://example.com/update',
  androidPackageName: 'com.example.app',
  iOSAppStoreId: '123456789',
  dialogBuilder: (context, state, onUpdate, onLater) {
    return AlertDialog(
      title: const Text('Custom Update Dialog'),
      content: Text('New version available: ${state.latestVersion}'),
      actions: [
        TextButton(
          onPressed: onLater,
          child: const Text('Later'),
        ),
        ElevatedButton(
          onPressed: onUpdate,
          child: const Text('Update Now'),
        ),
      ],
    );
  },
);
```

### Customize Default Dialog

```dart
await SmartUpdateManager.checkForUpdate(
  context: context,
  currentVersion: '1.0.0',
  latestVersion: '2.0.0',
  updateUrl: 'https://example.com/update',
  androidPackageName: 'com.example.app',
  iOSAppStoreId: '123456789',
  backgroundColor: Colors.lightBlue,
  borderRadius: 16.0,
  titleStyle: const TextStyle(color: Colors.white),
  messageStyle: const TextStyle(color: Colors.white70),
);
```

## Features

- ✅ Full UI customization via `dialogBuilder`
- ✅ Customizable default dialog with styling parameters
- ✅ Web support
- ✅ Android & iOS support
- ✅ Desktop support (Windows, macOS, Linux)
- ✅ Force updates and soft updates
- ✅ pub_semver for reliable version comparison
- ✅ Production-ready
