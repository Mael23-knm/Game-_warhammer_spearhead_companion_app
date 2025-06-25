// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';
import 'package:warhammer_spearhead_companion_app/data/gamestaterepository.dart';
import 'package:warhammer_spearhead_companion_app/domain/gamestate.dart';

import '../../utils/localization.dart';
import '../core/ui/titlebar.dart';
import '../../data/localplayerprovider.dart';
import '../../domain/player.dart';

class JoinPage extends StatefulWidget {
  JoinPage(this.gameStateRepository, {super.key});
  GameStateRepository gameStateRepository;

  @override
  State<JoinPage> createState() => _JoinPageState();
}

class _JoinPageState extends State<JoinPage> {
  final TextEditingController _gameIdController = TextEditingController();
  bool _hasScanned = false;

  void _onQRCodeScanned(BarcodeCapture capture) {
    if (_hasScanned) return; // Verhindere mehrfaches Auslösen

    final Barcode? barcode =
        capture.barcodes.isNotEmpty ? capture.barcodes.first : null;
    final String? code = barcode?.rawValue;
    if (code != null && code.isNotEmpty) {
      setState(() {
        _gameIdController.text = code;
        _hasScanned = true;
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('QR Code gescannt: $code')));
    }
  }

  @override
  void dispose() {
    _gameIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localPlayerProvider = Provider.of<LocalPlayerProvider>(context);
    Player clientPlayer = Player("ClientPlayer", null);
    localPlayerProvider.setLocalPlayer(clientPlayer);

    GameState gameState =
        Provider.of<GameStateRepository>(context).getGameState();
    gameState.setClient(clientPlayer);
    
    return Scaffold(
      appBar: Titlebar(context.loc.join_title),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.amber, width: 3),
                ),
                child: MobileScanner(
                  onDetect: _onQRCodeScanned,
                  controller: MobileScannerController(
                    detectionSpeed: DetectionSpeed.noDuplicates,
                    facing: CameraFacing.back,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Text("GameID"),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _gameIdController,
                    decoration: InputDecoration(
                      hintText: "ID",
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.copy),
                        onPressed: () {
                          final id = _gameIdController.text;
                          if (id.isNotEmpty) {
                            Clipboard.setData(ClipboardData(text: id));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("GameID copied to clipboard"),
                              ),
                            );
                          }
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple[900],
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () {
                  final id = _gameIdController.text;

                  // TODO remove id not empty check
                  //if (id.isNotEmpty) {
                  // Navigation oder Beitrittslogik hier
                  print("Joining game with ID: $id");

                  GoRouter.of(context).pushNamed(
                    'gameLobby',
                    pathParameters: {'gameId': gameState.getGameId()},
                  );

                  // Beispiel: GoRouter.of(context).go('/game/$id');
                  //}
                },
                child: const Text("Join Game", style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
