import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/providers/notices_repository_provider.dart';
import 'package:notice_101/features/notices/domain/repositories/notices_repository.dart';
import 'package:notice_101/features/notices/presentation/screens/notices_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _InMemoryAssetLoader extends AssetLoader {
  const _InMemoryAssetLoader(this.translations);

  final Map<String, Map<String, dynamic>> translations;

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) async {
    return translations[locale.languageCode] ?? translations['en'];
  }
}

class _StubNoticesRepository implements NoticesRepository {
  @override
  Future<NoticesFeed> fetchNotices({bool unreadOnly = false}) async {
    return NoticesFeed(
      serverTime: DateTime.parse('2026-12-09T18:00:00+06:00'),
      notices: <Notice>[
        Notice(
          id: 'n_001',
          category: NoticeCategory.classes,
          titleEn: 'Class rescheduled',
          titleBn: 'ক্লাসের সময় পরিবর্তন',
          bodyEn: 'Tomorrow Math moves from 4 PM to 5 PM.',
          bodyBn: 'আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।',
          publishedAt: DateTime.parse('2026-12-09T16:00:00+06:00'),
          isRead: false,
        ),
      ],
    );
  }

  @override
  Future<void> markAsRead(String id) async {}

  @override
  Future<void> markAsUnread(String id) async {}

  @override
  Future<int> markAllRead() async => 1;

  @override
  Future<void> clearLocalReadState() async {}
}

void main() {
  testWidgets('tapping an unread notice expands it in place and clears New', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await EasyLocalization.ensureInitialized();

    final enJson = await rootBundle.loadString('assets/translations/en.json');
    final bnJson = await rootBundle.loadString('assets/translations/bn.json');

    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const <Locale>[Locale('en'), Locale('bn')],
        path: 'assets/translations',
        fallbackLocale: const Locale('en'),
        assetLoader: _InMemoryAssetLoader(<String, Map<String, dynamic>>{
          'en': jsonDecode(enJson) as Map<String, dynamic>,
          'bn': jsonDecode(bnJson) as Map<String, dynamic>,
        }),
        child: ProviderScope(
          overrides: [
            noticesRepositoryProvider.overrideWithValue(
              _StubNoticesRepository(),
            ),
          ],
          child: Builder(
            builder: (context) => MaterialApp(
              theme: AppTheme.light(),
              localizationsDelegates: context.localizationDelegates,
              supportedLocales: context.supportedLocales,
              locale: context.locale,
              home: const NoticesScreen(),
            ),
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Notices'), findsOneWidget);
    expect(find.text('Class rescheduled'), findsOneWidget);
    expect(find.text('New'), findsOneWidget);
    expect(find.text('Tomorrow Math moves from 4 PM to 5 PM.'), findsNothing);

    await tester.tap(find.text('Class rescheduled'));
    await tester.pumpAndSettle();

    expect(find.text('New'), findsNothing);
    expect(find.text('Tomorrow Math moves from 4 PM to 5 PM.'), findsOneWidget);
  });
}
