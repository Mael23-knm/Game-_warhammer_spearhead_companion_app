import 'package:flutter/material.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/cardcaroussel.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/expandable_text.dart';
import '../../utils/localization.dart';

import '../../ui/core/ui/titlebar.dart';
import '../../domain/faction.dart';

class FactionPage extends StatelessWidget {
  const FactionPage(this.factionObj, {super.key});
  final Faction factionObj;
  final int zIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Titlebar(factionObj.getTitle(), true, factionObj.getImagePath()),
      body: SingleChildScrollView(
        //padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ExpandableText(
                text: factionObj.getDescription(),
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 12),

            CardCaroussel(
              factionObj.getBattletraits(),
              "Battle Traits",
              Theme.of(context).textTheme.headlineLarge,
              zIndex: zIndex + 1,
            ),

            //BattletraitsSection(factionObj.getBattletraits()),
            const SizedBox(height: 12),

            CardCaroussel(
              factionObj.getRegimentAbilities(),
              "Regiment Abilities",
              Theme.of(context).textTheme.headlineLarge,
              zIndex: zIndex + 1,
            ),
            const SizedBox(height: 12),

            CardCaroussel(
              factionObj.getUnits(),
              "Units",
              Theme.of(context).textTheme.headlineLarge,
              zIndex: zIndex + 1,
            ),
          ],
        ),
      ),
    );
  }
}
