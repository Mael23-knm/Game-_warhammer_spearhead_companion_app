import 'package:flutter/material.dart';
import 'package:warhammer_spearhead_companion_app/domain/unit.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/cardcaroussel.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/expandable_text.dart';
import '../../utils/localization.dart';

import '../../ui/core/ui/titlebar.dart';

class UnitPage extends StatelessWidget {
  const UnitPage(this.unitObj, {super.key});
  final Unit unitObj;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Titlebar(unitObj.getTitle(), false, ""),
      body: SingleChildScrollView(
        //padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ExpandableText(
                text: unitObj.getDescription(),
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 12),
            unitObj.getPage(context),

          ],
        ),
      ),
    );
  }
}
