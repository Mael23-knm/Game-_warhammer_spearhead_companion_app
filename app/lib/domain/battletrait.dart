class Battletrait {
  final String occurrence;
  final String title;
  final Map<String, String> descriptions;
  final String effect;
  final String declare;
  final String usedBy;
  final Map<String, String> battletraitTable;

  Battletrait(
    this.occurrence,
    this.title,
    this.descriptions,
    this.effect,
    this.declare,
    this.usedBy,
    this.battletraitTable,
  );

  factory Battletrait.fromJson(Map<String, dynamic> json) {
    return Battletrait(
      json['occurrence'] as String,
      json['title'] as String,
      Map<String, String>.from(json['descriptions'] ?? {}),
      json['effect'] as String,
      json['declare'] as String,
      json['usedBy'] as String,
      Map<String, String>.from(json['battletraitTable'] ?? {}),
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
    };
  }
}
