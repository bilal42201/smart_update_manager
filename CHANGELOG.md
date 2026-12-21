# CHANGELOG

## 0.2.0

- Use standalone Material and Cupertino packages. Requires Flutter 3.44 or later and Dart 3.12 or later.
- Demonstrate custom dialog navigation and avoid duplicate checks in the simulator.

## 0.1.1

- Return false for malformed store URLs instead of throwing a format exception.
- Keep updates optional when only the latest available version is set.

## 0.1.0

- **Breaking Change**: Updated `UpdateConfig` to make `minimumRequiredVersion` and `latestAvailableVersion` optional (to support platform-specific versions).
- **Fix**: Updated README to mention full application restart required after installation.
- **Fix**: Updated pubspec.yaml with correct repository URLs.
- **Fix**: Added web support (skips update checks entirely on web).
- **Fix**: Replaced `canLaunchUrl` with try/catch around `launchUrl` for better reliability.
- **Fix**: Automatically dismiss soft update dialog before opening store.
- **Fix**: Replaced custom version comparison with `pub_semver` for robust semantic versioning support.
- **Feature**: Added support for platform-specific versions (Android, iOS, macOS, Windows, Linux).
- **Feature**: Added support for macOS App Store, Microsoft Store, and custom Linux update URLs.
- **Feature**: Added styling customization (updateButtonStyle, laterButtonStyle, titleTextStyle, messageTextStyle).
- **Feature**: Exported `UpdateDialog` widget for direct reuse.
- **Update**: Updated `package_info_plus` to ^10.0.0.
- **Update**: Added `pub_semver` dependency.

## 0.0.2

- **Fix**: Updated README to mention full application restart required after installation.
- **Fix**: Updated pubspec.yaml with correct repository URLs.
- **Fix**: Added web support (skips update checks entirely on web).
- **Fix**: Replaced `canLaunchUrl` with try/catch around `launchUrl` for better reliability.
- **Fix**: Automatically dismiss soft update dialog before opening store.
- **Fix**: Replaced custom version comparison with `pub_semver` for robust semantic versioning support.
- **Feature**: Added support for platform-specific versions (Android, iOS, macOS, Windows, Linux).
- **Feature**: Added support for macOS App Store, Microsoft Store, and custom Linux update URLs.
- **Feature**: Added styling customization (updateButtonStyle, laterButtonStyle, titleTextStyle, messageTextStyle).
- **Update**: Updated `package_info_plus` to ^10.0.0.
- **Update**: Added `pub_semver` dependency.
- **Breaking Change**: Updated `UpdateConfig` to make `minimumRequiredVersion` and `latestAvailableVersion` optional (to support platform-specific versions).

## 0.0.1

- Initial release.
- Support for Force and Soft updates based on version thresholds.
- Robust numerical version comparison (ignoring build numbers).
- Platform-aware update dialogs (Material & Cupertino).
- Support for Google Play Store and Apple App Store redirection.
- Customizable messages, titles, and button labels.
