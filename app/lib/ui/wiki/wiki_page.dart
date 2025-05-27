import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:go_router/go_router.dart';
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
  WikiPage({super.key});

  /// This is only for testing purposes. In a real application, you would fetch this data from the JSON loader
  final List<Faction> factionItemsForTesting = List.generate(
    20,
    (index) => Faction(
      index.toString(),
      'Faction $index',
      "A Bitterbark Copse is a gathering of Sylvaneth that channels the spirit-song of Alarielle’s warlike Summer Aspect to purge the enemies of natural law. they are led by a Branchwych, a vengeful creature of bark and briar that cleaves through foes with their scythe. Fiercely protective of both their forest and their kin, each Branchwych wields verdant magic that allows them to weave sundered Sylvaneth barkflesh back together or add a thorned edge to their enchanted weapons. Alongside them stride the wood-sinewed warriors of the Copse. Kurnoth Hunters fire with devastating accuracy from the back lines. They are uniquely in tune with the vibrations of the realmroots, allowing them to draw upon Alarielle’s might wherever they might be. Defending them are the Tree-Revenants, fey beings imbued with the memories of their fallen ancestors, who have ever sought to protect natural places of power. With centuries of experience to draw on, they are martial experts, able to switch between attacking and defending with natural fluidity. Each Copse is also accompanied by a Treelord, an ancient arboreal giant. Each one has lived for untold years, growing ever taller, wiser and more fearsome in battle.",
      [],
      'assets/test/testfaction.jpg',
      [
        Unit(
          "branchwych",
          "assets/test/testunit.jpg",
          "Branchwych",
          """Warrior matriarchs and guardians of the Sylvaneth’s legacy, Branchwyches lead their kin to battle with blasts of sorcery and hissing swings of their scythes, even as their bittergrub familiars lash and bite their adversaries. ese same weapons are used when the ghting is done to harvest the life essence and memories from the Sylvaneth’s fallen. It is the duty of the Branchwyches to revive their kin with the verdurous harmonies of Ghyran and, if they fall, to plant their lamentiri amidst the soulpod groves to allow Alarielle’s future children to inherit the feelings and experiences within them.""",
          ["Hero", "Wizard", "Infantry"],
          1,
          5,
          6,
          5,
          2,
          [
            Weapon(
              "greenwood_scythe_longtest",
              "Greenwood Scythe and Bittergrub Lorem Ipsum Longtestium Name Dolor Sit Amet",
              "",
              [],
              "melee",
              0,
              3,
              3,
              4,
              1,
              "D3",
              "",
            ),
          ],
          [
            UnitAbility(
              "verdurous_harmony",
              "Your Hero Phase",
              "Verdurous Harmony",
              "The wizard plucks reviving motes of magic from the air and uses them to renew the broken forms of fallen warriors.",
              "On a 7+, you can return 1 slain model to the target unit. If you picked a Tree-Revenants unit, you can return D3 slain models instead of 1.",
              "Pick a visible friendly unit wholly within 18\" of this unit to be the target, then make a casting roll of 2D6.",
              "",
              [],
            ),
          ],
          [
            Enhancement(
              "regrowth",
              "Your Hero Phase",
              "Regrowth",
              "Your general channels an invigorating bloom of magic.",
              "On a 5+, Heal (D6) the target.",
              "Pick a visible friendly unit wholly within 18\" of your general to be the target, then make a casting roll of 2D6.",
              "",
              [],
            ),
            Enhancement(
              "regrowth",
              "Your Hero Phase",
              "Regrowth",
              "Your general channels an invigorating bloom of magic.",
              "On a 5+, Heal (D6) the target.",
              "Pick a visible friendly unit wholly within 18\" of your general to be the target, then make a casting roll of 2D6.",
              "",
              [],
            ),
            Enhancement(
              "regrowth",
              "Your Hero Phase",
              "Regrowth",
              "Your general channels an invigorating bloom of magic.",
              "On a 5+, Heal (D6) the target.",
              "Pick a visible friendly unit wholly within 18\" of your general to be the target, then make a casting roll of 2D6.",
              "",
              [],
            ),
            Enhancement(
              "regrowth",
              "Your Hero Phase",
              "Regrowth",
              "Your general channels an invigorating bloom of magic.",
              "On a 5+, Heal (D6) the target.",
              "Pick a visible friendly unit wholly within 18\" of your general to be the target, then make a casting roll of 2D6.",
              "",
              [],
            ),
          ],
          true,
        ),
        Unit(
          "kurnoth_hunters",
          "assets/test/testunit3.jpg",
          "Kurnoth Hunters",
          """Champions amongst the forest kindred, each Kurnoth Hunter is skilled in the use of a variety of enchanted weapons, among them a greatbow the size of an artillery piece. The first of these ferocious warriors was planted after Alarielle came into her summer aspect, imbuing her chosen envoys with the tenacity and strength required for war. they are particularly in tune with the realmroots, allowing them to sense the Everqueen’s will and convey orders to their kin. During battle, Kurnoth Hunters armed with bows will dig their roots into the ground and fire into the enemy’s lines tirelessly, weathering any oncoming storm.""",
          ["Infantry"],
          3,
          5,
          5,
          4,
          2,
          [
            Weapon(
              "kurnoth_greatbow",
              "Kurnoth Greatbow",
              "",
              [],
              "ranged",
              18,
              2,
              3,
              3,
              1,
              "2",
              "",
            ),
            Weapon(
              "vicious_claws",
              "Vicious Claws",
              "",
              [],
              "melee",
              0,
              3,
              3,
              3,
              0, // Rend = "-" ist das gleiche wie 0?
              "1",
              "",
            ),
          ],
          [
            UnitAbility(
              "envoys_of_the_everqueen",
              "Passive",
              "Envoys of the Everqueen",
              "Kurnoth Hunters can channel a fraction of their goddess’s divine power through those sites that resonate with the realmroots.",
              "While this unit is contesting an objective, friendly units contesting that objective have WARD (6+).",
              "",
              "",
              [],
            ),
          ],
          [],
          false,
        ),
        Unit(
          "branchwych_longtest",
          "assets/test/testunit2.jpg",
          "Branchwych Longtest Testitest Lorem Ipsum Name",
          """Warrior matriarchs and guardians of the Sylvaneth’s legacy, Branchwyches lead their kin to battle with blasts of sorcery and hissing swings of their scythes, even as their bittergrub familiars lash and bite their adversaries. ese same weapons are used when the ghting is done to harvest the life essence and memories from the Sylvaneth’s fallen. It is the duty of the Branchwyches to revive their kin with the verdurous harmonies of Ghyran and, if they fall, to plant their lamentiri amidst the soulpod groves to allow Alarielle’s future children to inherit the feelings and experiences within them.""",
          ["Hero", "Wizard", "Infantry"],
          1,
          5,
          6,
          5,
          2,
          [
            Weapon(
              "greenwood_scythe",
              "Greenwood Scythe and Bittergrub",
              "",
              [],
              "melee",
              0,
              3,
              3,
              4,
              1,
              "D3",
              "",
            ),
          ],
          [
            UnitAbility(
              "verdurous_harmony",
              "Your Hero Phase",
              "Verdurous Harmony",
              "The wizard plucks reviving motes of magic from the air and uses them to renew the broken forms of fallen warriors.",
              "On a 7+, you can return 1 slain model to the target unit. If you picked a Tree-Revenants unit, you can return D3 slain models instead of 1.",
              "Pick a visible friendly unit wholly within 18\" of this unit to be the target, then make a casting roll of 2D6.",
              "",
              [],
            ),
          ],
          [
            Enhancement(
              "regrowth",
              "Your Hero Phase",
              "Regrowth",
              "Your general channels an invigorating bloom of magic.",
              "On a 5+, Heal (D6) the target.",
              "Pick a visible friendly unit wholly within 18\" of your general to be the target, then make a casting roll of 2D6.",
              "",
              [],
            ),
            Enhancement(
              "regrowth",
              "Your Hero Phase",
              "Regrowth",
              "Your general channels an invigorating bloom of magic.",
              "On a 5+, Heal (D6) the target.",
              "Pick a visible friendly unit wholly within 18\" of your general to be the target, then make a casting roll of 2D6.",
              "",
              [],
            ),
            Enhancement(
              "regrowth",
              "Your Hero Phase",
              "Regrowth",
              "Your general channels an invigorating bloom of magic.",
              "On a 5+, Heal (D6) the target.",
              "Pick a visible friendly unit wholly within 18\" of your general to be the target, then make a casting roll of 2D6.",
              "",
              [],
            ),
            Enhancement(
              "regrowth",
              "Your Hero Phase",
              "Regrowth",
              "Your general channels an invigorating bloom of magic.",
              "On a 5+, Heal (D6) the target.",
              "Pick a visible friendly unit wholly within 18\" of your general to be the target, then make a casting roll of 2D6.",
              "",
              [],
            ),
          ],
          true,
        ),
      ],
      [
        Battletrait(
          "awaken_the_runes",
          "Once Per Battle Round, Start of Your Turn",
          "Awaken the runes",
          """In battle, a Fyreslayer’s ur-gold runes are awakened, filling them with the blazing power of Grimnir.""",
          """On a 1-5, the rune’s standard eect applies. On a 6, the rune’s enhanced eect applies as well. e eects last until the start of your next turn.""",
          """Pick 1 of the ur-gold runes on the right, then make an activation roll of D6. Each ur- gold rune can only be activated once per battle.""",
          "",
          {},
          [
            Rune(
              name: "Rune of Fury",
              standardEffect:
                  "Add 1 to hit rolls for combat attacks made by friendly units.",
              enhancedEffect:
                  "In addition, add 1 to the Attacks characteristic of your units’ melee weapons.",
            ),
            Rune(
              name: "Rune of searing Heart",
              standardEffect:
                  "Add 1 to the Rend characteristic of your units’ melee weapons.",
              enhancedEffect:
                  "In addition, add 1 to the Damage characteristic of your units’melee weapons.",
            ),
            Rune(
              name: "Rune of fiery determination",
              standardEffect: "Your units have Ward (5+).",
              enhancedEffect:
                  "In addition, add 1 to save rolls for friendly units.",
            ),
            Rune(
              name: "Rune of relentless Zeal",
              standardEffect:
                  "Add 2\" to the Move characteristic of your units.",
              enhancedEffect:
                  "In addition, add 2 to charge rolls for your units.",
            ),
          ],
          [],
        ),
        Battletrait(
          "tides_of_death",
          "In each battle round",
          "Tides of Death",
          """The Idoneth Deepkin destroy their enemies like the relentless tides of a perilous sea, building up their attack to a crashing crescendo and then receding to leave nothing but death in their wake.""",
          """In each battle round, all friendly units have the Tides of Death passive ability that corresponds to the current battle round number, as shown in the table below.""",
          "",
          "",
          {
            "Round": ["Ability"],
            "1": [
              "LOW TIDE",
              """The Idoneth move towards the foe, their appearance eerily refracted and distorted. Effect: Subtract 1 from hit rolls for shooting attacks that target this unit.""",
            ],
            "2": [
              "FLOOD TIDE",
              """The Idoneth attack suddenly, swirling around the foe and trapping the unwary. Effect: is unit can use a Run ability and still use Shoot and/or Charge abilities later in the turn.""",
            ],
            "3": [
              "HIGH TIDE",
              """The Idoneth smash into the foe with the speed and fury of gale-blown waves. Effect: is unit has Strike-first.""",
            ],
            "4": [
              "EBB TIDE",
              """The Idoneth withdraw, leaving the enemy’s dead behind like flotsam on a storm- wracked beach. Effect: is unit can use a Retreat ability and still use Shoot and/or Charge abilities later in the turn.""",
            ],
          },
          [],
          [],
        ),
      ], // battletraits
      [
        RegimentAbility(
          "strike_where_needed",
          "Once Per Battle, Reaction: You declared a Retreat ability",
          "Strike where needed",
          """Though often outnumbered by their foes, the Stormcast Eternals are accustomed to fighting on many fronts and focusing their efforts where they will have the greatest impact.""",
          """Effect: No mortal damage is inflicted on that unit by that RETREAT ability. In addition, that unit can still use CHARGE abilities this turn even though it used a RETREAT ability.""",
          "",
          "The unit using that Retreat ability.",
          [],
        ),
        RegimentAbility(
          "blaze_of_glory",
          "Once Per Battle, Any Combat Phase",
          "Blaze of Glory",
          """As these warriors are struck down, Sigmar’s holy lightning wreaks devastation around them before they are called back to the heavens to be Reforged.""",
          "effect",
          "Pick a friendly unit that is in combat.",
          """Until the end of the phase, each time a model in that unit is slain, make a vengeance roll of D6. On a 4+, inflict 1 mortal damage on an enemy unit in combat with that unit.""",
          [],
        ),
      ], // regimentabilities
    ),
  );

  @override
  State<WikiPage> createState() => _WikiPageState();
}

class _WikiPageState extends State<WikiPage> {
  late List<Faction> factionItems;
  late List<Unit> unitItems;
  late List<Weapon> itemItems;

  @override
  void initState() {
    super.initState();
    factionItems = <Faction>[];
    // For testing purposes, we use the predefined faction items.
    factionItems = widget.factionItemsForTesting;
    unitItems = [];
    for (Faction faction in factionItems) {
      unitItems.addAll(faction.getUnits());
    }
    itemItems = [];
    for (Unit unit in unitItems) {
      itemItems.addAll(unit.getWeapons());
    }
  }

  @override
  Widget build(BuildContext context) {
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
