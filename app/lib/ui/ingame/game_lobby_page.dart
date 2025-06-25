import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:warhammer_spearhead_companion_app/data/factionrepository.dart';
import 'package:warhammer_spearhead_companion_app/data/gamestaterepository.dart';
import 'package:warhammer_spearhead_companion_app/data/localplayerprovider.dart';
import 'package:warhammer_spearhead_companion_app/domain/faction.dart';
import 'package:warhammer_spearhead_companion_app/domain/player.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/theme/colors.dart';
import 'package:flutter/services.dart'; // Für Clipboard
import 'package:warhammer_spearhead_companion_app/ui/core/ui/entityselector.dart';

import '../../utils/localization.dart';
import '../core/ui/titlebar.dart';
import '../../domain/gamestate.dart';

class GameLobbyPage extends StatefulWidget {
  final GameStateRepository gameStateRepository;

  const GameLobbyPage(this.gameStateRepository, {super.key});

  @override
  State<GameLobbyPage> createState() => _GameLobbyPageState();
}

class _GameLobbyPageState extends State<GameLobbyPage> {
  Faction? _selectedFaction;

  @override
  Widget build(BuildContext context) {
    final factions = Provider.of<FactionRepository>(context).getAllFactions();
    final gameState = widget.gameStateRepository.getGameState();

    return Scaffold(
      appBar: Titlebar(context.loc.game_lobby_title),
      body: Column(
        children: [
          buildGameLobbySection(context, gameState),
          Container(
            alignment: Alignment.center,
            width: double.infinity,
            color: AppColors.highlightBgColor1,
            padding: const EdgeInsets.all(5),
            child: Text(
              context.loc.faction_selection_title,
              style: Theme.of(context).textTheme.titleSmall,
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: EntitySelector(
              title: "Factions",
              items: factions,
              onSelected: (selected) {
                setState(() {
                  _selectedFaction = selected as Faction;
                });
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: ElevatedButton(
              onPressed:
                  _selectedFaction == null
                      ? null
                      : () {
                        widget.gameStateRepository.setFactionForUser(
                          _selectedFaction!,
                          context,
                        );
                        GoRouter.of(context).goNamed(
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
