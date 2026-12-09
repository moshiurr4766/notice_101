import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Creates the single-route [GoRouter] for Notice 101.
GoRouter createAppRouter({required WidgetBuilder homeBuilder}) {
  return GoRouter(
    initialLocation: '/',
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        name: 'notices',
        builder: (context, state) => homeBuilder(context),
      ),
    ],
  );
}
