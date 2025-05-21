import 'player.dart';
import 'gamephase.dart';

class GameState {
  final String gameId;
  final Player host;
  late Player client;
  late GamePhase currentphase;
  late int roundNr;
  late Player currentPlayer;

  GameState({required this.gameId, required this.host});

  setClient(Player client){
    this.client = client;
  }

  initGame(Player beginningPlayer) {
    currentphase.setCurrentPhase(Phase.startOfTurn);
    roundNr = 0;
    currentPlayer = beginningPlayer;
  }
}
