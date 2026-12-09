import '../config/app_config.dart';

/// Deterministic debug switches for verifying error, rollback, and empty states.
///
/// Exposed in the UI only when `kDebugMode` is true. Never produces random errors.
class DebugFailureFlags {
  DebugFailureFlags({
    this.failNextLoadOnce = false,
    this.failNextSaveOnce = false,
    this.returnEmptyList = AppConfig.mockReturnEmptyList,
  });

  bool failNextLoadOnce;
  bool failNextSaveOnce;
  bool returnEmptyList;

  /// Returns `true` if the next load should fail, and clears the one-shot flag.
  bool consumeFailNextLoad() {
    if (!failNextLoadOnce) return false;
    failNextLoadOnce = false;
    return true;
  }

  /// Returns `true` if the next save should fail, and clears the one-shot flag.
  bool consumeFailNextSave() {
    if (!failNextSaveOnce) return false;
    failNextSaveOnce = false;
    return true;
  }
}
