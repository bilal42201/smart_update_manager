/// Defines the states of an app update check.
enum UpdateState {
  /// No update is available. The app is up to date.
  none,

  /// A new version is available, but it's not mandatory.
  /// The user can choose to update or continue using the current version.
  soft,

  /// A new version is required to continue using the app.
  /// The user must update before they can proceed.
  force,
}
