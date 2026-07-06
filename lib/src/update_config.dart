import 'app_version.dart';

class UpdateConfig {
  final AppVersion minimumRequiredVersion;
  final AppVersion latestAvailableVersion;
  final String? androidId;
  final String? iosId;
  final String? macAppStoreId;
  final String? windowsStoreId;
  final String? customUpdateUrl;

  UpdateConfig({
    required this.minimumRequiredVersion,
    required this.latestAvailableVersion,
    this.androidId,
    this.iosId,
    this.macAppStoreId,
    this.windowsStoreId,
    this.customUpdateUrl,
  });
}
