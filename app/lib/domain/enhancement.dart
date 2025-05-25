import 'package:warhammer_spearhead_companion_app/domain/trait_base.dart';

class Enhancement extends TraitBase {
  Enhancement(
    super.id,
    super.occurrence,
    super.title,
    super.descriptions,
    super.effect,
    super.declare,
    super.usedBy,
    super.keywords,
  );

  factory Enhancement.fromJson(Map<String, dynamic> json) {
    return Enhancement(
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
      'descriptions': getDescription(),
      'effect': getEffect(),
      'declare': getDeclare(),
      'usedBy': getUsedBy(),
      'keywords': getKeywords(),
    };
  }
}
