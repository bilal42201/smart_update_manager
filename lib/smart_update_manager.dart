/// A plug-and-play solution to detect app updates and enforce soft or force updates on Android, iOS, macOS, Windows, and Linux. (Smart Update Manager)
///
/// This package provides a simple, reliable, and customizable way to manage app
/// versioning and update prompts.
library;

export 'src/models/update_state.dart';
export 'src/models/version_model.dart';
export 'src/models/update_config.dart';
export 'src/logic/update_resolver.dart';
export 'src/services/update_service.dart';
export 'src/services/store_service.dart';
export 'src/ui/update_dialogs.dart';
export 'src/manager.dart';
