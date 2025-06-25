import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:warhammer_spearhead_companion_app/data/factionrepository.dart';
import 'package:warhammer_spearhead_companion_app/data/gamestaterepository.dart';
import 'package:warhammer_spearhead_companion_app/data/localplayerprovider.dart';
import 'package:warhammer_spearhead_companion_app/domain/faction.dart';
import 'package:warhammer_spearhead_companion_app/domain/ingamefaction.dart';
import 'package:warhammer_spearhead_companion_app/domain/player.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/cardcaroussel.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/expandable_text.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/ingamebottomnav.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/titlebar.dart';

import '../../utils/localization.dart';
import '../../routing/routes.dart';

class IngameFactionPage extends StatelessWidget {
  GameStateRepository gameStateRepository;
  int zIndex = 0;
  final bool opponentview;

  IngameFactionPage(this.gameStateRepository, this.opponentview, {super.key});

  @override
  Widget build(BuildContext context) {
    LocalPlayerProvider localPlayerProvider = Provider.of<LocalPlayerProvider>(
      context,
    );
    Player? localPlayer = localPlayerProvider.getLocalPlayer();
    Player? player =
        opponentview
            ? gameStateRepository.findOpponent(localPlayer?.getUsername())
            : gameStateRepository.findLocalPlayer(context);
    IngameFaction? factionObj = player?.getChosenFaction();
    return getPageScaffold(context, factionObj);
  }

  Scaffold getPageScaffold(BuildContext context, IngameFaction? factionObj) {
    return Scaffold(
      appBar: Titlebar(factionObj!.getTitle(), true, factionObj.getImagePath()),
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
              getPageArgs: {"opponentview": opponentview},
            ),
          ],
        ),
      ),
      bottomNavigationBar: IngameButtomNav(opponentview),
    );
  }
}
