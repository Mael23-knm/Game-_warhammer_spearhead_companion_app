import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:warhammer_spearhead_companion_app/ui/create/create_page.dart';
import 'package:warhammer_spearhead_companion_app/ui/join/join_page.dart';
import 'package:warhammer_spearhead_companion_app/ui/wiki/wiki_page.dart';
import '../ui/core/ui/scaffold_with_navigation_bar.dart';
import 'routes.dart';

// based on https://github.com/flutter/packages/blob/main/packages/go_router/example/lib/stateful_shell_route.dart

// root navigator key and for each entry in the bottom navigation bar a navigator key
final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
final _wikiNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'wiki');
final _joinNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'join');
final _createNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'create');

final router = GoRouter(
  navigatorKey: _rootNavigatorKey,
  debugLogDiagnostics: true,
  initialLocation: Routes.wiki,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return ScaffoldWithNavigationBar(navigationShell: navigationShell);
      },
      branches: _bottomNavBranches,
    ),
  ],
);

final _bottomNavBranches = [
  StatefulShellBranch(
    navigatorKey: _joinNavigatorKey,
    routes: [
      GoRoute(
        path: Routes.join,
        builder: (context, state) => const JoinPage(),),
    ],),
    StatefulShellBranch(
    navigatorKey: _wikiNavigatorKey,
    routes: [
      GoRoute(
        path: Routes.wiki,
        builder: (context, state) => const WikiPage(),
        routes: [
          GoRoute(
            path: Routes.wiki,
            builder: (context, state) => const WikiPage(),
          ),
        ],
      ),
    ],
  ),
  StatefulShellBranch(
    navigatorKey: _createNavigatorKey,
    routes: [
      GoRoute(
        path: Routes.create,
        builder: (context, state) => const CreatePage(),),
    ],),
];
