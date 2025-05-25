import 'package:warhammer_spearhead_companion_app/domain/entity_base.dart';

abstract class TraitBase extends EntityBase {
  final String _occurrence;
  final String _effect;
  final String _declare;
  final String _usedBy;

  TraitBase(
    super.key,
    this._occurrence,
    super._title,
    super._description,
    this._effect,
    this._declare,
    this._usedBy,
    super._keywords,
  );

  String getOccurrence() => _occurrence;
  String getEffect() => _effect;
  String getDeclare() => _declare;
  String getUsedBy() => _usedBy;
}
