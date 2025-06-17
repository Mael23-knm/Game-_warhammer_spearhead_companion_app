import 'package:warhammer_spearhead_companion_app/domain/gamephase.dart';
import 'package:warhammer_spearhead_companion_app/domain/gamestate.dart';
import 'package:warhammer_spearhead_companion_app/domain/player.dart';

GameState gameStateTest = GameState(
  "GameId69",
  Player("username1", null),
  Player("username2", null),
  GamePhase.fromPhase(Phase.heroPhase),
  1,
  "username1",
);
