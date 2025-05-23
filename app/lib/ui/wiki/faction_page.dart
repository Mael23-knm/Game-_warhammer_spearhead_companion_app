import 'package:flutter/material.dart';
import '../../utils/localization.dart';

import '../../ui/core/ui/titlebar.dart';
import 'battletraits_section.dart';
import 'regimentabilites_section.dart';
import 'units_subpage.dart';
import '../../domain/faction.dart';

class FactionPage extends StatelessWidget {
  const FactionPage(this.factionObj, {super.key});
  final Faction factionObj;

  @override
  Widget build(BuildContext context) {
    Locale currentLocale = Localizations.localeOf(context);
    String languageCode = currentLocale.languageCode; // z. B. "de", "en"
    return Scaffold(
      appBar: Titlebar(factionObj.getName(), true, factionObj.getIconPath()),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              factionObj.getDescription(languageCode),
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 12),

            BattletraitsSection(factionObj.getBattletraits()),

            //BattletraitsSection(factionObj.getBattletraits()),
            const SizedBox(height: 12),

            RegimentAbilitiesSection(factionObj.getRegimentAbilities()),
            const SizedBox(height: 12),

            UnitsSubpage(factionObj.getUnits()),
          ],
        ),
      ),
    );
  }
}
