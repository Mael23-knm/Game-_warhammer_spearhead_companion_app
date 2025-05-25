import 'package:flutter/material.dart';
import 'package:warhammer_spearhead_companion_app/domain/entity_base.dart';

class Weapon extends EntityBase {
  final String _type;
  final int _range;
  final int _attacks;
  final int _hit;
  final int _wound;
  final int _rend;
  final String _damage;
  final String _ability;

  Weapon(
    super.key,
    super.title,
    super.description,
    super.keywords,
    this._type,
    this._range,
    this._attacks,
    this._hit,
    this._wound,
    this._rend,
    this._damage,
    this._ability,
  );

  factory Weapon.fromJson(Map<String, dynamic> json) {
    return Weapon(
      json['key'] as String,
      json['title'] as String,
      json['description'] as String? ?? '',
      List<String>.from(json['keywords'] ?? []),
      json['type'] as String? ?? '',
      json['range'] as int? ?? 0,
      json['attacks'] as int? ?? 0,
      json['hit'] as int? ?? 0,
      json['wound'] as int? ?? 0,
      json['rend'] as int? ?? 0,
      json['damage'] as String,
      json['ability'] as String? ?? '',
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'key': getKey(),
      'title': getTitle(),
      'description': getDescription(),
      'keywords': getKeywords(),
      'type': _type,
      'range': _range,
      'attacks': _attacks,
      'hit': _hit,
      'wound': _wound,
      'rend': _rend,
      'damage': _damage,
      'ability': _ability,
    };
  }

  bool get isMelee => _type.toLowerCase() == 'melee';

  @override
  Card getPage(BuildContext context) {
    List<Widget> widgetList = [];
    widgetList.addAll([
      if (_type == "ranged")
        Text("Range: $_range", textAlign: TextAlign.center),
      Text("Attacks: $_attacks", textAlign: TextAlign.center),
      Text("Hit: $_hit", textAlign: TextAlign.center),
      Text("Wound: $_wound", textAlign: TextAlign.center),
      (_rend == 0)
          ? Text("Rend: -", textAlign: TextAlign.center)
          : Text("Rend: $_rend", textAlign: TextAlign.center),
      Text("Damage: $_damage", textAlign: TextAlign.center),
      if (_ability.isNotEmpty)
        Text("Ability: $_ability", textAlign: TextAlign.center),
    ]);
    return Card(
      child: Column(
        children: [
          Text(getTitle(), style: Theme.of(context).textTheme.titleSmall),
          GridView.count(
            crossAxisCount: 2,
            padding: EdgeInsets.all(5.0),
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            children: widgetList,
          ),
        ],
      ),
    );
  }
}
