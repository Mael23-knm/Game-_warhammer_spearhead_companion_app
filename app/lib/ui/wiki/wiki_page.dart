import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:warhammer_spearhead_companion_app/domain/battletrait.dart';
import 'package:warhammer_spearhead_companion_app/domain/regimentability.dart';

import '../../utils/localization.dart';

import '../core/ui/titlebar.dart';
import '../../domain/faction.dart';

class WikiPage extends StatefulWidget {
  const WikiPage({super.key});

  @override
  State<WikiPage> createState() => _WikiPageState();
}

class _WikiPageState extends State<WikiPage> {
  final List<Faction> factionItems = List.generate(
    20,
    (index) => Faction(
      index,
      'Faction $index',
      {
        "en": "FactionDescription Faction $index",
        "de": "Fraktionsbeschreibung Fraktion $index",
      },
      'assets/test/testfaction.jpg',
      [], // units
      [
        Battletrait(
          "Once Per Battle Round, Start of Your Turn",
          "Awaken the runes",
          {
            "en":
                """In battle, a Fyreslayer’s ur-gold runes are awakened, filling 
                them with the blazing power of Grimnir.""",
            "de":
                """Im Kampf werden die Runen eines Fyreslayers erweckt und mit 
                der lodernden Kraft von Grimnir erfüllt.""",
          },
          """On a 1-5, the rune’s standard eect applies. On a 6, the rune’s 
          enhanced eect applies as well. e eects last until the start of your next turn.""",
          """Pick 1 of the ur-gold runes on the right, then make an activation 
          roll of D6. Each ur- gold rune can only be activated once per battle.""",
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
        ),
        Battletrait(
          "In each battle round",
          "Tides of Death",
          {
            "en":
                """The Idoneth Deepkin destroy their enemies like the relentless 
                tides of a perilous sea, building up their attack to a crashing 
                crescendo and then receding to leave nothing but death in their wake.""",
            "de":
                """Die Idoneth Deepkin vernichten ihre Feinde wie die unerbittlichen 
                Gezeiten eines gefährlichen Meeres. Sie steigern ihren Angriff zu einem 
                krachenden Crescendo und ziehen sich dann zurück, um nichts als Tod zu hinterlassen.""",
          },
          """In each battle round, all friendly units have the Tides of Death passive 
          ability that corresponds to the current battle round number, as shown in the table below.""",
          "",
          "",
          {
            "Round": "Ability",
            "1":
                """LOW TIDE: The Idoneth move towards the foe, their appearance 
                eerily refracted and distorted. Effect: Subtract 1 from hit rolls for 
                shooting attacks that target this unit.""",
            "2":
                """FLOOD TIDE: The Idoneth attack suddenly, swirling around the foe 
                and trapping the unwary. Effect: is unit can use a Run ability and still 
                use Shoot and/or Charge abilities later in the turn.""",
            "3":
                """HIGH TIDE: The Idoneth smash into the foe with the speed and 
                fury of gale-blown waves. Effect: is unit has Strike-first.""",
            "4":
                """EBB TIDE: The Idoneth withdraw, leaving the enemy’s dead behind 
                like flotsam on a storm- wracked beach. Effect: is unit can use a Retreat 
                ability and still use Shoot and/or Charge abilities later in the turn.""",
          },
          [],
        ),
      ], // battletraits
      [
        RegimentAbility(
          "Once Per Battle, Reaction: You declared a Retreat ability",
          "Strike where needed",
          {
            "en": """Though often outnumbered by their foes, the Stormcast 
            Eternals are accustomed to fighting on many fronts and focusing 
            their efforts where they will have the greatest impact.""",
            "de": """Obwohl sie ihren Feinden zahlenmäßig oft unterlegen sind, 
            sind die Stormcast Eternals es gewohnt, an vielen Fronten zu kämpfen 
            und ihre Bemühungen dort zu konzentrieren, wo sie die größte Wirkung 
            erzielen.""",
          },
          """Effect: No mortal damage is inflicted on that unit by that RETREAT ability. 
              In addition, that unit can still use CHARGE abilities this turn even though it used a
              RETREAT ability.""",
          "",
          "The unit using that Retreat ability.",
        ),
        RegimentAbility(
          "Once Per Battle, Any Combat Phase",
          "Blaze of Glory",
          {
            "en": """As these warriors are struck down, Sigmar’s holy lightning 
            wreaks devastation around them before they are called back to the 
            heavens to be Reforged.""",
            "de": """Als diese Krieger niedergestreckt werden, richtet Sigmars 
            heiliger Blitz Verwüstung um sie herum an, bevor sie zur Neuschmiede 
            in den Himmel zurückgerufen werden.""",
          },
          "effect",
          "Pick a friendly unit that is in combat.",
          """Until the end of the phase, each time a model in that unit is slain, 
          make a vengeance roll of D6. On a 4+, inflict 1 mortal damage on an 
          enemy unit in combat with that unit.""",
        ),
      ], // regimentabilities
    ),
  );

  final List<Map<String, String>> unitItems = [
    {'image': 'assets/test/testunit.jpg', 'label': 'Arkanaut Company'},
    {'image': 'assets/test/testunit2.jpg', 'label': 'Berserkers'},
    {'image': 'assets/test/testunit3.jpg', 'label': 'Liberators'},
  ];

  final List<Map<String, String>> itemItems = [
    {'image': 'assets/test/testitem.jpg', 'label': 'Hullbreaker Armor'},
    {'image': 'assets/test/testitem.jpg', 'label': 'Sword of power'},
  ];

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
          _buildExpansionTileFaction("Factions", factionItems),
          _buildExpansionTile("Units", unitItems),
          _buildExpansionTile("Items", itemItems),
        ],
      ),
    );
  }

  Widget _buildExpansionTile(String title, List<Map<String, String>> items) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[200],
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
              child: GridView.count(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                crossAxisCount: 4,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.65,
                children:
                    items.map((item) {
                      return Column(
                        children: [
                          Expanded(
                            child: Image.asset(
                              item['image']!,
                              fit: BoxFit.contain,
                              errorBuilder:
                                  (context, error, stackTrace) =>
                                      const Icon(Icons.broken_image),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item['label']!,
                            style: const TextStyle(fontSize: 12),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      );
                    }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpansionTileFaction(String title, List<Faction> items) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[200],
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
              child: GridView.count(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                crossAxisCount: 4,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.65,
                children:
                    items.map((item) {
                      return GestureDetector(
                        onTap: () {
                          GoRouter.of(context).pushNamed(
                            'factionDetail',
                            pathParameters: {
                              'factionId': item.getId().toString(),
                            },
                            extra: item.toJson(),
                          );
                        },
                        child: Column(
                          children: [
                            Expanded(
                              child: Image.asset(
                                item.getIconPath(),
                                fit: BoxFit.contain,
                                errorBuilder:
                                    (context, error, stackTrace) =>
                                        const Icon(Icons.broken_image),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item.getName(),
                              style: const TextStyle(fontSize: 12),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      );
                    }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
