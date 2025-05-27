import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:warhammer_spearhead_companion_app/data/factionrepository.dart';
import 'package:warhammer_spearhead_companion_app/data/gamestaterepository.dart';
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
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: _buildFactionGrid(factionItems),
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
  return GridView.count(
    physics: ClampingScrollPhysics(),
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
  );
}
