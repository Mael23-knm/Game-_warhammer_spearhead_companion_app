// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:warhammer_spearhead_companion_app/data/gamestaterepository.dart';
import 'package:warhammer_spearhead_companion_app/domain/gamestate.dart';
import 'package:warhammer_spearhead_companion_app/domain/player.dart';
import '../../utils/localization.dart';
import '../../ui/core/ui/titlebar.dart';
import '../../data/localplayerprovider.dart';

class CreatePage extends StatefulWidget {
  CreatePage(this.gamestateRepository, {super.key});
  GameStateRepository gamestateRepository;
  @override
  State<CreatePage> createState() => _CreatePageState();
}

class _CreatePageState extends State<CreatePage> {
  final TextEditingController _gameIdController = TextEditingController(
    text: "QWERTY69",
  );

  @override
  void dispose() {
    _gameIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    GameState gameState = widget.gamestateRepository.getGameState();
    _gameIdController.text = gameState.getGameId();

    final localPlayerProvider = Provider.of<LocalPlayerProvider>(context);
    Player hostPlayer = Player("HostPlayer", null);
    localPlayerProvider.setLocalPlayer(hostPlayer);
    gameState.setHost(hostPlayer);

    return Scaffold(
      appBar: Titlebar(context.loc.create_title),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 2),
              ),
              padding: const EdgeInsets.all(10),
              child: Image.asset(
                'logo/Qrcode.png', // Platzhalter-Bild
                width: 200,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            Card(
              color: Colors.white,
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _gameIdController,
                            decoration: const InputDecoration(
                              labelText: "GameID",
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.copy),
                          onPressed: () {
                            Clipboard.setData(
                              ClipboardData(text: _gameIdController.text),
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("GameID copied to clipboard"),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.person, color: Colors.blue),
                    title: Text(
                      "Host: ${localPlayerProvider.getLocalPlayer()?.getUsername()}",
                    ),
                    trailing: Icon(Icons.shield),
                  ),
                  ListTile(
                    leading: Icon(Icons.person, color: Colors.blue),
                    title: Text(
                      "Client: ${gameState.getClient()?.getUsername()}",
                    ),
                    trailing: Icon(Icons.shield),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // Start game logic

                GoRouter.of(context).pushNamed(
                  'gameLobby',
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
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
