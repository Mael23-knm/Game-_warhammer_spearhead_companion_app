import 'package:warhammer_spearhead_companion_app/domain/faction.dart';
import 'package:warhammer_spearhead_companion_app/utils/json_loader.dart';
import "dart:math";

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

  Faction getRandomFaction() {
    final random = Random();
    int next(int min, int max) => min + random.nextInt(max - min);
    return _factions[next(0, _factions.length)];
  }

  void addFaction(Faction faction) {
    _factions.add(faction);
  }

  // TODO add additional functionality
}
