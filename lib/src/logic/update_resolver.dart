import '../models/update_state.dart';
import '../models/version_model.dart';

/// Decides the update state based on version inputs.
class UpdateResolver {
  /// Resolves the update state.
  ///
  /// Logic:
  /// 1. If [current] < [minimum], result is [UpdateState.force].
  /// 2. Else if [current] < [latest], result is [UpdateState.soft].
  /// 3. Otherwise, result is [UpdateState.none].
  static UpdateState resolve({
    required AppVersion current,
    required AppVersion minimum,
    required AppVersion latest,
  }) {
    if (current < minimum) {
      return UpdateState.force;
    }

    if (current < latest) {
      return UpdateState.soft;
    }

    return UpdateState.none;
  }
}
