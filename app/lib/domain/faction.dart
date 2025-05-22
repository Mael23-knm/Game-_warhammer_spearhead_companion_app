import 'regimentability.dart';
import 'unit.dart';
import 'battletrait.dart';

class Faction {
  final int factionId;
  final String factionName;

  // key to the faction description in l10n files
  final Map<String, String> factionDescriptions;
  final List<RegimentAbility> regimentabilities;
  final List<Battletrait> battletraits;
  final List<Unit> units;
  final String factionIconPath;

  Faction(
    this.factionId,
    this.factionName,
    this.factionDescriptions,
    this.factionIconPath,
    this.units,
    this.battletraits,
    this.regimentabilities,
  );

  int getId() => factionId;
  String getName() => factionName;
  String getDescription(String languageCode) {
    String? description = factionDescriptions[languageCode];
    return (description != null) ? description : "no description available";
  }

  String getIconPath() => factionIconPath;
  List<Unit> getUnits() => units;
  List<Battletrait> getBattletraits() => battletraits;
  List<RegimentAbility> getRegimentAbilities() => regimentabilities;

  factory Faction.fromJson(Map<String, dynamic> json) {
    return Faction(
      json['factionId'] as int,
      json['factionName'] as String,
      Map<String, String>.from(json['factionDescriptions']),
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

  Map<String, dynamic> toJson() {
    return {
      'factionId': factionId,
      'factionName': factionName,
      'factionDescriptions': factionDescriptions,
      'factionIconPath': factionIconPath,
      'units': units.map((u) => u.toJson()).toList(),
      'battletraits': battletraits.map((b) => b.toJson()).toList(),
      'regimentabilities': regimentabilities.map((r) => r.toJson()).toList(),
    };
  }
}
