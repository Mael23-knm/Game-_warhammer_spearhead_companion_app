import 'package:flutter/material.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/theme/colors.dart';

class ValueChangerButtonSet extends StatelessWidget {
  final Function onPressedDecrease;
  final Function onPressedIncrease;
  final IconData statIcon;

  const ValueChangerButtonSet({
    super.key,
    required this.onPressedDecrease,
    required this.onPressedIncrease,
    required this.statIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(0, 2, 0, 5),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 4,
        children: [
          Expanded(child: getIconButton(true, context, onPressedIncrease)),
          Expanded(child: getIconButton(false, context, onPressedDecrease)),
        ],
      ),
    );
  }

  Widget getIconButton(
    bool isIncrease,
    BuildContext context,
    Function onPressed,
  ) {
    return GestureDetector(
      onTap: () => onPressed(),
      child: Container(
        padding: const EdgeInsets.fromLTRB(0, 6, 0, 6),

        decoration: BoxDecoration(
          border: Border.all(
            color: Theme.of(context).colorScheme.onPrimary,
            width: 1.0,
          ),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            /*Icon(
              statIcon,
              color: Theme.of(context).colorScheme.onPrimary,
              size: 28,
            ),*/
            Icon(
              isIncrease ? Icons.add : Icons.remove,
              color: Theme.of(context).colorScheme.onPrimary,
              size: 28,
            ),
          ],
        ),
      ),
    );
  }
}
