import 'dart:ffi';
import 'player.dart';
import 'gamephase.dart';

class GameState {
  final String gameId;
  final Player host;
  final Player client;
  late GamePhase currentphase;
  late int roundNr;
  late Player currentPlayer;

  GameState({required this.gameId, required this.host, required this.client});

  initGame(Player beginningPlayer) {
    currentphase.setCurrentPhase(Phase.startOfTurn);
    roundNr = 0;
    currentPlayer = beginningPlayer;
  }
}
