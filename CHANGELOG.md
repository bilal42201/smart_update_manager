# CHANGELOG

## 0.1.0

- **Fix**: Updated README to mention full application restart required after installation.
- **Fix**: Updated pubspec.yaml with correct repository URLs.
- **Fix**: Added web support (skips update checks entirely on web).
- **Fix**: Replaced `canLaunchUrl` with try/catch around `launchUrl` for better reliability.
- **Fix**: Automatically dismiss soft update dialog before opening store.
- **Feature**: Added support for platform-specific versions (Android, iOS, macOS, Windows, Linux).
- **Feature**: Added support for macOS App Store, Microsoft Store, and custom Linux update URLs.
- **Update**: Updated `package_info_plus` to ^10.0.0.
- **Update**: Added `pub_semver` dependency (for future version comparison improvements).
- **Breaking Change**: Updated `UpdateConfig` to make `minimumRequiredVersion` and `latestAvailableVersion` optional (to support platform-specific versions).

## 0.0.1

- **Breaking Change**: Renamed package from `flutter_app_update_manager` to `smart_update_manager`.
- **Breaking Change**: Renamed class from `FlutterAppUpdateManager` to `SmartUpdateManager`.
- **Feature**: Added support for `updateButtonStyle`, `laterButtonStyle`, `titleTextStyle`, and `messageTextStyle` in `UpdateDialog`.
- **Fix**: Added missing metadata to `pubspec.yaml` (homepage, repository, issue_tracker).
- **Quality**: Added widget tests and improved documentation.

* Initial release.
* Support for Force and Soft updates based on version thresholds.
* Robust numerical version comparison (ignoring build numbers).
* Platform-aware update dialogs (Material & Cupertino).
* Support for Google Play Store and Apple App Store redirection.
* Customizable messages, titles, and button labels.
