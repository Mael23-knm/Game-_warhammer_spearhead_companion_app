import 'package:warhammer_spearhead_companion_app/domain/trait_base.dart';

class UnitAbility extends TraitBase {
  UnitAbility(
    super.id,
    super.occurrence,
    super.title,
    super.description,
    super.effect,
    super.declare,
    super.usedBy,
    super.keywords,
  );

  factory UnitAbility.fromJson(Map<String, dynamic> json) {
    return UnitAbility(
      json['id'] as int? ?? 0,
      json['occurrence'] as String,
      json['title'] as String,
      json['description'] as String,
      json['effect'] as String,
      json['declare'] as String,
      json['usedBy'] as String,
      List<String>.from(json['keywords'] ?? []),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'id': getId(),
      'occurrence': getOccurrence(),
      'title': getTitle(),
      'description': getDescription(),
      'effect': getEffect(),
      'declare': getDeclare(),
      'usedBy': getUsedBy(),
      'keywords': getKeywords(),
    };
  }
}
