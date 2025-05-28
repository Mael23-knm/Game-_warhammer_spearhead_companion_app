import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:warhammer_spearhead_companion_app/data/factionrepository.dart';
import 'package:warhammer_spearhead_companion_app/domain/battletrait.dart';
import 'package:warhammer_spearhead_companion_app/domain/enhancement.dart';
import 'package:warhammer_spearhead_companion_app/domain/entity_base.dart';
import 'package:warhammer_spearhead_companion_app/domain/regimentability.dart';
import 'package:warhammer_spearhead_companion_app/domain/unit.dart';
import 'package:warhammer_spearhead_companion_app/domain/unitability.dart';
import 'package:warhammer_spearhead_companion_app/domain/weapon.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/theme/colors.dart';

import '../../utils/localization.dart';

import '../core/ui/titlebar.dart';
import '../../domain/faction.dart';

class WikiPage extends StatefulWidget {
  const WikiPage({super.key});

  @override
  State<WikiPage> createState() => _WikiPageState();
}

class _WikiPageState extends State<WikiPage> {
  late List<Faction> factionItems;
  late List<Unit> unitItems;
  late List<Weapon> itemItems;

  @override
  Widget build(BuildContext context) {
    factionItems = Provider.of<FactionRepository>(context).getAllFactions();
    unitItems = [];
    for (Faction faction in factionItems) {
      unitItems.addAll(faction.getUnits());
    }
    itemItems = [];
    for (Unit unit in unitItems) {
      itemItems.addAll(unit.getWeapons());
    }

    return Scaffold(
      backgroundColor: Colors.grey[400],
      appBar: Titlebar(context.loc.wiki_title),
      body: ListView(
        padding: const EdgeInsets.only(top: 10, bottom: 16),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.amber),
                  borderRadius: BorderRadius.circular(25),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.amber, width: 2),
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          _buildExpansionTile("Factions", factionItems),
          _buildExpansionTile("Units", unitItems),
          _buildExpansionTile("Items", itemItems),
        ],
      ),
    );
  }

  Widget _buildExpansionTile(String title, List<EntityBase> items) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.appBgColor1,
          border: Border.all(color: Colors.blue.shade900, width: 1.5),
          borderRadius: BorderRadius.circular(8),
        ),
        child: ExpansionTile(
          iconColor: AppColors.textColor1,
          collapsedIconColor: AppColors.textColor1,
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: StaggeredGrid.count(
                crossAxisCount: 4,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                axisDirection: AxisDirection.down,
                children:
                    items.map((item) {
                      return item.getMenuItem(context);
                    }).toList(),
              ),
              // old / alternate grid view
              // if we keep using the new one we may want to remove the maxLines
              // propterties from the text on the menu Cards

              /*GridView.count(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                crossAxisCount: 4,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 0.65,
                children:
                    items.map((item) {
                      return item.getMenuItem(context);
                    }).toList(),
              ),*/
            ),
          ],
        ),
      ),
    );
  }
}
