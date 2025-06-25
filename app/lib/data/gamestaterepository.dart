import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:warhammer_spearhead_companion_app/data/factionrepository.dart';
import 'package:warhammer_spearhead_companion_app/data/localplayerprovider.dart';
import 'package:warhammer_spearhead_companion_app/domain/faction.dart';
import 'package:warhammer_spearhead_companion_app/domain/gamestate.dart';
import 'package:warhammer_spearhead_companion_app/domain/ingamefaction.dart';
import 'package:warhammer_spearhead_companion_app/domain/ingameunit.dart';
import 'package:warhammer_spearhead_companion_app/domain/player.dart';

class GameStateRepository extends ChangeNotifier {
  final GameState _gameState;

  GameStateRepository({required GameState initialGameState})
    : _gameState = initialGameState;

  GameState getGameState() {
    return _gameState;
  }

  Player? getCurrentPlayer() {
    return findPlayerByUsername(_gameState.currentPlayerUsername);
  }

  Player? findLocalPlayer(BuildContext context) {
    LocalPlayerProvider localPlayerProvider = Provider.of<LocalPlayerProvider>(
      context,
      listen: false,
    );
    Player? localPlayer = localPlayerProvider.getLocalPlayer();
    String username = localPlayer!.getUsername();

    return findPlayerByUsername(username);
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

  Player? findOpponent(String? localPlayerUsername) {
    if (_gameState.getClient()?.getUsername() != localPlayerUsername) {
      return _gameState.getClient();
    } else {
      return _gameState.getHost();
    }
  }

  void decreaseHealth(Player player, String unitKey) {
    IngameFaction? ingameFaction = player.getChosenFaction();
    List<IngameUnit> ingameUnits = ingameFaction!.getUnits();
    for (IngameUnit unit in ingameUnits) {
      if (unit.getKey() == unitKey) {
        unit.decreaseHealth(1);
        break;
      }
    }
    notifyListeners();
  }

  void increaseHealth(Player player, String unitKey) {
    player.getChosenFaction()?.getUnits().forEach((ingameUnit) {
      if (ingameUnit.getKey() == unitKey) {
        ingameUnit.increaseHealth(1);
      }
    });
    notifyListeners();
  }

  void decreaseMovement(Player player, String unitKey) {
    player.getChosenFaction()?.getUnits().forEach((ingameUnit) {
      if (ingameUnit.getKey() == unitKey) {
        ingameUnit.decreaseMove(0.1);
      }
    });
    notifyListeners();
  }

  void increaseMovement(Player player, String unitKey) {
    player.getChosenFaction()?.getUnits().forEach((ingameUnit) {
      if (ingameUnit.getKey() == unitKey) {
        ingameUnit.increaseMove(0.1);
      }
    });
    notifyListeners();
  }

  void setFactionForUser(Faction faction, BuildContext context) {
    Player? player = findLocalPlayer(context);
    player?.setChosenFaction(faction);

    // TODO remove for Prod
    // for debugging / mockup purposes set random faction for opponent
    Player? opponent = findOpponent(player?.getUsername());
    Faction randomOpponentFaction =
        Provider.of<FactionRepository>(
          context,
          listen: false,
        ).getRandomFaction();
    opponent?.setChosenFaction(randomOpponentFaction);
  }
}
