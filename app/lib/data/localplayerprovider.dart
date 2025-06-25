import 'package:warhammer_spearhead_companion_app/domain/player.dart';

class LocalPlayerProvider {
  Player? _localPlayer;

  Player? getLocalPlayer() => _localPlayer;

  void setLocalPlayer(Player player) {
    _localPlayer = player;
  }
}
