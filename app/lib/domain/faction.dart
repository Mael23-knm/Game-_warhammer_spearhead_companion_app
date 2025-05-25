import 'package:warhammer_spearhead_companion_app/domain/entity_base.dart';

import 'regimentability.dart';
import 'unit.dart';
import 'battletrait.dart';

class Faction extends EntityBase {
  final List<RegimentAbility> _regimentabilities;
  final List<Battletrait> _battletraits;
  final List<Unit> _units;
  final String _factionIconPath;

  Faction(
    super.key,
    super.title,
    super.description,
    super.keywords,
    this._factionIconPath,
    this._units,
    this._battletraits,
    this._regimentabilities,
  );

  String getIconPath() => _factionIconPath;
  List<Unit> getUnits() => _units;
  List<Battletrait> getBattletraits() => _battletraits;
  List<RegimentAbility> getRegimentAbilities() => _regimentabilities;

  factory Faction.fromJson(Map<String, dynamic> json) {
    return Faction(
      json['key'] as String,
      json['title'] as String,
      json['description'] as String,
      List<String>.from(json['keywords'] ?? []),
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

  @override
  Map<String, dynamic> toJson() {
    return {
      'key': getKey(),
      'title': getTitle(),
      'description': getDescription(),
      'factionIconPath': _factionIconPath,
      'units': _units.map((u) => u.toJson()).toList(),
      'battletraits': _battletraits.map((b) => b.toJson()).toList(),
      'regimentabilities': _regimentabilities.map((r) => r.toJson()).toList(),
    };
  }
}
