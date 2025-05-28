import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:warhammer_spearhead_companion_app/data/factionrepository.dart';
import 'package:warhammer_spearhead_companion_app/data/gamestaterepository.dart';
import 'package:warhammer_spearhead_companion_app/domain/entity_base.dart';
import 'package:warhammer_spearhead_companion_app/domain/faction.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/theme/colors.dart';
import 'package:flutter/services.dart'; // Für Clipboard

import '../../utils/localization.dart';
import '../../routing/routes.dart';
import '../core/ui/titlebar.dart';
import '../../domain/gamestate.dart';
import '../../domain/player.dart';

class GameLobbyPage extends StatelessWidget {
  GameStateRepository gameStateRepository;

  GameLobbyPage(this.gameStateRepository, {super.key});

  @override
  Widget build(BuildContext context) {
    // Beispielwerte für gameId und players

    // Beispiel-Fraktionsdaten
    List<Faction> factionItems =
        Provider.of<FactionRepository>(context).getAllFactions();
    GameState gameState = gameStateRepository.getGameState();
    return Scaffold(
      appBar: Titlebar(context.loc.game_lobby_title),
      body: Column(
        children: [
          buildGameLobbySection(context, gameState),
          Container(
            alignment: Alignment.center,
            width: double.infinity,
            color: AppColors.highlightBgColor1,
            padding: EdgeInsets.all(5),
            child: Text(
              style: Theme.of(context).textTheme.titleSmall,
              context.loc.faction_selection_title,
              textAlign: TextAlign.center,
            ),
          ),

          // Faction-Auswahl unter der letzten Titlebar
          Expanded(
            child: _buildExpansionTile("Factions", factionItems, context),
          ),

          Padding(
            padding: EdgeInsets.all(8),
            child: ElevatedButton(
              onPressed: () {
                GoRouter.of(context).pushNamed(
                  'whoBeginsScreen',
                  pathParameters: {'gameId': gameState.getGameId()},
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
              ),
              child: const Text("Start Game", style: TextStyle(fontSize: 18)),
            ),
          ),
        ],
      ),
    );
  }
}

Widget buildGameLobbySection(BuildContext context, GameState gameState) {
  return Container(
    decoration: BoxDecoration(
      border: Border.all(
        color: AppColors.highlightBorderColor2, // Blauer Rand
        width: 2.0, // Breite des Rands
      ),
      borderRadius: BorderRadius.circular(12), // Abgerundete Ecken
    ),
    child: Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      color: AppColors.bgColor1, // Hintergrundfarbe des Cards
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Text(
                  "GameID: ",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.textColor1, // Textfarbe
                  ),
                ),
                Text(
                  gameState.gameId,
                  style: const TextStyle(
                    color: AppColors.textColor1,
                  ), // Textfarbe
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(
                    Icons.copy,
                    color: AppColors.textColor1,
                  ), // Icon-Farbe
                  onPressed: () {
                    Clipboard.setData(
                      ClipboardData(text: gameState.gameId),
                    ); // Kopiert die GameID
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("GameID kopiert!"),
                      ), // Feedback für den Nutzer
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(
                Icons.person,
                color: AppColors.highlightBgColor1,
              ), // Icon-Farbe
              title: Text(
                "Host: ${gameState.host.getUsername()}",
                style: const TextStyle(
                  color: AppColors.textColor1,
                ), // Textfarbe
              ),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(
                Icons.person,
                color: AppColors.highlightBgColor1,
              ), // Icon-Farbe
              title: Text(
                "Client: ${gameState.getClient()?.getUsername()}",
                style: const TextStyle(
                  color: AppColors.textColor1,
                ), // Textfarbe
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget _buildFactionGrid(List<Faction> factionItems) {
  return ExpansionTile(
    iconColor: AppColors.textColor1,
    collapsedIconColor: AppColors.textColor1,
    title: Text("Factions", style: TextStyle(fontWeight: FontWeight.bold)),
    children: [
      GridView.count(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        crossAxisCount: 4,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.65,
        children:
            factionItems.map((item) {
              return Column(
                children: [
                  Expanded(
                    child: Image.asset(
                      item.getImagePath(),
                      fit: BoxFit.contain,
                      errorBuilder:
                          (context, error, stackTrace) =>
                              const Icon(Icons.broken_image),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.getTitle(),
                    style: const TextStyle(fontSize: 12),
                    textAlign: TextAlign.center,
                  ),
                ],
              );
            }).toList(),
      ),
    ],
  );
}

Widget _buildExpansionTile(
  String title,
  List<EntityBase> items,
  BuildContext context,
) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4),
    child: Container(
      decoration: BoxDecoration(
        color: AppColors.appBgColor1,
        border: Border.all(color: Colors.blue.shade900, width: 1.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Scrollbar(
        thumbVisibility: true,
        child: SingleChildScrollView(
          physics: ClampingScrollPhysics(),
          child: ExpansionTile(
            iconColor: AppColors.textColor1,
            collapsedIconColor: AppColors.textColor1,
            title: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            children: [
              Padding(
                padding: EdgeInsets.all(5),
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
      ),
    ),
  );
}
