import 'package:warhammer_spearhead_companion_app/domain/gamestate.dart';
import 'package:warhammer_spearhead_companion_app/domain/ingameunit.dart';
import 'package:warhammer_spearhead_companion_app/domain/player.dart';

class GameStateRepository {
  final GameState _gameState;

  GameStateRepository({required GameState initialGameState})
    : _gameState = initialGameState;

  GameState getGameState() {
    return _gameState;
  }

  Player? getCurrentPlayer() {
    return findPlayerByUsername(_gameState.currentPlayerUsername);
  }

  Player? findPlayerByUsername(String? username) {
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

  void decreaseHealth(Player player, String unitKey) {
    Player? localplayer = findPlayerByUsername(player.getUsername());

    localplayer?.getChosenFaction()?.getUnits().forEach((ingameUnit) {
      if (ingameUnit.getKey() == unitKey) {
        ingameUnit.decreaseHealth(1);
      }
    });
  }

  void increaseHealth(Player player, String unitKey) {
    Player? localplayer = findPlayerByUsername(player.getUsername());

    localplayer?.getChosenFaction()?.getUnits().forEach((ingameUnit) {
      if (ingameUnit.getKey() == unitKey) {
        ingameUnit.increaseHealth(1);
      }
    });
  }

  void decreaseMovement(Player player, String unitKey) {
    Player? localplayer = findPlayerByUsername(player.getUsername());

    localplayer?.getChosenFaction()?.getUnits().forEach((ingameUnit) {
      if (ingameUnit.getKey() == unitKey) {
        ingameUnit.decreaseMove(0.1);
      }
    });
  }

  void increaseMovement(Player player, String unitKey) {
    Player? localplayer = findPlayerByUsername(player.getUsername());

    localplayer?.getChosenFaction()?.getUnits().forEach((ingameUnit) {
      if (ingameUnit.getKey() == unitKey) {
        ingameUnit.increaseMove(0.1);
      }
    });
  }
}
