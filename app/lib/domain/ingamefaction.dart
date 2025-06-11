import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:warhammer_spearhead_companion_app/domain/entity_base.dart';
import 'package:warhammer_spearhead_companion_app/domain/faction.dart';
import 'package:warhammer_spearhead_companion_app/domain/ingameunit.dart';

import 'regimentability.dart';
import 'unit.dart';
import 'battletrait.dart';

class IngameFaction extends EntityBase {
  final Faction _baseFaction;

  final List<RegimentAbility> _regimentabilities;
  final List<Battletrait> _battletraits;
  List<IngameUnit> _units;
  final String _imagePath;

  // called once at the beginning of the game to create the ingamefaction
  IngameFaction.fromFaction(this._baseFaction)
    : _regimentabilities = _baseFaction.getRegimentAbilities(),
      _battletraits = _baseFaction.getBattletraits(),
      _imagePath = _baseFaction.getImagePath(),
      _units = _buildIngameUnits(_baseFaction),
      super(
        _baseFaction.getKey(),
        _baseFaction.getTitle(),
        _baseFaction.getDescription(),
        _baseFaction.getKeywords(),
      );

  // is called one time to generate the Ingameunits
  // e.g. Unit 1 with amount 3 is generated 3 times
  // => Unit 1.1, Unit 1.2, Unit 1.3
  // so the player can e.g. distribute damage
  static List<IngameUnit> _buildIngameUnits(Faction faction) {
    List<IngameUnit> ingameUnits = [];

    for (Unit unit in faction.getUnits()) {
      for (int i = 0; i < unit.getCount(); i++) {
        IngameUnit ingameUnit = IngameUnit.fromUnit(unit);
        ingameUnit.setTitle(
          (unit.getCount() == 1)
              ? unit.getTitle()
              : '${unit.getTitle()} ${i + 1}',
        );
        ingameUnits.add(ingameUnit);
      }
    }
    return ingameUnits;
  }

  IngameFaction(
    super.key,
    super.title,
    super.description,
    super.keywords,
    this._imagePath,
    this._units,
    this._battletraits,
    this._regimentabilities,
    this._baseFaction,
  );

  @override
  String getImagePath() => _imagePath;

  List<IngameUnit> getUnits() => _units;
  List<Battletrait> getBattletraits() => _battletraits;
  List<RegimentAbility> getRegimentAbilities() => _regimentabilities;

  factory IngameFaction.fromJson(Map<String, dynamic> json) {
    return IngameFaction(
      json['key'] as String,
      json['title'] as String,
      json['description'] as String,
      List<String>.from(json['keywords'] ?? []),
      json['imagePath'] as String,
      (json['units'] as List<dynamic>)
          .map((e) => IngameUnit.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['battletraits'] as List<dynamic>)
          .map((e) => Battletrait.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['regimentabilities'] as List<dynamic>)
          .map((e) => RegimentAbility.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['basefaction'] as Faction),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'key': getKey(),
      'title': getTitle(),
      'description': getDescription(),
      'imagePath': getImagePath(),
      'units': _units.map((u) => u.toJson()).toList(),
      'battletraits': _battletraits.map((b) => b.toJson()).toList(),
      'regimentabilities': _regimentabilities.map((r) => r.toJson()).toList(),
      'basefaction': _baseFaction.toJson(),
    };
  }
}
