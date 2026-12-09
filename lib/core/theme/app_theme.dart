import 'package:material_ui/material_ui.dart';

/// Palette tokens defined in the Notice 101 brief.
abstract final class AppPalette {
  static const Color primary = Color(0xFF0891B2);
  static const Color lightTint = Color(0xFFE6F6FA);
  static const Color ink = Color(0xFF0F2530);
  static const Color error = Color(0xFFE5484D);

  static const Color snackbarDark = Color(0xFF1A262D);
  static const Color snackbarRetryOrange = Color(0xFFF59E0B);
}

/// Consistent spacing scale used across all screens and widgets.
abstract final class AppSpacing {
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;

  static const double minTapTarget = 48;
  static const double iconBoxSize = 44;
  static const double stateCircleSize = 84;
  static const double unreadDotSize = 8;
  static const double cardElevation = 0;
}

/// Consistent border radii across the app.
abstract final class AppRadii {
  static const double sm = 8;
  static const double md = 14;
  static const double lg = 20;
  static const double pill = 999;
}

/// Semantic surface, card, chip, and feedback tokens supporting light and dark mode.
@immutable
class NoticeThemeExtension extends ThemeExtension<NoticeThemeExtension> {
  const NoticeThemeExtension({
    required this.scaffoldBg,
    required this.unreadCardBg,
    required this.readCardBg,
    required this.unreadCardBorder,
    required this.readCardBorder,
    required this.unreadIconBg,
    required this.readIconBg,
    required this.unreadIconFg,
    required this.readIconFg,
    required this.unreadTitleColor,
    required this.readTitleColor,
    required this.bodyTextColor,
    required this.mutedMetaColor,
    required this.newBadgeColor,
    required this.unreadCountBg,
    required this.unreadCountFg,
    required this.chipSelectedBg,
    required this.chipSelectedFg,
    required this.chipUnselectedBg,
    required this.chipUnselectedBorder,
    required this.chipUnselectedFg,
    required this.snackbarBg,
    required this.snackbarFg,
    required this.snackbarActionColor,
    required this.emptyCircleBg,
    required this.errorCircleBg,
    required this.skeletonBase,
    required this.skeletonHighlight,
    required this.attachmentBg,
    required this.attachmentFg,
    required this.swipeReadBg,
    required this.swipeUnreadBg,
  });

  final Color scaffoldBg;
  final Color unreadCardBg;
  final Color readCardBg;
  final Color unreadCardBorder;
  final Color readCardBorder;
  final Color unreadIconBg;
  final Color readIconBg;
  final Color unreadIconFg;
  final Color readIconFg;
  final Color unreadTitleColor;
  final Color readTitleColor;
  final Color bodyTextColor;
  final Color mutedMetaColor;
  final Color newBadgeColor;
  final Color unreadCountBg;
  final Color unreadCountFg;
  final Color chipSelectedBg;
  final Color chipSelectedFg;
  final Color chipUnselectedBg;
  final Color chipUnselectedBorder;
  final Color chipUnselectedFg;
  final Color snackbarBg;
  final Color snackbarFg;
  final Color snackbarActionColor;
  final Color emptyCircleBg;
  final Color errorCircleBg;
  final Color skeletonBase;
  final Color skeletonHighlight;
  final Color attachmentBg;
  final Color attachmentFg;
  final Color swipeReadBg;
  final Color swipeUnreadBg;

  static const NoticeThemeExtension light = NoticeThemeExtension(
    scaffoldBg: Color(0xFFF8FAFB),
    unreadCardBg: Color(0xFFFFFFFF),
    readCardBg: Color(0xFFF4F7F8),
    unreadCardBorder: Color(0xFFD5E9EF),
    readCardBorder: Color(0xFFE4EAEE),
    unreadIconBg: AppPalette.lightTint,
    readIconBg: Color(0xFFEFF3F5),
    unreadIconFg: AppPalette.ink,
    readIconFg: Color(0xFF94A3AE),
    unreadTitleColor: AppPalette.ink,
    readTitleColor: Color(0xFF7C8B95),
    bodyTextColor: Color(0xFF334752),
    mutedMetaColor: Color(0xFF6B7C87),
    newBadgeColor: AppPalette.primary,
    unreadCountBg: AppPalette.lightTint,
    unreadCountFg: AppPalette.primary,
    chipSelectedBg: AppPalette.primary,
    chipSelectedFg: Color(0xFFFFFFFF),
    chipUnselectedBg: Color(0xFFFFFFFF),
    chipUnselectedBorder: Color(0xFFD6E0E5),
    chipUnselectedFg: Color(0xFF475863),
    snackbarBg: AppPalette.snackbarDark,
    snackbarFg: Color(0xFFFFFFFF),
    snackbarActionColor: AppPalette.snackbarRetryOrange,
    emptyCircleBg: AppPalette.lightTint,
    errorCircleBg: Color(0xFFFCE8E9),
    skeletonBase: Color(0xFFDDE3E7),
    skeletonHighlight: Color(0xFFEDF1F4),
    attachmentBg: AppPalette.lightTint,
    attachmentFg: AppPalette.primary,
    swipeReadBg: AppPalette.primary,
    swipeUnreadBg: Color(0xFF475863),
  );

  static const NoticeThemeExtension dark = NoticeThemeExtension(
    scaffoldBg: Color(0xFF0A1419),
    unreadCardBg: Color(0xFF13222A),
    readCardBg: Color(0xFF0E1A20),
    unreadCardBorder: Color(0xFF1D4250),
    readCardBorder: Color(0xFF1A2B34),
    unreadIconBg: Color(0xFF153642),
    readIconBg: Color(0xFF16242C),
    unreadIconFg: Color(0xFFE3F4F8),
    readIconFg: Color(0xFF647985),
    unreadTitleColor: Color(0xFFF0F6F9),
    readTitleColor: Color(0xFF7B8E99),
    bodyTextColor: Color(0xFFC9D8E0),
    mutedMetaColor: Color(0xFF889AA5),
    newBadgeColor: Color(0xFF38BDF8),
    unreadCountBg: Color(0xFF143844),
    unreadCountFg: Color(0xFF67D5EC),
    chipSelectedBg: AppPalette.primary,
    chipSelectedFg: Color(0xFFFFFFFF),
    chipUnselectedBg: Color(0xFF111E25),
    chipUnselectedBorder: Color(0xFF273A44),
    chipUnselectedFg: Color(0xFFB3C4CE),
    snackbarBg: Color(0xFF1E2D36),
    snackbarFg: Color(0xFFF3F8FA),
    snackbarActionColor: AppPalette.snackbarRetryOrange,
    emptyCircleBg: Color(0xFF12303B),
    errorCircleBg: Color(0xFF3A1D21),
    skeletonBase: Color(0xFF1B2B34),
    skeletonHighlight: Color(0xFF253A46),
    attachmentBg: Color(0xFF143844),
    attachmentFg: Color(0xFF67D5EC),
    swipeReadBg: AppPalette.primary,
    swipeUnreadBg: Color(0xFF334955),
  );

  @override
  NoticeThemeExtension copyWith({
    Color? scaffoldBg,
    Color? unreadCardBg,
    Color? readCardBg,
    Color? unreadCardBorder,
    Color? readCardBorder,
    Color? unreadIconBg,
    Color? readIconBg,
    Color? unreadIconFg,
    Color? readIconFg,
    Color? unreadTitleColor,
    Color? readTitleColor,
    Color? bodyTextColor,
    Color? mutedMetaColor,
    Color? newBadgeColor,
    Color? unreadCountBg,
    Color? unreadCountFg,
    Color? chipSelectedBg,
    Color? chipSelectedFg,
    Color? chipUnselectedBg,
    Color? chipUnselectedBorder,
    Color? chipUnselectedFg,
    Color? snackbarBg,
    Color? snackbarFg,
    Color? snackbarActionColor,
    Color? emptyCircleBg,
    Color? errorCircleBg,
    Color? skeletonBase,
    Color? skeletonHighlight,
    Color? attachmentBg,
    Color? attachmentFg,
    Color? swipeReadBg,
    Color? swipeUnreadBg,
  }) {
    return NoticeThemeExtension(
      scaffoldBg: scaffoldBg ?? this.scaffoldBg,
      unreadCardBg: unreadCardBg ?? this.unreadCardBg,
      readCardBg: readCardBg ?? this.readCardBg,
      unreadCardBorder: unreadCardBorder ?? this.unreadCardBorder,
      readCardBorder: readCardBorder ?? this.readCardBorder,
      unreadIconBg: unreadIconBg ?? this.unreadIconBg,
      readIconBg: readIconBg ?? this.readIconBg,
      unreadIconFg: unreadIconFg ?? this.unreadIconFg,
      readIconFg: readIconFg ?? this.readIconFg,
      unreadTitleColor: unreadTitleColor ?? this.unreadTitleColor,
      readTitleColor: readTitleColor ?? this.readTitleColor,
      bodyTextColor: bodyTextColor ?? this.bodyTextColor,
      mutedMetaColor: mutedMetaColor ?? this.mutedMetaColor,
      newBadgeColor: newBadgeColor ?? this.newBadgeColor,
      unreadCountBg: unreadCountBg ?? this.unreadCountBg,
      unreadCountFg: unreadCountFg ?? this.unreadCountFg,
      chipSelectedBg: chipSelectedBg ?? this.chipSelectedBg,
      chipSelectedFg: chipSelectedFg ?? this.chipSelectedFg,
      chipUnselectedBg: chipUnselectedBg ?? this.chipUnselectedBg,
      chipUnselectedBorder: chipUnselectedBorder ?? this.chipUnselectedBorder,
      chipUnselectedFg: chipUnselectedFg ?? this.chipUnselectedFg,
      snackbarBg: snackbarBg ?? this.snackbarBg,
      snackbarFg: snackbarFg ?? this.snackbarFg,
      snackbarActionColor: snackbarActionColor ?? this.snackbarActionColor,
      emptyCircleBg: emptyCircleBg ?? this.emptyCircleBg,
      errorCircleBg: errorCircleBg ?? this.errorCircleBg,
      skeletonBase: skeletonBase ?? this.skeletonBase,
      skeletonHighlight: skeletonHighlight ?? this.skeletonHighlight,
      attachmentBg: attachmentBg ?? this.attachmentBg,
      attachmentFg: attachmentFg ?? this.attachmentFg,
      swipeReadBg: swipeReadBg ?? this.swipeReadBg,
      swipeUnreadBg: swipeUnreadBg ?? this.swipeUnreadBg,
    );
  }

  @override
  NoticeThemeExtension lerp(
    covariant ThemeExtension<NoticeThemeExtension>? other,
    double t,
  ) {
    if (other is! NoticeThemeExtension) return this;
    return NoticeThemeExtension(
      scaffoldBg: Color.lerp(scaffoldBg, other.scaffoldBg, t)!,
      unreadCardBg: Color.lerp(unreadCardBg, other.unreadCardBg, t)!,
      readCardBg: Color.lerp(readCardBg, other.readCardBg, t)!,
      unreadCardBorder: Color.lerp(
        unreadCardBorder,
        other.unreadCardBorder,
        t,
      )!,
      readCardBorder: Color.lerp(readCardBorder, other.readCardBorder, t)!,
      unreadIconBg: Color.lerp(unreadIconBg, other.unreadIconBg, t)!,
      readIconBg: Color.lerp(readIconBg, other.readIconBg, t)!,
      unreadIconFg: Color.lerp(unreadIconFg, other.unreadIconFg, t)!,
      readIconFg: Color.lerp(readIconFg, other.readIconFg, t)!,
      unreadTitleColor: Color.lerp(
        unreadTitleColor,
        other.unreadTitleColor,
        t,
      )!,
      readTitleColor: Color.lerp(readTitleColor, other.readTitleColor, t)!,
      bodyTextColor: Color.lerp(bodyTextColor, other.bodyTextColor, t)!,
      mutedMetaColor: Color.lerp(mutedMetaColor, other.mutedMetaColor, t)!,
      newBadgeColor: Color.lerp(newBadgeColor, other.newBadgeColor, t)!,
      unreadCountBg: Color.lerp(unreadCountBg, other.unreadCountBg, t)!,
      unreadCountFg: Color.lerp(unreadCountFg, other.unreadCountFg, t)!,
      chipSelectedBg: Color.lerp(chipSelectedBg, other.chipSelectedBg, t)!,
      chipSelectedFg: Color.lerp(chipSelectedFg, other.chipSelectedFg, t)!,
      chipUnselectedBg: Color.lerp(
        chipUnselectedBg,
        other.chipUnselectedBg,
        t,
      )!,
      chipUnselectedBorder: Color.lerp(
        chipUnselectedBorder,
        other.chipUnselectedBorder,
        t,
      )!,
      chipUnselectedFg: Color.lerp(
        chipUnselectedFg,
        other.chipUnselectedFg,
        t,
      )!,
      snackbarBg: Color.lerp(snackbarBg, other.snackbarBg, t)!,
      snackbarFg: Color.lerp(snackbarFg, other.snackbarFg, t)!,
      snackbarActionColor: Color.lerp(
        snackbarActionColor,
        other.snackbarActionColor,
        t,
      )!,
      emptyCircleBg: Color.lerp(emptyCircleBg, other.emptyCircleBg, t)!,
      errorCircleBg: Color.lerp(errorCircleBg, other.errorCircleBg, t)!,
      skeletonBase: Color.lerp(skeletonBase, other.skeletonBase, t)!,
      skeletonHighlight: Color.lerp(
        skeletonHighlight,
        other.skeletonHighlight,
        t,
      )!,
      attachmentBg: Color.lerp(attachmentBg, other.attachmentBg, t)!,
      attachmentFg: Color.lerp(attachmentFg, other.attachmentFg, t)!,
      swipeReadBg: Color.lerp(swipeReadBg, other.swipeReadBg, t)!,
      swipeUnreadBg: Color.lerp(swipeUnreadBg, other.swipeUnreadBg, t)!,
    );
  }
}

/// Builds light and dark [ThemeData] from the Notice 101 color system.
abstract final class AppTheme {
  static ThemeData light() {
    const tokens = NoticeThemeExtension.light;
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppPalette.primary,
      brightness: Brightness.light,
      primary: AppPalette.primary,
      onPrimary: Colors.white,
      primaryContainer: AppPalette.lightTint,
      onPrimaryContainer: AppPalette.ink,
      error: AppPalette.error,
      onError: Colors.white,
      surface: tokens.unreadCardBg,
      onSurface: AppPalette.ink,
    );

    return _baseTheme(colorScheme: colorScheme, tokens: tokens);
  }

  static ThemeData dark() {
    const tokens = NoticeThemeExtension.dark;
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppPalette.primary,
      brightness: Brightness.dark,
      primary: AppPalette.primary,
      onPrimary: Colors.white,
      primaryContainer: tokens.unreadIconBg,
      onPrimaryContainer: tokens.unreadTitleColor,
      error: AppPalette.error,
      onError: Colors.white,
      surface: tokens.unreadCardBg,
      onSurface: tokens.unreadTitleColor,
    );

    return _baseTheme(colorScheme: colorScheme, tokens: tokens);
  }

  static ThemeData _baseTheme({
    required ColorScheme colorScheme,
    required NoticeThemeExtension tokens,
  }) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: tokens.scaffoldBg,
      extensions: <ThemeExtension<dynamic>>[tokens],
      snackBarTheme: SnackBarThemeData(
        backgroundColor: tokens.snackbarBg,
        contentTextStyle: TextStyle(
          color: tokens.snackbarFg,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        actionTextColor: tokens.snackbarActionColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(AppSpacing.minTapTarget, AppSpacing.minTapTarget),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.md),
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

/// Convenient accessor for [NoticeThemeExtension] on [BuildContext].
extension NoticeThemeContextX on BuildContext {
  NoticeThemeExtension get noticeTheme =>
      Theme.of(this).extension<NoticeThemeExtension>() ??
      NoticeThemeExtension.light;
}
