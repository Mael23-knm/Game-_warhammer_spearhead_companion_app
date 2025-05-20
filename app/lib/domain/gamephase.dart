import 'dart:ffi';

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
}
