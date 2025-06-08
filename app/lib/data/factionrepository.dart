import 'package:warhammer_spearhead_companion_app/domain/faction.dart';
import 'package:warhammer_spearhead_companion_app/utils/json_loader.dart';

class FactionRepository {
  final List<Faction> _factions;

  FactionRepository({required List<Faction> initialFactions})
    : _factions = initialFactions;

  static Future<FactionRepository> fromJson({
    String jsonPath = "data/factions_template_strict.json",
  }) async {
    final factions = await loadFactionsListFromJson(jsonPath);
    return FactionRepository(initialFactions: factions);
  }

  List<Faction> getAllFactions() => _factions;

  Faction getFactionByKey(String key) {
    return _factions.firstWhere((f) => f.getKey() == key);
  }

  void addFaction(Faction faction) {
    _factions.add(faction);
  }

  // TODO add additional functionality
}
