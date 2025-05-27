import 'package:flutter/material.dart';
import 'package:warhammer_spearhead_companion_app/domain/weapon.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/cardcaroussel.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/expandable_text.dart';
import '../../utils/localization.dart';

import '../../ui/core/ui/titlebar.dart';

class ItemPage extends StatelessWidget {
  const ItemPage(this.itemObj, {super.key});
  final Weapon itemObj;
  final int zIndex = 0;

  @override
  Widget build(BuildContext context) {
    List<Widget> widgetList = [];

    if (itemObj.getDescription() != "") {
      widgetList.add(
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: ExpandableText(
            text: itemObj.getDescription(),
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ),
      );
      widgetList.add(const SizedBox(height: 12));
    }

    widgetList.add(itemObj.getPage(context, zIndex: zIndex));

    return Scaffold(
      appBar: Titlebar(itemObj.getTitle()),
      body: SingleChildScrollView(
        //padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: widgetList,
        ),
      ),
    );
  }
}
