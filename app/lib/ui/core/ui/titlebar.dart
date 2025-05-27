import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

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
      title: Center(child: getTitleText(context, textTheme)),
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
            getTitleText(context, textTheme),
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

  AutoSizeText getTitleText(BuildContext context, TextTheme textTheme) {
    return AutoSizeText(
      title,
      style: textTheme.headlineLarge,
      maxLines: 1,
      minFontSize: 16,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.center,
      wrapWords: false,
    );
  }
}
