import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:warhammer_spearhead_companion_app/data/gamestaterepository.dart';
import 'package:warhammer_spearhead_companion_app/domain/gamestate.dart';
import 'package:warhammer_spearhead_companion_app/domain/unit.dart';
import 'package:warhammer_spearhead_companion_app/domain/weapon.dart';
import 'package:warhammer_spearhead_companion_app/ui/create/create_page.dart';
import 'package:warhammer_spearhead_companion_app/ui/ingame/game_lobby_page.dart';
import 'package:warhammer_spearhead_companion_app/ui/ingame/ingame_faction_page.dart';
import 'package:warhammer_spearhead_companion_app/ui/ingame/phase_page.dart';
import 'package:warhammer_spearhead_companion_app/ui/ingame/who_begins_page.dart';
import 'package:warhammer_spearhead_companion_app/ui/join/join_page.dart';
import 'package:warhammer_spearhead_companion_app/ui/wiki/item_page.dart';
import 'package:warhammer_spearhead_companion_app/ui/wiki/unit_page.dart';
import 'package:warhammer_spearhead_companion_app/ui/wiki/wiki_page.dart';
import 'package:warhammer_spearhead_companion_app/ui/wiki/faction_page.dart';
import '../ui/core/ui/scaffold_with_navigation_bar.dart';
import 'routes.dart';
import '../domain/faction.dart';

// based on https://github.com/flutter/packages/blob/main/packages/go_router/example/lib/stateful_shell_route.dart

// root navigator key and for each entry in the bottom navigation bar a navigator key
final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
final _wikiNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'wiki');
final _joinNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'join');
final _createNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'create');

GameStateRepository getGSRepo(BuildContext context) =>
    Provider.of<GameStateRepository>(context);

GoRouter createRouter(BuildContext context) {
  return GoRouter(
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
      GoRoute(
        name: "ingame",
        path: Routes.ingame,
        // builds empty dummy site so GoRouter doesnt mecker rum
        builder: (context, state) => const SizedBox.shrink(),
        routes: [
          GoRoute(
            name: "gameLobby",
            path: Routes.gameLobby,
            builder: (context, state) {
              //debugPrint("EXTRA = ${state.extra}");
              return GameLobbyPage(getGSRepo(context));
            },
          ),
          GoRoute(
            name: "phaseScreen",
            path: Routes.phaseScreen,
            builder: (context, state) {
              //debugPrint("EXTRA = ${state.extra}");
              return PhasePage(getGSRepo(context));
            },
          ),
          GoRoute(
            name: "whoBeginsScreen",
            path: Routes.whoBegins,
            builder: (context, state) {
              //debugPrint("EXTRA = ${state.extra}");
              return WhoBeginsPage(getGSRepo(context));
            },
          ),
          GoRoute(
            name: "ingameFactionScreen",
            path: Routes.ingameFaction,
            builder: (context, state) {
              //debugPrint("EXTRA = ${state.extra}");
              return IngameFactionPage(getGSRepo(context));
            },
          ),
          GoRoute(
            name: "ingameOpponentFactionScreen",
            path: Routes.ingameFactionOpponent,
            builder: (context, state) {
              //debugPrint("EXTRA = ${state.extra}");
              return IngameFactionPage(getGSRepo(context), opponentview: true);
            },
          ),
        ],
      ),
    ],
  );
}

final _bottomNavBranches = [
  StatefulShellBranch(
    navigatorKey: _joinNavigatorKey,
    routes: [
      GoRoute(
        path: Routes.join,
        builder: (context, state) => JoinPage(getGSRepo(context)),
      ),
    ],
  ),
  StatefulShellBranch(
    navigatorKey: _wikiNavigatorKey,
    routes: [
      GoRoute(
        name: "wiki",
        path: Routes.wiki,
        builder: (context, state) => WikiPage(),
        routes: [
          GoRoute(
            name: 'factionDetail',
            path: Routes.factionDetail,
            builder: (context, state) {
              //debugPrint("EXTRA = ${state.extra}");
              final Map<String, dynamic> factionJson =
                  state.extra as Map<String, dynamic>;
              final Faction factionObj = Faction.fromJson(factionJson);
              return FactionPage(factionObj);
            },
          ),
          GoRoute(
            name: 'unitDetail',
            path: Routes.unitDetail,
            builder: (context, state) {
              //debugPrint("EXTRA = ${state.extra}");
              final Map<String, dynamic> unitJson =
                  state.extra as Map<String, dynamic>;
              final Unit unitObj = Unit.fromJson(unitJson);
              return UnitPage(unitObj);
            },
          ),
          GoRoute(
            name: 'itemDetail',
            path: Routes.itemDetail,
            builder: (context, state) {
              //debugPrint("EXTRA = ${state.extra}");
              final Map<String, dynamic> itemJson =
                  state.extra as Map<String, dynamic>;
              final Weapon itemObj = Weapon.fromJson(itemJson);
              return ItemPage(itemObj);
            },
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
        builder: (context, state) => CreatePage(getGSRepo(context)),
      ),
    ],
  ),
];
