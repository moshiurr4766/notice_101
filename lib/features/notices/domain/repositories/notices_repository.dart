import '../entities/notice.dart';

/// Domain-level failure types so raw exceptions never leak to the UI.
enum NoticeFailureReason {
  loadFailed,
  saveFailed,
}

/// Safe, user-facing failure wrapper thrown by [NoticesRepository].
class NoticeFailure implements Exception {
  const NoticeFailure(this.reason);

  final NoticeFailureReason reason;

  @override
  String toString() => 'NoticeFailure($reason)';
}

/// Abstract repository contract consumed by the presentation layer.
abstract interface class NoticesRepository {
  /// Fetches notices from the API and merges locally persisted read state.
  Future<NoticesFeed> fetchNotices({bool unreadOnly = false});

  /// Marks a single notice [id] as read and persists locally on success.
  Future<void> markAsRead(String id);

  /// Marks a single notice [id] as unread and updates local state on success.
  Future<void> markAsUnread(String id);

  /// Marks all notices as read and persists locally on success.
  /// Returns the count of notices updated on the server.
  Future<int> markAllRead();

  /// Clears locally persisted read state (used by debug reset action).
  Future<void> clearLocalReadState();
}
