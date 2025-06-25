import 'package:flutter/material.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/theme/colors.dart';

class CustomCard extends StatelessWidget {
  final List<Widget> widgetList;
  final int zIndex;

  const CustomCard({super.key, required this.widgetList, this.zIndex = 0});

  @override
  Widget build(BuildContext context) {
    /*Color borderColor =
        (zIndex % 2 == 0)
            ? Colors.transparent
            : AppColors.highlightBorderColor1;
    double borderWidth = (zIndex % 2 == 0) ? 0 : 3;*/
    double elevation = (zIndex % 2 == 0) ? 5 : 3;
    double padding = (zIndex % 2 == 0) ? 0 : 5;

    return Card(
      /*shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
        side: BorderSide(color: borderColor, width: borderWidth),
      ),*/
      // borderOnForeground: true,
      surfaceTintColor:
          Theme.of(context).textTheme.headlineLarge?.backgroundColor ??
          Colors.transparent,
      elevation: elevation,
      child: Padding(
        padding: EdgeInsets.all(padding),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: widgetList,
        ),
      ),
    );
  }
}
