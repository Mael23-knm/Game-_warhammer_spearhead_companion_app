import 'package:flutter/material.dart';
import 'package:warhammer_spearhead_companion_app/domain/enhancement.dart';
import 'package:warhammer_spearhead_companion_app/domain/entity_base.dart';
import 'package:warhammer_spearhead_companion_app/domain/unitability.dart';
import 'package:warhammer_spearhead_companion_app/domain/weapon.dart';

class Unit extends EntityBase {
  final String _imgPath;
  int _count;
  int _health;
  double _move;
  final int _save;
  final int _control;
  final List<Weapon> _weapons;
  final List<UnitAbility> _abilities;
  final List<Enhancement> _possibleGeneralEnhancements;
  final bool _isGeneral;

  Unit(
    super.key,
    this._imgPath,
    super.title,
    super.description,
    super.keywords,
    this._count,
    this._health,
    this._move,
    this._save,
    this._control,
    this._weapons,
    this._abilities,
    this._possibleGeneralEnhancements,
    this._isGeneral,
  );

  factory Unit.fromJson(Map<String, dynamic> json) {
    return Unit(
      json['key'] as String,
      json['imgPath'] as String? ?? '',
      json['title'] as String,
      json['description'] as String,
      List<String>.from(json['keywords'] ?? []),
      json['count'] as int,
      json['health'] as int,
      (json['move'] as num?)?.toDouble() ?? 0.0,
      json['save'] as int? ?? 0,
      json['control'] as int? ?? 0,
      (json['weapons'] as List<dynamic>? ?? [])
          .map((w) => Weapon.fromJson(w))
          .toList(),
      (json['abilities'] as List<dynamic>? ?? [])
          .map((a) => UnitAbility.fromJson(a))
          .toList(),
      (json['possibleGeneralEnhancements'] as List<dynamic>? ?? [])
          .map((e) => Enhancement.fromJson(e))
          .toList(),
      json['isGeneral'] as bool? ?? false,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'key': getKey(),
      'imgPath': _imgPath,
      'title': getTitle(),
      'description': getDescription(),
      'keywords': getKeywords(),
      'count': _count,
      'health': _health,
      'move': _move,
      'save': _save,
      'control': _control,
      'weapons': _weapons.map((w) => w.toJson()).toList(),
      'abilities': _abilities.map((a) => a.toJson()).toList(),
      'possibleEnhancements':
          _possibleGeneralEnhancements.map((e) => e.toJson()).toList(),
      'isGeneral': _isGeneral,
    };
  }

  String getImgPath() => _imgPath;
  int getCount() => _count;
  int getHealth() => _health;
  double getMove() => _move;
  int getSave() => _save;
  int getControl() => _control;
  List<Weapon> getWeapons() => _weapons;
  List<UnitAbility> getAbilities() => _abilities;
  List<Enhancement> getPossibleGeneralEnhancements() =>
      _possibleGeneralEnhancements;
  bool isGeneral() => _isGeneral;

  void setCount(int count) {
    _count = count;
  }

  void setHealth(int health) {
    _health = health;
  }

  void setMove(double move) {
    _move = move;
  }

  Card getPage(BuildContext context) {
    return Card();
  }
}
