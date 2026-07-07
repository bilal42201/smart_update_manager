# Smart Update Manager 📦

A plug-and-play solution to detect app updates and enforce soft or force updates on Android and iOS.

[![pub package](https://img.shields.io/pub/v/smart_update_manager.svg)](https://pub.dev/packages/smart_update_manager)
[![License: MIT](https://img.shields.io/badge/License: MIT-yellow.svg)](https://opensource.org/licenses/MIT)

## Features

- ✅ **Semantic Versioning**: Robust numerical comparison (ignoring build numbers).
- ✅ **Update States**: Distinct logic for `Force`, `Soft`, and `No Update`.
- ✅ **Plug-and-Play UI**: Default Material and Cupertino dialogs built-in.
- ✅ **Store Redirection**: Automatic handling for App Store and Play Store.
- ✅ **Customizable**: Override titles, messages, and behavior.
- ✅ **Production Ready**: Lightweight with minimal dependencies.

## Installation

Add the following to your `pubspec.yaml`:

```yaml
dependencies:
  smart_update_manager: ^0.0.2
```

> **Important**: After adding this package, stop your application completely and run it again using `flutter run`. A Hot Reload or Hot Restart is not sufficient because the package depends on native plugins.

## Basic Usage

### 1. Initialize Configuration

Create an `UpdateConfig` with your version thresholds and store identifiers. Usually, you'll fetch these from your backend or Firebase Remote Config.

**Option 1: Global versions for all platforms**
```dart
final config = UpdateConfig(
  minimumRequiredVersion: AppVersion.parse('1.1.0'), // Force update below this
  latestAvailableVersion: AppVersion.parse('1.2.0'), // Soft update below this
  androidId: 'com.your.package',
  iosId: '123456789',
);
```

**Option 2: Platform-specific versions**
```dart
final config = UpdateConfig(
  // Android versions
  minimumRequiredAndroidVersion: AppVersion.parse('1.0.0'),
  latestAndroidVersion: AppVersion.parse('1.1.0'),
  androidId: 'com.your.package',
  // iOS versions
  minimumRequiredIOSVersion: AppVersion.parse('1.2.0'),
  latestIOSVersion: AppVersion.parse('1.3.0'),
  iosId: '123456789',
  // macOS versions
  minimumRequiredMacOSVersion: AppVersion.parse('2.0.0'),
  latestMacOSVersion: AppVersion.parse('2.1.0'),
  macAppStoreId: '987654321',
);
```

### 2. Check and Show Update Dialog

Call `checkAndShowUpdate` on app launch or whenever needed. The manager automatically detects the platform and shows the appropriate dialog.

```dart
await SmartUpdateManager.checkAndShowUpdate(
  context,
  config: config,
);
```

## Advanced Customization

You can customize the text and basic styling of the built-in dialogs:

```dart
await SmartUpdateManager.checkAndShowUpdate(
  context,
  config: config,
  softUpdateTitle: 'New Version Found',
  updateButtonText: 'Update Now!',
  titleTextStyle: TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple),
  updateButtonStyle: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
  barrierDismissible: true,
);
```

## Full UI Customization

For complete control over the UI, use the `dialogBuilder`. This allows you to show a bottom sheet, a full-screen page, or a completely custom dialog.

```dart
await SmartUpdateManager.checkAndShowUpdate(
  context,
  config: config,
  dialogBuilder: (context, state, onUpdate, onLater) {
    return MyCustomUpdateWidget(
      isForce: state == UpdateState.force,
      onUpdate: onUpdate,
      onLater: onLater,
    );
  },
);
```

## Manual Control

If you prefer to build your own UI, you can just use the logic directly:

```dart
final state = await SmartUpdateManager.checkUpdate(config);

if (state == UpdateState.force) {
  // Show your own custom full-screen blocking UI
}
```

## Supported Platforms

| Platform | Supported | Redirection |
|----------|-----------|-------------|
| Android  | ✅         | Google Play Store |
| iOS      | ✅         | Apple App Store |
| macOS    | ✅         | Mac App Store |
| Windows  | ✅         | Microsoft Store |
| Linux    | ✅         | Custom Update URL |
| Web      | ✅         | (skips update checks) |

## License

MIT
