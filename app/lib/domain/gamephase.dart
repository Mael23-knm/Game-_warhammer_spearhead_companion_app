import 'dart:convert';
import 'dart:io';

enum Phase {
  startOfTurn,
  heroPhase,
  movementPhase,
  shootingPhase,
  chargePhase,
  combatPhase,
  endOfTurn,
}

class GamePhase {
  Phase _currentPhase = Phase.startOfTurn;

  setCurrentPhase(Phase phase) {
    _currentPhase = phase;
  }

  getCurrentPhase() {
    return _currentPhase;
  }

  advancePhase() {
    _currentPhase = Phase.values[_currentPhase.index + 1];
  }

  GamePhase();

  GamePhase.fromPhase(this._currentPhase);

  factory GamePhase.fromJson(String newPhaseStr) {
    for(Phase phase in Phase.values){
      if(phase.toString() == newPhaseStr){
        return GamePhase.fromPhase(phase);
      }
    }
    throw Exception('Gamephase not found.'); 
  }

  String toJson() {
    return jsonEncode(getCurrentPhase().toString());
  }

}
