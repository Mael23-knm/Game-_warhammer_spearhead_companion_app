import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:warhammer_spearhead_companion_app/data/gamestaterepository.dart';

import '../../utils/localization.dart';
import '../../routing/routes.dart';
import '../core/ui/titlebar.dart';
import '../core/theme/colors.dart';
import '../../domain/gamestate.dart';
import '../../domain/player.dart';

class WhoBeginsPage extends StatefulWidget {
  WhoBeginsPage(this.gameStateRepository, {super.key});
  GameStateRepository gameStateRepository;

  @override
  State<WhoBeginsPage> createState() => _WhoBeginsPageState();
}

class _WhoBeginsPageState extends State<WhoBeginsPage> {
  int _currentDiceFace = 1;
  Timer? _timer;
  final Random _random = Random();
  Player? _winner; // Gewinner wird hier gespeichert

  void _rollDice(GameState gameState) {
    _timer?.cancel();
    int rollCount = 0;

    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      setState(() {
        _currentDiceFace = _random.nextInt(6) + 1;
      });

      rollCount++;
      if (rollCount >= 10) {
        _timer?.cancel();

        // Nach der Würfelanimation: Gewinner zufällig auswählen
        setState(() {
          _winner =
              _random.nextBool()
                  ? gameState.getHost()
                  : gameState.getClient() ?? Player("", null);
          gameState.currentPlayerUsername =
              _winner?.getUsername(); // Gewinner speichern
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Titlebar(context.loc.who_begins_title),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              buildStyledPlayerSection(
                context,
                widget.gameStateRepository.getGameState(),
              ),
              const SizedBox(height: 40),
              GestureDetector(
                onTap:
                    () => _rollDice(widget.gameStateRepository.getGameState()),
                child: Column(
                  children: [
                    Image.asset(
                      'assets/dice/dice$_currentDiceFace.png',
                      width: 100,
                      height: 100,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Tippe zum Würfeln!',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
              if (_winner != null) ...[
                const SizedBox(height: 40),
                buildWinnerSection(
                  context,
                  _winner!,
                  widget.gameStateRepository,
                ), // Gewinner anzeigen
              ],
            ],
          ),
        ),
      ),
    );
  }
}

Widget buildStyledPlayerSection(BuildContext context, GameState gameState) {
  return Container(
    width: MediaQuery.of(context).size.width * 0.8,
    decoration: BoxDecoration(
      border: Border.all(color: AppColors.highlightBorderColor2, width: 2.0),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      color: AppColors.bgColor1,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(
                Icons.person,
                color: AppColors.highlightBgColor1,
              ),
              title: Text(
                "Host: ${gameState.getHost().getUsername()}",
                style: const TextStyle(color: AppColors.textColor1),
              ),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(
                Icons.person,
                color: AppColors.highlightBgColor1,
              ),
              title: Text(
                "Client: ${gameState.getClient()?.getUsername()}",
                style: const TextStyle(color: AppColors.textColor1),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

GestureDetector getRoutingBtn(BuildContext context, String gameId) {
  // TODO change to always route to phaseScreen when finished
  bool phasePageReady = false;
  String routeName = (phasePageReady) ? "phaseScreen" : "ingameFactionScreen";

  return GestureDetector(
    onTap: () {
      GoRouter.of(
        context,
      ).pushNamed(routeName, pathParameters: {'gameId': gameId});
    },
    child: Card(
      child: Padding(
        padding: EdgeInsets.all(10),
        child: Text(context.loc.start_game),
      ),
    ),
  );
}

Widget buildWinnerSection(
  BuildContext context,
  Player winner,
  GameStateRepository gsRepo,
) {
  return Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    elevation: 4,
    color: AppColors.bgColor1,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(
                Icons.emoji_events,
                color: AppColors.highlightBgColor1,
              ), // Gewinner-Icon
              title: Text(
                " ${winner.getUsername()} beginnt!",
                style: const TextStyle(color: AppColors.textColor1),
              ),
            ),
          ),
        ),
        getRoutingBtn(context, gsRepo.getGameState().getGameId()),
      ],
    ),
  );
}
