import 'package:ayudas_la_virginia/src/feature/home/presentation/page/home_page.dart';
import 'package:ayudas_la_virginia/src/feature/shell/presentation/shell.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  final GlobalKey<NavigatorState> _rootNavigatorKey =
      GlobalKey<NavigatorState>();
  final GlobalKey<StatefulNavigationShellState> _shellNavigatorKey =
      GlobalKey<StatefulNavigationShellState>();
  late final GoRouter router = GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,
    navigatorKey: _rootNavigatorKey,
    routes: <RouteBase>[
      StatefulShellRoute.indexedStack(
        parentNavigatorKey: _rootNavigatorKey,
        key: _shellNavigatorKey,
        builder:
            (
              BuildContext context,
              GoRouterState state,
              StatefulNavigationShell child,
            ) {
              return Shell(child: child);
            },
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: <RouteBase>[GoRoute(path: '/', builder: (_, _) => HomePage())],
          ),
        ],
      ),
    ],
  );
}
