import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/debug/debug_flags.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/features/notices/data/local/read_state_store.dart';
import 'package:notice_101/features/notices/data/mock/notices_mock_adapter.dart';
import 'package:notice_101/features/notices/data/repositories/notices_repository_impl.dart';
import 'package:notice_101/features/notices/domain/providers/notices_repository_provider.dart';
import 'package:notice_101/features/notices/presentation/screens/notices_screen.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_skeleton_list.dart';
import 'package:notice_101/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _InMemoryAssetLoader extends AssetLoader {
  const _InMemoryAssetLoader(this.translations);

  final Map<String, Map<String, dynamic>> translations;

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) async {
    return translations[locale.languageCode] ?? translations['en'];
  }
}

late final String _enJson;
late final String _bnJson;
late final String _noticesJson;

Future<Widget> _buildTestApp({
  required DebugFailureFlags debugFlags,
  Duration loadDelay = Duration.zero,
  Duration saveDelay = Duration.zero,
  Duration splashDuration = Duration.zero,
  ThemeData? themeOverride,
}) async {
  SharedPreferences.setMockInitialValues(<String, Object>{});
  await EasyLocalization.ensureInitialized();

  final mockAdapter = NoticesMockAdapter(
    debugFlags: debugFlags,
    loadAssetJson: () async => _noticesJson,
    loadDelay: loadDelay,
    saveDelay: saveDelay,
  );
  final dio = Dio(BaseOptions(baseUrl: 'https://mock.notice101.local'))
    ..httpClientAdapter = mockAdapter;
  final repository = NoticesRepositoryImpl(
    dio: dio,
    readStateStore: SharedPrefsReadStateStore(),
    mockAdapter: mockAdapter,
  );

  return EasyLocalization(
    supportedLocales: const <Locale>[Locale('en'), Locale('bn')],
    path: 'assets/translations',
    fallbackLocale: const Locale('en'),
    saveLocale: false,
    assetLoader: _InMemoryAssetLoader(<String, Map<String, dynamic>>{
      'en': jsonDecode(_enJson) as Map<String, dynamic>,
      'bn': jsonDecode(_bnJson) as Map<String, dynamic>,
    }),
    child: ProviderScope(
      overrides: [
        debugFailureFlagsProvider.overrideWithValue(debugFlags),
        noticesRepositoryProvider.overrideWithValue(repository),
      ],
      child: themeOverride == null
          ? Notice101App(splashDuration: splashDuration)
          : Builder(
              builder: (context) => MaterialApp(
                theme: themeOverride,
                localizationsDelegates: <LocalizationsDelegate<dynamic>>[
                  ...context.localizationDelegates,
                  ...GlobalMaterialLocalizations.delegates,
                ],
                supportedLocales: context.supportedLocales,
                locale: context.locale,
                home: const NoticesScreen(),
              ),
            ),
    ),
  );
}

void main() {
  setUpAll(() async {
    _enJson = File('assets/translations/en.json').readAsStringSync();
    _bnJson = File('assets/translations/bn.json').readAsStringSync();
    _noticesJson = File('assets/mock/notices.json').readAsStringSync();
    await initializeDateFormatting();
  });

  testWidgets(
    'full app flow: skeleton -> EN/BN switch -> expand -> rollback -> empty -> error',
    (WidgetTester tester) async {
      final debugFlags = DebugFailureFlags();
      final app = await _buildTestApp(
        debugFlags: debugFlags,
        loadDelay: const Duration(milliseconds: 120),
        saveDelay: const Duration(milliseconds: 40),
      );

      await tester.pumpWidget(app);
      // Let EasyLocalization load translations on first frame, while API is loading.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 20));
      expect(find.byType(NoticeSkeletonList), findsOneWidget);

      await tester.pumpAndSettle();
      expect(find.text('Notices'), findsOneWidget);
      expect(find.text('Exam routine published'), findsOneWidget);

      // Verify title and header actions render on the same single horizontal row.
      final titleCenterY = tester.getCenter(find.text('Notices')).dy;
      final markAllCenterY = tester.getCenter(find.text('Mark all read')).dy;
      final langCenterY = tester.getCenter(find.text('বাংলা')).dy;
      expect((titleCenterY - markAllCenterY).abs(), lessThan(8.0));
      expect((titleCenterY - langCenterY).abs(), lessThan(8.0));

      // Switch EN -> বাংলা and verify PopupMenuButton + Bangla UI do not throw.
      await tester.tap(find.text('বাংলা'));
      await tester.pumpAndSettle();
      expect(find.text('নোটিশ'), findsOneWidget);
      expect(find.text('পরীক্ষার রুটিন প্রকাশিত হয়েছে'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Switch back বাংলা -> EN.
      await tester.tap(find.text('EN'));
      await tester.pumpAndSettle();
      expect(find.text('Notices'), findsOneWidget);

      // Tap an unread notice with a link -> expands in place and shows attachment chip.
      await tester.tap(find.text('Exam routine published'));
      await tester.pumpAndSettle();
      expect(find.text('final-routine'), findsOneWidget);

      // Arm one-shot save failure via debug menu, then tap another unread notice.
      await tester.tap(find.byIcon(Icons.bug_report_outlined));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Fail next save once'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Class rescheduled'));
      await tester.pumpAndSettle();
      expect(find.text("Couldn't mark as read"), findsOneWidget);
      expect(find.text('RETRY'), findsOneWidget);

      // Tap RETRY -> succeeds cleanly.
      await tester.tap(find.text('RETRY'));
      await tester.pumpAndSettle();

      // Mark all read and switch to Unread filter -> caught up state.
      await tester.tap(find.text('Mark all read'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Unread'));
      await tester.pumpAndSettle();
      expect(find.text("You're all caught up"), findsOneWidget);

      // Empty state via debug menu.
      await tester.tap(find.byIcon(Icons.bug_report_outlined));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Empty mock list'));
      await tester.pump(const Duration(milliseconds: 150));
      await tester.pumpAndSettle();
      expect(find.text('No notices yet'), findsOneWidget);

      // Disable empty mode, then trigger full-screen Error state and recover via Retry.
      await tester.tap(find.byIcon(Icons.bug_report_outlined));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Empty mock list'));
      await tester.pump(const Duration(milliseconds: 150));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.bug_report_outlined));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Simulate load error screen'));
      await tester.pump(const Duration(milliseconds: 150));
      await tester.pumpAndSettle();
      expect(find.text("Couldn't load notices"), findsOneWidget);

      await tester.tap(find.text('Retry'));
      await tester.pump(const Duration(milliseconds: 150));
      await tester.pumpAndSettle();
      expect(find.text('Exam routine published'), findsOneWidget);
    },
  );

  testWidgets(
    'narrow 320px dark mode with 1.4x text scale renders without overflow',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final debugFlags = DebugFailureFlags();
      final app = await _buildTestApp(
        debugFlags: debugFlags,
        themeOverride: AppTheme.dark(),
      );

      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(textScaler: TextScaler.linear(1.4)),
          child: app,
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      await tester.pumpAndSettle();

      await tester.tap(find.text('বাংলা'));
      await tester.pumpAndSettle();

      expect(find.text('নোটিশ'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('splash screen displays logo and transitions to notices board', (
    WidgetTester tester,
  ) async {
    final debugFlags = DebugFailureFlags();
    final app = await _buildTestApp(
      debugFlags: debugFlags,
      splashDuration: const Duration(milliseconds: 120),
    );

    await tester.pumpWidget(app);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 20));

    expect(find.text('Notice 101'), findsOneWidget);
    expect(find.text('School notices, calm and clear'), findsOneWidget);
    expect(find.bySemanticsLabel('Notice 101 logo'), findsWidgets);

    await tester.pump(const Duration(milliseconds: 150));
    await tester.pumpAndSettle();

    expect(find.text('Notices'), findsOneWidget);
    expect(find.text('Exam routine published'), findsOneWidget);
  });
}
