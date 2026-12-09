import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/notice.dart';
import '../../domain/providers/notices_repository_provider.dart';
import '../../domain/repositories/notices_repository.dart';

part 'notices_controller.freezed.dart';
part 'notices_controller.g.dart';

/// Filter chips displayed above the notice list.
enum NoticeFilter { all, unread, exams, classes }

/// One-shot UI feedback events emitted by [NoticesController] for SnackBars.
@freezed
sealed class NoticeFeedback with _$NoticeFeedback {
  const factory NoticeFeedback.markReadFailed({
    required int seq,
    required String noticeId,
  }) = MarkReadFailedFeedback;

  const factory NoticeFeedback.markAllFailed({required int seq}) =
      MarkAllFailedFeedback;

  const factory NoticeFeedback.refreshFailed({required int seq}) =
      RefreshFailedFeedback;

  const factory NoticeFeedback.swipeToggled({
    required int seq,
    required String noticeId,
    required bool markedRead,
  }) = SwipeToggledFeedback;
}

/// Immutable presentation state for the Notice 101 board.
@freezed
abstract class NoticesViewState with _$NoticesViewState {
  const factory NoticesViewState({
    required DateTime serverTime,
    required List<Notice> notices,
    @Default(NoticeFilter.all) NoticeFilter activeFilter,
    @Default(<String>{}) Set<String> expandedIds,
    @Default(<String>{}) Set<String> inFlightIds,
    @Default(false) bool isMarkingAll,
    NoticeFeedback? feedback,
  }) = _NoticesViewState;

  const NoticesViewState._();

  /// Total unread count across all loaded notices.
  int get unreadCount => notices.where((notice) => !notice.isRead).length;

  /// Notices filtered client-side according to [activeFilter].
  List<Notice> get filteredNotices {
    return switch (activeFilter) {
      NoticeFilter.all => notices,
      NoticeFilter.unread =>
        notices.where((n) => !n.isRead || expandedIds.contains(n.id)).toList(),
      NoticeFilter.exams =>
        notices.where((n) => n.category == NoticeCategory.exams).toList(),
      NoticeFilter.classes =>
        notices.where((n) => n.category == NoticeCategory.classes).toList(),
    };
  }
}

/// Manages fetching, filtering, optimistic read mutations, rollback, and
/// double-tap guards for the single-screen notice board.
@riverpod
class NoticesController extends _$NoticesController {
  int _feedbackSeq = 0;

  @override
  FutureOr<NoticesViewState> build() async {
    final repository = ref.watch(noticesRepositoryProvider);
    final feed = await repository.fetchNotices();
    return NoticesViewState(serverTime: feed.serverTime, notices: feed.notices);
  }

  /// Reloads from scratch, showing the loading skeleton during fetch.
  Future<void> retryLoad() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final feed = await ref.read(noticesRepositoryProvider).fetchNotices();
      return NoticesViewState(
        serverTime: feed.serverTime,
        notices: feed.notices,
      );
    });
  }

  /// Pull-to-refresh handler that preserves existing notices if fetch fails.
  Future<void> refresh() async {
    final current = state.value;
    if (current == null) {
      await retryLoad();
      return;
    }

    try {
      final feed = await ref.read(noticesRepositoryProvider).fetchNotices();
      state = AsyncData(
        current.copyWith(serverTime: feed.serverTime, notices: feed.notices),
      );
    } on NoticeFailure {
      state = AsyncData(
        current.copyWith(
          feedback: NoticeFeedback.refreshFailed(seq: ++_feedbackSeq),
        ),
      );
    } on Object {
      state = AsyncData(
        current.copyWith(
          feedback: NoticeFeedback.refreshFailed(seq: ++_feedbackSeq),
        ),
      );
    }
  }

  /// Changes the active filter chip client-side.
  void setFilter(NoticeFilter filter) {
    final current = state.value;
    if (current == null || current.activeFilter == filter) return;
    state = AsyncData(current.copyWith(activeFilter: filter));
  }

  /// Toggles in-place expansion of notice [id] and optimistically marks it read
  /// if it is currently unread. Ignores taps while [id] is already in-flight.
  Future<void> onTapNotice(String id) async {
    final current = state.value;
    if (current == null) return;
    if (current.inFlightIds.contains(id)) return;

    final index = current.notices.indexWhere((notice) => notice.id == id);
    if (index == -1) return;

    final target = current.notices[index];
    final nextExpanded = Set<String>.from(current.expandedIds);
    if (!nextExpanded.add(id)) {
      nextExpanded.remove(id);
    }

    if (target.isRead || current.isMarkingAll) {
      state = AsyncData(current.copyWith(expandedIds: nextExpanded));
      return;
    }

    final optimisticNotices = _replaceReadState(
      current.notices,
      id: id,
      isRead: true,
    );
    final nextInFlight = Set<String>.from(current.inFlightIds)..add(id);

    state = AsyncData(
      current.copyWith(
        expandedIds: nextExpanded,
        notices: optimisticNotices,
        inFlightIds: nextInFlight,
      ),
    );

    await _persistMarkAsRead(id);
  }

  /// Retries marking a notice [id] as read after a failed save rollback.
  Future<void> retryMarkAsRead(String id) async {
    final current = state.value;
    if (current == null) return;
    if (current.inFlightIds.contains(id) || current.isMarkingAll) return;

    final optimisticNotices = _replaceReadState(
      current.notices,
      id: id,
      isRead: true,
    );
    final nextInFlight = Set<String>.from(current.inFlightIds)..add(id);

    state = AsyncData(
      current.copyWith(notices: optimisticNotices, inFlightIds: nextInFlight),
    );

    await _persistMarkAsRead(id);
  }

  Future<void> _persistMarkAsRead(String id) async {
    try {
      await ref.read(noticesRepositoryProvider).markAsRead(id);
      final latest = state.value;
      if (latest == null) return;
      final remainingInFlight = Set<String>.from(latest.inFlightIds)
        ..remove(id);
      state = AsyncData(latest.copyWith(inFlightIds: remainingInFlight));
    } on Object {
      final latest = state.value;
      if (latest == null) return;
      final remainingInFlight = Set<String>.from(latest.inFlightIds)
        ..remove(id);
      final rolledBack = _replaceReadState(
        latest.notices,
        id: id,
        isRead: false,
      );
      state = AsyncData(
        latest.copyWith(
          notices: rolledBack,
          inFlightIds: remainingInFlight,
          feedback: NoticeFeedback.markReadFailed(
            seq: ++_feedbackSeq,
            noticeId: id,
          ),
        ),
      );
    }
  }

  /// Optimistically marks all notices as read and rolls back on failure.
  Future<void> markAllRead() async {
    final current = state.value;
    if (current == null) return;
    if (current.isMarkingAll || current.unreadCount == 0) return;

    final previousNotices = current.notices;
    final optimistic = current.notices
        .map((notice) => notice.copyWith(isRead: true))
        .toList();

    state = AsyncData(
      current.copyWith(
        notices: optimistic,
        expandedIds: const <String>{},
        isMarkingAll: true,
      ),
    );

    try {
      await ref.read(noticesRepositoryProvider).markAllRead();
      final latest = state.value;
      if (latest == null) return;
      state = AsyncData(latest.copyWith(isMarkingAll: false));
    } on Object {
      final latest = state.value;
      if (latest == null) return;
      state = AsyncData(
        latest.copyWith(
          notices: previousNotices,
          isMarkingAll: false,
          feedback: NoticeFeedback.markAllFailed(seq: ++_feedbackSeq),
        ),
      );
    }
  }

  /// Swipes a notice to toggle read/unread optimistically and emits an Undo
  /// SnackBar on success or rolls back on failure.
  Future<void> toggleReadBySwipe(String id, {bool emitUndo = true}) async {
    final current = state.value;
    if (current == null) return;
    if (current.inFlightIds.contains(id) || current.isMarkingAll) return;

    final index = current.notices.indexWhere((notice) => notice.id == id);
    if (index == -1) return;

    final target = current.notices[index];
    final previousRead = target.isRead;
    final nextRead = !previousRead;
    final nextInFlight = Set<String>.from(current.inFlightIds)..add(id);

    state = AsyncData(
      current.copyWith(
        notices: _replaceReadState(current.notices, id: id, isRead: nextRead),
        inFlightIds: nextInFlight,
      ),
    );

    try {
      final repo = ref.read(noticesRepositoryProvider);
      if (nextRead) {
        await repo.markAsRead(id);
      } else {
        await repo.markAsUnread(id);
      }
      final latest = state.value;
      if (latest == null) return;
      final remaining = Set<String>.from(latest.inFlightIds)..remove(id);
      state = AsyncData(
        latest.copyWith(
          inFlightIds: remaining,
          feedback: emitUndo
              ? NoticeFeedback.swipeToggled(
                  seq: ++_feedbackSeq,
                  noticeId: id,
                  markedRead: nextRead,
                )
              : latest.feedback,
        ),
      );
    } on Object {
      final latest = state.value;
      if (latest == null) return;
      final remaining = Set<String>.from(latest.inFlightIds)..remove(id);
      state = AsyncData(
        latest.copyWith(
          notices: _replaceReadState(
            latest.notices,
            id: id,
            isRead: previousRead,
          ),
          inFlightIds: remaining,
          feedback: NoticeFeedback.markReadFailed(
            seq: ++_feedbackSeq,
            noticeId: id,
          ),
        ),
      );
    }
  }

  /// Debug helper: clears local read state and reloads fresh mock notices.
  Future<void> resetLocalReadState() async {
    await ref.read(noticesRepositoryProvider).clearLocalReadState();
    await retryLoad();
  }

  List<Notice> _replaceReadState(
    List<Notice> list, {
    required String id,
    required bool isRead,
  }) {
    return list
        .map(
          (notice) =>
              notice.id == id ? notice.copyWith(isRead: isRead) : notice,
        )
        .toList();
  }
}
