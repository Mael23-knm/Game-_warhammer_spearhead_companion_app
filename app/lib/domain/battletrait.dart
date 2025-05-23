class Battletrait {
  final String occurrence;
  final String title;
  final Map<String, String> descriptions;
  final String effect;
  final String declare;
  final String usedBy;
  final Map<String, String> battletraitTable;
  final List<Rune> runes;

  Battletrait(
    this.occurrence,
    this.title,
    this.descriptions,
    this.effect,
    this.declare,
    this.usedBy,
    this.battletraitTable,
    this.runes,
  );

  String getDescription(String languageCode) {
    String? description = descriptions[languageCode];
    return (description != null) ? description : "no description available";
  }

  factory Battletrait.fromJson(Map<String, dynamic> json) {
    return Battletrait(
      json['occurrence'] as String,
      json['title'] as String,
      Map<String, String>.from(json['descriptions'] ?? {}),
      json['effect'] as String,
      json['declare'] as String,
      json['usedBy'] as String,
      Map<String, String>.from(json['battletraitTable'] ?? {}),
      (json['runes'] as List<dynamic>? ?? [])
          .map((runeJson) => Rune.fromJson(runeJson))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'occurrence': occurrence,
      'title': title,
      'descriptions': descriptions,
      'effect': effect,
      'declare': declare,
      'usedBy': usedBy,
      'battletraitTable': battletraitTable,
      'runes': runes.map((rune) => rune.toJson()).toList(),
    };
  }
}

class Rune {
  final String name;
  final String standardEffect;
  final String enhancedEffect;

  Rune({
    required this.name,
    required this.standardEffect,
    required this.enhancedEffect,
  });

  factory Rune.fromJson(Map<String, dynamic> json) {
    return Rune(
      name: json['name'],
      standardEffect: json['standardEffect'],
      enhancedEffect: json['enhancedEffect'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'standardEffect': standardEffect,
      'enhancedEffect': enhancedEffect,
    };
  }
}
