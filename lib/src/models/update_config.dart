import '../models/version_model.dart';

/// Configuration for an update check.
class UpdateConfig {
  /// The minimum required version of the app (for all platforms, if no platform-specific version is set).
  /// If current version < [minimumRequiredVersion], a force update is required.
  final AppVersion minimumRequiredVersion;

  /// The latest available version of the app (for all platforms, if no platform-specific version is set).
  /// If current version < [latestAvailableVersion], a soft update is available.
  final AppVersion latestAvailableVersion;

  /// The Android package name (e.g., 'com.example.app').
  final String? androidId;

  /// The iOS App Store ID (e.g., '123456789').
  final String? iosId;

  /// The macOS App Store ID (e.g., '123456789').
  final String? macAppStoreId;

  /// The Microsoft Store product ID (e.g., '9WZDNCRFJ3QB').
  final String? windowsStoreId;

  /// The Linux update URL (custom).
  final String? linuxUpdateUrl;

  /// A custom URL to redirect to for updates.
  /// If provided, this will take precedence over platform-specific store IDs.
  final String? customUrl;

  /// Platform-specific minimum required version for Android.
  final AppVersion? minimumRequiredAndroidVersion;

  /// Platform-specific latest available version for Android.
  final AppVersion? latestAndroidVersion;

  /// Platform-specific minimum required version for iOS.
  final AppVersion? minimumRequiredIOSVersion;

  /// Platform-specific latest available version for iOS.
  final AppVersion? latestIOSVersion;

  /// Platform-specific minimum required version for macOS.
  final AppVersion? minimumRequiredMacOSVersion;

  /// Platform-specific latest available version for macOS.
  final AppVersion? latestMacOSVersion;

  /// Platform-specific minimum required version for Windows.
  final AppVersion? minimumRequiredWindowsVersion;

  /// Platform-specific latest available version for Windows.
  final AppVersion? latestWindowsVersion;

  /// Platform-specific minimum required version for Linux.
  final AppVersion? minimumRequiredLinuxVersion;

  /// Platform-specific latest available version for Linux.
  final AppVersion? latestLinuxVersion;

  const UpdateConfig({
    required this.minimumRequiredVersion,
    required this.latestAvailableVersion,
    this.androidId,
    this.iosId,
    this.macAppStoreId,
    this.windowsStoreId,
    this.linuxUpdateUrl,
    this.customUrl,
    this.minimumRequiredAndroidVersion,
    this.latestAndroidVersion,
    this.minimumRequiredIOSVersion,
    this.latestIOSVersion,
    this.minimumRequiredMacOSVersion,
    this.latestMacOSVersion,
    this.minimumRequiredWindowsVersion,
    this.latestWindowsVersion,
    this.minimumRequiredLinuxVersion,
    this.latestLinuxVersion,
  });
}
