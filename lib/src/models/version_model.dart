import 'package:flutter/foundation.dart';
import 'package:pub_semver/pub_semver.dart';

/// Represents an application version and provides logic for comparison.
@immutable
class AppVersion implements Comparable<AppVersion> {
  /// The original version string (e.g., "1.2.3" or "1.2.3+4").
  final String raw;

  /// The underlying semantic version.
  final Version _version;

  const AppVersion._({
    required this.raw,
    required Version version,
  }) : _version = version;

  /// Parses a version string into an [AppVersion].
  ///
  /// Supports:
  /// - Semantic versions: "1.2.3"
  /// - Versions with build numbers: "1.2.3+4" (build numbers are ignored for comparison)
  /// - Versions with pre-release tags: "1.2.3-beta.1"
  /// - Shorter versions: "1.2" (defaults patch to 0)
  factory AppVersion.parse(String version) {
    if (version.isEmpty) {
      return AppVersion.zero();
    }

    // Strip build number first to ignore them for comparison
    final versionWithoutBuild = version.split('+').first;
    
    try {
      final ver = Version.parse(versionWithoutBuild);
      return AppVersion._(raw: version, version: ver);
    } on FormatException {
      // Fallback for versions that don't strictly follow semver
      final parts = versionWithoutBuild.split('.');
      
      // Pad with zeros to make at least major.minor.patch
      while (parts.length < 3) {
        parts.add('0');
      }
      
      try {
        final ver = Version.parse(parts.take(3).join('.'));
        return AppVersion._(raw: version, version: ver);
      } catch (e) {
        return AppVersion.zero();
      }
    }
  }

  /// Creates an [AppVersion] representing "0.0.0".
  factory AppVersion.zero() => AppVersion._(
        raw: '0.0.0',
        version: Version(0, 0, 0),
      );

  @override
  int compareTo(AppVersion other) => _version.compareTo(other._version);

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is AppVersion && compareTo(other) == 0;

  @override
  int get hashCode => _version.hashCode;

  bool operator <(AppVersion other) => _version < other._version;
  bool operator <=(AppVersion other) => _version <= other._version;
  bool operator >(AppVersion other) => _version > other._version;
  bool operator >=(AppVersion other) => _version >= other._version;

  @override
  String toString() => raw;
}
