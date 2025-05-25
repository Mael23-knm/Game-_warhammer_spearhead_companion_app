import 'package:flutter/material.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/cardcaroussel.dart';
import '../../utils/localization.dart';

import '../../ui/core/ui/titlebar.dart';
import '../../domain/faction.dart';

class FactionPage extends StatelessWidget {
  const FactionPage(this.factionObj, {super.key});
  final Faction factionObj;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Titlebar(factionObj.getTitle(), true, factionObj.getIconPath()),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              factionObj.getDescription(),
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 12),

            CardCaroussel(factionObj.getBattletraits(), "Battle Traits"),

            //BattletraitsSection(factionObj.getBattletraits()),
            const SizedBox(height: 12),

            CardCaroussel(
              factionObj.getRegimentAbilities(),
              "Regiment Abilities",
            ),
            const SizedBox(height: 12),

            CardCaroussel(factionObj.getUnits(), "Units"),
          ],
        ),
      ),
    );
  }
}
