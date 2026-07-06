import 'package:pub_semver/pub_semver.dart';

class AppVersion {
  final Version version;

  AppVersion(this.version);

  factory AppVersion.parse(String versionString) {
    return AppVersion(Version.parse(versionString));
  }

  int compareTo(AppVersion other) {
    return version.compareTo(other.version);
  }

  bool operator >(AppVersion other) => version > other.version;
  bool operator <(AppVersion other) => version < other.version;
  bool operator >=(AppVersion other) => version >= other.version;
  bool operator <=(AppVersion other) => version <= other.version;

  @override
  String toString() => version.toString();
}
