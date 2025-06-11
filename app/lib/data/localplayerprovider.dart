import 'package:flutter/material.dart';
import 'package:warhammer_spearhead_companion_app/domain/player.dart';

class LocalPlayerProvider extends ChangeNotifier {
  Player? _localPlayer;

  Player? get localPlayer => _localPlayer;

  void setLocalPlayer(Player player) {
    _localPlayer = player;
  }
}