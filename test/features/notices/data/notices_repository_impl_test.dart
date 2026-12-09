import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/debug/debug_flags.dart';
import 'package:notice_101/features/notices/data/local/read_state_store.dart';
import 'package:notice_101/features/notices/data/mock/notices_mock_adapter.dart';
import 'package:notice_101/features/notices/data/repositories/notices_repository_impl.dart';
import 'package:notice_101/features/notices/domain/repositories/notices_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String _sampleJson = '''
{
  "server_time": "2026-12-09T18:00:00+06:00",
  "notices": [
    {
      "id": "n_001",
      "category": "classes",
      "title_en": "Class rescheduled",
      "title_bn": "ক্লাসের সময় পরিবর্তন",
      "body_en": "Math moves from 4 PM to 5 PM.",
      "body_bn": "গণিত বিকাল ৪টার বদলে ৫টায় হবে।",
      "published_at": "2026-12-09T16:00:00+06:00",
      "is_read": false
    },
    {
      "id": "n_002",
      "category": "general",
      "title_en": "Holiday notice",
      "title_bn": "ছুটির বিজ্ঞপ্তি",
      "body_en": "Classes off on Monday.",
      "body_bn": "সোমবার ক্লাস বন্ধ থাকবে।",
      "published_at": "2026-12-08T11:59:59+06:00",
      "is_read": true
    },
    {
      "id": "n_003",
      "category": "exams",
      "title_en": "Exam reminder",
      "title_bn": "পরীক্ষার অনুস্মারক",
      "body_en": "Model Test 2 tomorrow at 10 AM.",
      "body_bn": "মডেল টেস্ট ২ আগামীকাল সকাল ১০টায়।",
      "published_at": "2026-12-09T09:00:00+06:00",
      "is_read": false
    }
  ]
}
''';

void main() {
  NoticesRepositoryImpl createRepository({required DebugFailureFlags flags}) {
    final adapter = NoticesMockAdapter(
      debugFlags: flags,
      loadAssetJson: () async => _sampleJson,
      loadDelay: Duration.zero,
      saveDelay: Duration.zero,
    );
    final dio = Dio(BaseOptions(baseUrl: 'https://mock.notice101.local'))
      ..httpClientAdapter = adapter;
    return NoticesRepositoryImpl(
      dio: dio,
      readStateStore: SharedPrefsReadStateStore(),
      mockAdapter: adapter,
    );
  }

  group('NoticesRepositoryImpl', () {
    test('merges read state using server OR local storage', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        'notice_101_read_ids': <String>['n_001'],
      });
      final repo = createRepository(flags: DebugFailureFlags());

      final feed = await repo.fetchNotices();
      final byId = {for (final n in feed.notices) n.id: n};

      expect(byId['n_001']!.isRead, isTrue); // false || true
      expect(byId['n_002']!.isRead, isTrue); // true || false
      expect(byId['n_003']!.isRead, isFalse); // false || false
    });

    test('persists to local storage only after save succeeds and survives reload', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final flags = DebugFailureFlags(failNextSaveOnce: true);
      final repo = createRepository(flags: flags);

      await repo.fetchNotices();

      await expectLater(
        () => repo.markAsRead('n_003'),
        throwsA(
          isA<NoticeFailure>().having(
            (e) => e.reason,
            'reason',
            NoticeFailureReason.saveFailed,
          ),
        ),
      );

      final prefsAfterFail = await SharedPreferences.getInstance();
      expect(prefsAfterFail.getStringList('notice_101_read_ids'), isNull);

      await repo.markAsRead('n_003');
      final prefsAfterSuccess = await SharedPreferences.getInstance();
      expect(
        prefsAfterSuccess.getStringList('notice_101_read_ids'),
        contains('n_003'),
      );

      // Recreate repository with a fresh mock adapter to simulate app restart.
      final restartedRepo = createRepository(flags: DebugFailureFlags());
      final reloaded = await restartedRepo.fetchNotices();
      final reloadedN3 = reloaded.notices.firstWhere((n) => n.id == 'n_003');
      expect(reloadedN3.isRead, isTrue);
    });

    test(
      'unreadOnly filters out both server-read and locally-read items',
      () async {
        SharedPreferences.setMockInitialValues(<String, Object>{
          'notice_101_read_ids': <String>['n_001'],
        });
        final repo = createRepository(flags: DebugFailureFlags());

        final unreadFeed = await repo.fetchNotices(unreadOnly: true);
        expect(unreadFeed.notices.map((n) => n.id).toList(), <String>['n_003']);
        expect(jsonDecode(_sampleJson), isA<Map<String, dynamic>>());
      },
    );
  });
}
