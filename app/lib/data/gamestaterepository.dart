import 'package:warhammer_spearhead_companion_app/domain/gamestate.dart';

class GameStateRepository {
  final GameState _gameState;

  GameStateRepository({required GameState initialGameState})
    : _gameState = initialGameState;

  GameState getGameState() {
    return _gameState;
  }

  // TODO add additional functionality
}
