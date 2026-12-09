/// Central configuration constants for Notice 101.
abstract final class AppConfig {
  /// Simulated load delay so the 5-row skeleton placeholder is visibly verifiable.
  static const Duration loadDelay = Duration(seconds: 5);

  /// Simulated mutation delay for mark-read and mark-all-read calls.
  static const Duration saveDelay = Duration(milliseconds: 500);

  /// Set to `true` to force the mock API to return an empty notices list
  /// so the Empty state ("No notices yet") can be verified without editing API code.
  static const bool mockReturnEmptyList = false;

  /// Bundled brand logo asset path.
  static const String logoAssetPath = 'assets/images/logo.png';

  /// Duration to display the branded splash screen before entering the board.
  static const Duration splashDuration = Duration(milliseconds: 1400);

  /// Bundled mock JSON dataset path.
  static const String noticesAssetPath = 'assets/mock/notices.json';

  /// EasyLocalization translations directory.
  static const String translationsPath = 'assets/translations';

  /// SharedPreferences key storing locally persisted read notice IDs.
  static const String readIdsStorageKey = 'notice_101_read_ids';
}
