import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/theme/colors.dart';
import 'package:flutter/services.dart'; // Für Clipboard

import '../../utils/localization.dart';
import '../../routing/routes.dart';
import '../core/ui/titlebar.dart';
import '../../domain/gamestate.dart';
import '../../domain/player.dart';

class GameLobbyPage extends StatelessWidget {
  const GameLobbyPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Beispielwerte für gameId und players
    final gameState = GameState(
      gameId: "QWERTY69",
      host: Player(userName: "Host/Player 1"),
    );
    gameState.setClient(Player(userName: "Player 2"));

    // Beispiel-Fraktionsdaten
    final List<Map<String, String>> factionItems = List.generate(
      20,
      (index) => {'image': 'assets/test/testfaction.jpg', 'label': 'Faction A'},
    );

    return Scaffold(
      appBar: Titlebar(context.loc.game_lobby_title),
      body: Column(
        children: [
          buildGameLobbySection(context, gameState),
          Titlebar(context.loc.faction_selection_title),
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
                  style: const TextStyle(color: AppColors.textColor1), // Textfarbe
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.copy, color: AppColors.textColor1), // Icon-Farbe
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: gameState.gameId)); // Kopiert die GameID
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("GameID kopiert!")), // Feedback für den Nutzer
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.person, color: AppColors.highlightBgColor1), // Icon-Farbe
              title: Text(
                "Host: ${gameState.host.userName}",
                style: const TextStyle(color: AppColors.textColor1), // Textfarbe
              ),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.person, color: AppColors.highlightBgColor1), // Icon-Farbe
              title: Text(
                "Client: ${gameState.client.userName}",
                style: const TextStyle(color: AppColors.textColor1), // Textfarbe
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget _buildFactionGrid(List<Map<String, String>> items) {
  return GridView.count(
    physics: const NeverScrollableScrollPhysics(),
    shrinkWrap: true,
    crossAxisCount: 4,
    mainAxisSpacing: 10,
    crossAxisSpacing: 10,
    childAspectRatio: 0.65,
    children: items.map((item) {
      return Column(
        children: [
          Expanded(
            child: Image.asset(
              item['image']!,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) =>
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
  );
}