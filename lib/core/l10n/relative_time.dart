import 'package:easy_localization/easy_localization.dart';

/// Localization helpers for digits and relative timestamps.
abstract final class LocaleTimeFormatter {
  static const Map<String, String> _bnDigits = <String, String>{
    '0': '০',
    '1': '১',
    '2': '২',
    '3': '৩',
    '4': '৪',
    '5': '৫',
    '6': '৬',
    '7': '৭',
    '8': '৮',
    '9': '৯',
  };

  /// Converts ASCII digits to Bangla numerals when [languageCode] is `'bn'`.
  static String localizeDigits(String input, String languageCode) {
    if (languageCode != 'bn') return input;
    final buffer = StringBuffer();
    for (var i = 0; i < input.length; i++) {
      final char = input[i];
      buffer.write(_bnDigits[char] ?? char);
    }
    return buffer.toString();
  }

  /// Formats an integer count using localized digits.
  static String formatCount(int count, String languageCode) {
    return localizeDigits(count.toString(), languageCode);
  }

  /// Formats [publishedAt] relative to [referenceTime] using localized strings.
  static String formatRelative({
    required DateTime publishedAt,
    required DateTime referenceTime,
    required String languageCode,
  }) {
    final diff = referenceTime.difference(publishedAt);

    if (diff.inMinutes < 1) {
      return 'timeJustNow'.tr();
    }

    if (diff.inMinutes < 60 && _isSameDate(publishedAt, referenceTime)) {
      final count = localizeDigits(diff.inMinutes.toString(), languageCode);
      return 'timeMinutesAgo'.tr(namedArgs: <String, String>{'count': count});
    }

    if (diff.inHours < 24 && _isSameDate(publishedAt, referenceTime)) {
      final count = localizeDigits(diff.inHours.toString(), languageCode);
      return 'timeHoursAgo'.tr(namedArgs: <String, String>{'count': count});
    }

    final refDate = DateTime(
      referenceTime.year,
      referenceTime.month,
      referenceTime.day,
    );
    final pubDate = DateTime(
      publishedAt.year,
      publishedAt.month,
      publishedAt.day,
    );
    final dayDelta = refDate.difference(pubDate).inDays;

    if (dayDelta == 1) {
      return 'timeYesterday'.tr();
    }

    final safeLocale = DateFormat.localeExists(languageCode)
        ? languageCode
        : 'en';

    if (dayDelta >= 2 && dayDelta < 7) {
      final weekday = DateFormat.E(safeLocale).format(publishedAt);
      return localizeDigits(weekday, languageCode);
    }

    final formattedDate = DateFormat.MMMd(safeLocale).format(publishedAt);
    return localizeDigits(formattedDate, languageCode);
  }

  static bool _isSameDate(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
