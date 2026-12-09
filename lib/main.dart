import 'dart:async';

import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

import 'core/config/app_config.dart';
import 'core/debug/debug_flags.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/splash_gate.dart';
import 'features/notices/data/local/read_state_store.dart';
import 'features/notices/data/mock/notices_mock_adapter.dart';
import 'features/notices/data/repositories/notices_repository_impl.dart';
import 'features/notices/domain/providers/notices_repository_provider.dart';
import 'features/notices/presentation/screens/notices_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await initializeDateFormatting();

  final debugFlags = DebugFailureFlags();
  final mockAdapter = NoticesMockAdapter(debugFlags: debugFlags);
  final dio = Dio(BaseOptions(baseUrl: 'https://mock.notice101.local'))
    ..httpClientAdapter = mockAdapter;
  final readStateStore = SharedPrefsReadStateStore();
  final repository = NoticesRepositoryImpl(
    dio: dio,
    readStateStore: readStateStore,
    mockAdapter: mockAdapter,
  );

  runApp(
    EasyLocalization(
      supportedLocales: const <Locale>[Locale('en'), Locale('bn')],
      path: AppConfig.translationsPath,
      fallbackLocale: const Locale('en'),
      child: ProviderScope(
        overrides: [
          debugFailureFlagsProvider.overrideWithValue(debugFlags),
          noticesRepositoryProvider.overrideWithValue(repository),
        ],
        child: const Notice101App(),
      ),
    ),
  );
}

/// Root widget configuring [GoRouter], light/dark themes, and localization.
class Notice101App extends StatefulWidget {
  const Notice101App({
    super.key,
    this.splashDuration = AppConfig.splashDuration,
  });

  final Duration splashDuration;

  @override
  State<Notice101App> createState() => _Notice101AppState();
}

class _Notice101AppState extends State<Notice101App> {
  late final GoRouter _router = createAppRouter(
    homeBuilder: (_) => SplashGate(
      duration: widget.splashDuration,
      child: const NoticesScreen(),
    ),
  );

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (_) => 'appTitle'.tr(),
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      localizationsDelegates: <LocalizationsDelegate<dynamic>>[
        ...context.localizationDelegates,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      routerConfig: _router,
    );
  }
}
