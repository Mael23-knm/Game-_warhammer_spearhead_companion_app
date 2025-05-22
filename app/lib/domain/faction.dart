import 'regimentability.dart';
import 'unit.dart';
import 'battletrait.dart';

class Faction {
  final int factionId;
  final String factionName;

  // key to the faction description in l10n files
  final String factionDescriptionKey;
  final List<RegimentAbility> regimentabilities;
  final List<Battletrait> battletraits;
  final List<Unit> units;
  final String factionIconPath;

  Faction(
    this.factionId,
    this.factionName,
    this.factionDescriptionKey,
    this.factionIconPath,
    this.units,
    this.battletraits,
    this.regimentabilities,
  );


  int getId() => factionId;
  String getName() => factionName;
  String getDescriptionKey() => factionDescriptionKey;
  String getIconPath() => factionIconPath;
  List<Unit> getUnits() => units;
  List<Battletrait> getBattletraits() => battletraits;
  List<RegimentAbility> getRegimentAbilities() => regimentabilities;

  factory Faction.fromJson(Map<String, dynamic> json) {
    return Faction(
      json['factionId'] as int,
      json['factionName'] as String,
      json['factionDescriptionKey'] as String,
      json['factionIconPath'] as String,
      (json['units'] as List<dynamic>)
          .map((e) => Unit.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['battletraits'] as List<dynamic>)
          .map((e) => Battletrait.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['regimentabilities'] as List<dynamic>)
          .map((e) => RegimentAbility.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  // toJson
  Map<String, dynamic> toJson() {
    return {
      'factionId': factionId,
      'factionName': factionName,
      'factionDescriptionKey': factionDescriptionKey,
      'factionIconPath': factionIconPath,
      'units': units.map((u) => u.toJson()).toList(),
      'battletraits': battletraits.map((b) => b.toJson()).toList(),
      'regimentabilities': regimentabilities.map((r) => r.toJson()).toList(),
    };
  }
}
