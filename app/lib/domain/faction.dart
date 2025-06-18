import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:warhammer_spearhead_companion_app/domain/entity_base.dart';

import 'regimentability.dart';
import 'unit.dart';
import 'battletrait.dart';

class Faction extends EntityBase {
  final List<RegimentAbility> _regimentabilities;
  final List<Battletrait> _battletraits;
  final List<Unit> _units;
  final String _imagePath;

  Faction(
    super.key,
    super.title,
    super.description,
    super.keywords,
    this._imagePath,
    this._units,
    this._battletraits,
    this._regimentabilities,
  );

  @override
  String getImagePath() => _imagePath;

  List<Unit> getUnits() => _units;
  List<Battletrait> getBattletraits() => _battletraits;
  List<RegimentAbility> getRegimentAbilities() => _regimentabilities;

  factory Faction.fromJson(Map<String, dynamic> json) {
    return Faction(
      json['key'] as String,
      json['title'] as String,
      json['description'] as String,
      List<String>.from(json['keywords'] ?? []),
      json['imagePath'] as String,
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

  get name => null;

  @override
  Map<String, dynamic> toJson() {
    return {
      'key': getKey(),
      'title': getTitle(),
      'description': getDescription(),
      'keywords': getKeywords(),
      'imagePath': getImagePath(),
      'units': _units.map((u) => u.toJson()).toList(),
      'battletraits': _battletraits.map((b) => b.toJson()).toList(),
      'regimentabilities': _regimentabilities.map((r) => r.toJson()).toList(),
    };
  }

  @override
  GestureDetector getMenuItem(BuildContext context) {
    return GestureDetector(
      onTap: () {
        GoRouter.of(context).pushNamed(
          'factionDetail',
          pathParameters: {'factionKey': getKey()},
          extra: toJson(),
        );
      },
      child: getMenuItemCard(context),
    );
  }
}
