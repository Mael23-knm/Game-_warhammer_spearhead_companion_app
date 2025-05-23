import 'package:flutter/material.dart';
import '../../utils/localization.dart';

import '../../ui/core/ui/titlebar.dart';
import 'battletraits_section.dart';
import 'regimentalabilites_section.dart';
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
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Faction description as simple text
          Container(child: Text(factionObj.getDescription(languageCode))),

          SizedBox(height: 12),

          BattletraitsSection(factionObj.getBattletraits()),
          SizedBox(height: 12),

          RegimentalAbilitiesSection(factionObj.getRegimentAbilities()),
          SizedBox(height: 12),

          UnitsSubpage(factionObj.getUnits()),
        ],
      ),
    );
  }
}
