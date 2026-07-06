import 'package:flutter/foundation.dart';

/// Represents an application version and provides logic for comparison.
@immutable
class AppVersion implements Comparable<AppVersion> {
  /// The original version string (e.g., "1.2.3" or "1.2.3+4").
  final String raw;

  /// The major version part.
  final int major;

  /// The minor version part.
  final int minor;

  /// The patch version part.
  final int patch;

  /// Additional segments beyond major.minor.patch.
  final List<int> buildSegments;

  const AppVersion._({
    required this.raw,
    required this.major,
    required this.minor,
    required this.patch,
    required this.buildSegments,
  });

  /// Parses a version string into an [AppVersion].
  ///
  /// Supports:
  /// - Semantic versions: "1.2.3"
  /// - Versions with build numbers: "1.2.3+4" (build number is stored but ignored for comparison)
  /// - Shorter versions: "1.2" (defaults missing segments to 0)
  /// - Longer versions: "1.2.3.4"
  factory AppVersion.parse(String version) {
    if (version.isEmpty) {
      return AppVersion.zero();
    }

    // Ignore build number (anything after '+') as per requirements
    final String cleanVersion = version.split('+').first;
    final List<String> parts = cleanVersion.split('.');

    final List<int> segments = parts.map((p) => int.tryParse(p) ?? 0).toList();

    return AppVersion._(
      raw: version,
      major: segments.isNotEmpty ? segments[0] : 0,
      minor: segments.length > 1 ? segments[1] : 0,
      patch: segments.length > 2 ? segments[2] : 0,
      buildSegments: segments.length > 3 ? segments.sublist(3) : [],
    );
  }

  /// Creates an [AppVersion] representing "0.0.0".
  factory AppVersion.zero() => const AppVersion._(
        raw: '0.0.0',
        major: 0,
        minor: 0,
        patch: 0,
        buildSegments: [],
      );

  @override
  int compareTo(AppVersion other) {
    if (major != other.major) return major.compareTo(other.major);
    if (minor != other.minor) return minor.compareTo(other.minor);
    if (patch != other.patch) return patch.compareTo(other.patch);

    final int maxSegments = buildSegments.length > other.buildSegments.length
        ? buildSegments.length
        : other.buildSegments.length;

    for (int i = 0; i < maxSegments; i++) {
      final int thisSeg = i < buildSegments.length ? buildSegments[i] : 0;
      final int otherSeg =
          i < other.buildSegments.length ? other.buildSegments[i] : 0;
      if (thisSeg != otherSeg) return thisSeg.compareTo(otherSeg);
    }

    return 0;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is AppVersion && compareTo(other) == 0;

  @override
  int get hashCode =>
      Object.hash(major, minor, patch, Object.hashAll(buildSegments));

  bool operator <(AppVersion other) => compareTo(other) < 0;
  bool operator <=(AppVersion other) => compareTo(other) <= 0;
  bool operator >(AppVersion other) => compareTo(other) > 0;
  bool operator >=(AppVersion other) => compareTo(other) >= 0;

  @override
  String toString() => raw;
}
