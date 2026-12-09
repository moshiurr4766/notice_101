import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/providers/notices_repository_provider.dart';
import 'package:notice_101/features/notices/domain/repositories/notices_repository.dart';
import 'package:notice_101/features/notices/presentation/controllers/notices_controller.dart';

class _FakeNoticesRepository implements NoticesRepository {
  _FakeNoticesRepository(this._initialNotices);

  final List<Notice> _initialNotices;
  final DateTime _serverTime = DateTime.parse('2026-12-09T18:00:00+06:00');

  Completer<void>? markAsReadCompleter;
  Completer<int>? markAllCompleter;
  bool shouldFailFetch = false;

  int markAsReadCalls = 0;
  int markAllCalls = 0;

  @override
  Future<NoticesFeed> fetchNotices({bool unreadOnly = false}) async {
    if (shouldFailFetch) {
      throw const NoticeFailure(NoticeFailureReason.loadFailed);
    }
    return NoticesFeed(
      serverTime: _serverTime,
      notices: List<Notice>.from(_initialNotices),
    );
  }

  @override
  Future<void> markAsRead(String id) async {
    markAsReadCalls++;
    if (markAsReadCompleter != null) {
      return markAsReadCompleter!.future;
    }
  }

  @override
  Future<void> markAsUnread(String id) async {}

  @override
  Future<int> markAllRead() async {
    markAllCalls++;
    if (markAllCompleter != null) {
      return markAllCompleter!.future;
    }
    return _initialNotices.where((n) => !n.isRead).length;
  }

  @override
  Future<void> clearLocalReadState() async {}
}

List<Notice> _seedNotices() {
  return <Notice>[
    Notice(
      id: 'n_001',
      category: NoticeCategory.classes,
      titleEn: 'Class rescheduled',
      titleBn: 'ক্লাসের সময় পরিবর্তন',
      bodyEn: 'Math moves to 5 PM.',
      bodyBn: 'গণিত বিকাল ৫টায় হবে।',
      publishedAt: DateTime.parse('2026-12-09T16:00:00+06:00'),
      isRead: false,
    ),
    Notice(
      id: 'n_002',
      category: NoticeCategory.general,
      titleEn: 'Holiday notice',
      titleBn: 'ছুটির বিজ্ঞপ্তি',
      bodyEn: 'Off on Monday.',
      bodyBn: 'সোমবার বন্ধ থাকবে।',
      publishedAt: DateTime.parse('2026-12-08T12:00:00+06:00'),
      isRead: true,
    ),
    Notice(
      id: 'n_003',
      category: NoticeCategory.exams,
      titleEn: 'Exam reminder',
      titleBn: 'পরীক্ষার অনুস্মারক',
      bodyEn: 'Model Test 2 tomorrow.',
      bodyBn: 'মডেল টেস্ট ২ আগামীকাল।',
      publishedAt: DateTime.parse('2026-12-09T10:00:00+06:00'),
      isRead: false,
    ),
  ];
}

void main() {
  group('NoticesController', () {
    test(
      'optimistic mark-read updates immediately and rolls back on failure',
      () async {
        final repo = _FakeNoticesRepository(_seedNotices());
        final completer = Completer<void>();
        repo.markAsReadCompleter = completer;

        final container = ProviderContainer(
          overrides: [noticesRepositoryProvider.overrideWithValue(repo)],
        );
        addTearDown(container.dispose);

        await container.read(noticesControllerProvider.future);
        final controller = container.read(noticesControllerProvider.notifier);

        final tapFuture = controller.onTapNotice('n_001');

        final optimistic = container
            .read(noticesControllerProvider)
            .requireValue;
        expect(optimistic.unreadCount, 1);
        expect(
          optimistic.notices.firstWhere((n) => n.id == 'n_001').isRead,
          isTrue,
        );
        expect(optimistic.expandedIds, contains('n_001'));
        expect(optimistic.inFlightIds, contains('n_001'));

        completer.completeError(
          const NoticeFailure(NoticeFailureReason.saveFailed),
        );
        await tapFuture;

        final rolledBack = container
            .read(noticesControllerProvider)
            .requireValue;
        expect(rolledBack.unreadCount, 2);
        expect(
          rolledBack.notices.firstWhere((n) => n.id == 'n_001').isRead,
          isFalse,
        );
        expect(rolledBack.inFlightIds, isEmpty);
        expect(
          rolledBack.feedback,
          isA<MarkReadFailedFeedback>().having(
            (f) => f.noticeId,
            'noticeId',
            'n_001',
          ),
        );
      },
    );

    test(
      'double-tap guard ignores repeated taps while save is in-flight',
      () async {
        final repo = _FakeNoticesRepository(_seedNotices());
        final completer = Completer<void>();
        repo.markAsReadCompleter = completer;

        final container = ProviderContainer(
          overrides: [noticesRepositoryProvider.overrideWithValue(repo)],
        );
        addTearDown(container.dispose);

        await container.read(noticesControllerProvider.future);
        final controller = container.read(noticesControllerProvider.notifier);

        final firstTap = controller.onTapNotice('n_001');
        final secondTap = controller.onTapNotice('n_001');

        expect(repo.markAsReadCalls, 1);
        expect(
          container.read(noticesControllerProvider).requireValue.expandedIds,
          contains('n_001'),
        );

        completer.complete();
        await Future.wait(<Future<void>>[firstTap, secondTap]);

        final finalState = container
            .read(noticesControllerProvider)
            .requireValue;
        expect(finalState.inFlightIds, isEmpty);
        expect(
          finalState.notices.firstWhere((n) => n.id == 'n_001').isRead,
          isTrue,
        );
      },
    );

    test('markAllRead updates optimistically, guards duplicates, and rolls back on failure', () async {
      final repo = _FakeNoticesRepository(_seedNotices());
      final completer = Completer<int>();
      repo.markAllCompleter = completer;

      final container = ProviderContainer(
        overrides: [noticesRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);

      await container.read(noticesControllerProvider.future);
      final controller = container.read(noticesControllerProvider.notifier);

      final firstCall = controller.markAllRead();
      final duplicateCall = controller.markAllRead();

      final optimistic = container.read(noticesControllerProvider).requireValue;
      expect(optimistic.unreadCount, 0);
      expect(optimistic.isMarkingAll, isTrue);
      expect(repo.markAllCalls, 1);

      completer.completeError(
        const NoticeFailure(NoticeFailureReason.saveFailed),
      );
      await Future.wait(<Future<void>>[firstCall, duplicateCall]);

      final rolledBack = container.read(noticesControllerProvider).requireValue;
      expect(rolledBack.unreadCount, 2);
      expect(rolledBack.isMarkingAll, isFalse);
      expect(
        rolledBack.notices.firstWhere((n) => n.id == 'n_001').isRead,
        isFalse,
      );
      expect(
        rolledBack.notices.firstWhere((n) => n.id == 'n_002').isRead,
        isTrue,
      );
      expect(
        rolledBack.notices.firstWhere((n) => n.id == 'n_003').isRead,
        isFalse,
      );
      expect(rolledBack.feedback, isA<MarkAllFailedFeedback>());
    });

    test(
      'pull-to-refresh error keeps existing notices and emits feedback',
      () async {
        final repo = _FakeNoticesRepository(_seedNotices());
        final container = ProviderContainer(
          overrides: [noticesRepositoryProvider.overrideWithValue(repo)],
        );
        addTearDown(container.dispose);

        await container.read(noticesControllerProvider.future);
        final controller = container.read(noticesControllerProvider.notifier);

        repo.shouldFailFetch = true;
        await controller.refresh();

        final state = container.read(noticesControllerProvider).requireValue;
        expect(state.notices, hasLength(3));
        expect(state.feedback, isA<RefreshFailedFeedback>());
      },
    );
  });
}
