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

    double iconHeight = 32;
    // calculate padding to include icon height
    double rightPaddingText = iconHeight + 16;

    return AppBar(
      backgroundColor: Theme.of(context).colorScheme.secondary,
      title: Stack(
        alignment: Alignment.center,
        children: [
          Center(
            child: Padding(
              padding: EdgeInsets.fromLTRB(0, 0, rightPaddingText, 0),
              child: getTitleText(context, textTheme),
            ),
          ),
          Positioned(
            right: 0,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: Image.asset(
                iconPath,
                height: iconHeight,
                errorBuilder:
                    (context, error, stackTrace) =>
                        const Icon(Icons.broken_image),
              ),
            ),
          ),
        ],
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
      /*style: TextStyle(
        backgroundColor: textTheme.headlineLarge?.backgroundColor,
        color: textTheme.headlineLarge?.color,
        fontFamily: textTheme.headlineLarge?.fontFamily,
        fontWeight: textTheme.headlineLarge?.fontWeight,
      ),*/
      style: textTheme.headlineLarge,
      maxLines: 1,
      minFontSize: 14,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.center,
      wrapWords: false,
    );
  }
}
