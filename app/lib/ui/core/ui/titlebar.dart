import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/theme/colors.dart';

import '../../../utils/localization.dart';
import '../../../routing/routes.dart';

import '../theme/util.dart';

class Titlebar extends StatelessWidget implements PreferredSizeWidget {
  const Titlebar(this.title, [this.hasIcon = false, this.iconPath = ""]);
  final String title;
  final bool hasIcon;
  final String iconPath;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  Widget getAppbarWithoutIcon(BuildContext context) {
    TextTheme textTheme = createTextTheme(context, "Inter", "Cinzel");
    return AppBar(
      backgroundColor: Theme.of(context).colorScheme.secondary,
      title: Center(child: Text(title)),
      titleTextStyle: textTheme.headlineLarge,
    );
  }

  Widget getAppbarWithIcon(BuildContext context) {
    TextTheme textTheme = createTextTheme(context, "Inter", "Cinzel");
    return AppBar(
      backgroundColor: Theme.of(context).colorScheme.secondary,
      title: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(title),
            const SizedBox(width: 16),
            Image.asset(iconPath, height: 32),
          ],
        ),
      ),
      titleTextStyle: textTheme.headlineLarge,
    );
  }

  @override
  Widget build(BuildContext context) {
    return (hasIcon)
        ? getAppbarWithIcon(context)
        : getAppbarWithoutIcon(context);
  }
}
