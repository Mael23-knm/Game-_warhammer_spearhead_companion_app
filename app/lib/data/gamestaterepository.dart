import 'package:warhammer_spearhead_companion_app/domain/gamestate.dart';
import 'package:warhammer_spearhead_companion_app/domain/player.dart';

class GameStateRepository {
  final GameState _gameState;

  GameStateRepository({required GameState initialGameState})
    : _gameState = initialGameState;

  GameState getGameState() {
    return _gameState;
  }

  Player? getCurrentPlayer(){
    return findPlayerByUsername(_gameState.currentPlayerUsername);
  }

  Player? findPlayerByUsername(String? username){
    List<Player?> players = [];
    players.add(_gameState.getHost());
    players.add(_gameState.getClient());
    for (var player in players) {
    if (player != null && player.getUsername() == username) {
      return player;
    }
  }

  return null;
  }
}
