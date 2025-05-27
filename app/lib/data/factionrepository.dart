import 'package:warhammer_spearhead_companion_app/domain/faction.dart';

class FactionRepository {
  final List<Faction> _factions;

  FactionRepository({required List<Faction> initialFactions})
    : _factions = initialFactions;

  List<Faction> getAllFactions() => _factions;

  Faction getFactionByKey(String key) {
    return _factions.firstWhere((f) => f.getKey() == key);
  }

  void addFaction(Faction faction) {
    _factions.add(faction);
  }

  // TODO add additional functionality
}
