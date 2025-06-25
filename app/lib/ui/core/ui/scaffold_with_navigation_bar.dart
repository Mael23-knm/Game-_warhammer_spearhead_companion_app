import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../utils/localization.dart';

class ScaffoldWithNavigationBar extends StatelessWidget {
  /// Constructs an [ScaffoldWithNavBar].
  const ScaffoldWithNavigationBar({required this.navigationShell, Key? key})
    : super(key: key ?? const ValueKey<String>('ScaffoldWithNavigationBar'));

  /// The navigation shell and container for the branch Navigators.
  final StatefulNavigationShell navigationShell;

  // #docregion configuration-custom-shell
  // ToDo: vl etwas wie if (_selectedFolder != null) vor notes
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        destinations: <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.group_add),
            label: context.loc.join_title,
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book),
            label: context.loc.wiki_title,
          ),
          NavigationDestination(
            icon: Icon(Icons.add_box),
            label: context.loc.create_title,
          ),
        ],
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected:
            (int index) => _onDestinationSelected(context, index),
      ),
    );
  }
  // #enddocregion configuration-custom-shell

  void _onDestinationSelected(BuildContext context, int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }
}
