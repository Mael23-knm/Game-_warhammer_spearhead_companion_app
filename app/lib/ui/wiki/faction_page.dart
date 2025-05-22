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
    return Scaffold(
      appBar: Titlebar("Faction A", true, "assets/test/testfaction.jpg"),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Faction description as simple text
          Text(
            "In the years before the Age of Sigmar began, the Stormcast Eternals honed their martial skills...",
          ),
          SizedBox(height: 12),

          // Battle Traits
          BattletraitsSection(),
          SizedBox(height: 12),

          // Regimental Abilities
          RegimentalAbilitiesSection(),
          SizedBox(height: 12),

          // Units (repeatable)
          UnitsSubpage(),
        ],
      ),
    );
  }
}
