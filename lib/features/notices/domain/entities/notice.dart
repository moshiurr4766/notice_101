import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice.freezed.dart';

/// Supported notice categories in Notice 101.
enum NoticeCategory {
  exams,
  classes,
  general,
}

/// Domain model representing a single school notice.
@freezed
abstract class Notice with _$Notice {
  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required DateTime publishedAt,
    required bool isRead,
    String? link,
  }) = _Notice;

  const Notice._();

  /// Returns the localized title for [languageCode] (`'bn'` or `'en'`).
  String localizedTitle(String languageCode) =>
      languageCode == 'bn' ? titleBn : titleEn;

  /// Returns the localized body for [languageCode] (`'bn'` or `'en'`).
  String localizedBody(String languageCode) =>
      languageCode == 'bn' ? bodyBn : bodyEn;
}

/// Domain payload returned by a feed load, pairing notices with server time.
@freezed
abstract class NoticesFeed with _$NoticesFeed {
  const factory NoticesFeed({
    required DateTime serverTime,
    required List<Notice> notices,
  }) = _NoticesFeed;
}
