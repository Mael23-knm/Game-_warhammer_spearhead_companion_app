import 'package:warhammer_spearhead_companion_app/domain/entity_base.dart';

class Weapon extends EntityBase {
  final String _type;
  final int _range;
  final int _attacks;
  final int _hit;
  final int _wound;
  final int _rend;
  final int _damage;
  final String _ability;

  Weapon(
    super.id,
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
      json['id'] as int? ?? 0,
      json['title'] as String,
      json['description'] as String? ?? '',
      List<String>.from(json['keywords'] ?? []),
      json['type'] as String? ?? '',
      json['range'] as int? ?? 0,
      json['attacks'] as int? ?? 0,
      json['hit'] as int? ?? 0,
      json['wound'] as int? ?? 0,
      json['rend'] as int? ?? 0,
      json['damage'] as int? ?? 0,
      json['ability'] as String? ?? '',
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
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
}
