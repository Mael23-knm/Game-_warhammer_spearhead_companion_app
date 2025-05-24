import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:warhammer_spearhead_companion_app/domain/trait_base.dart';

class Battletrait extends TraitBase {
  final Map<String, String> _battletraitTable;
  final List<Rune> _runes;

  Battletrait(
    super.occurrence,
    super.title,
    super.descriptions,
    super.effect,
    super.declare,
    super.usedBy,
    this._battletraitTable,
    this._runes,
  );

  // Getter
  Map<String, String> getBattletraitTable() => _battletraitTable;
  List<Rune> getRunes() => _runes;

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
          .map((r) => Rune.fromJson(r))
          .toList(),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'occurrence': getOccurrence(),
      'title': getTitle(),
      'descriptions': getDescriptions(),
      'effect': getEffect(),
      'declare': getDeclare(),
      'usedBy': getUsedBy(),
      'battletraitTable': getBattletraitTable(),
      'runes': getRunes().map((r) => r.toJson()).toList(),
    };
  }

  @override
  Card getPage(BuildContext context) {
    Locale currentLocale = Localizations.localeOf(context);
    String languageCode = currentLocale.languageCode; // z. B. "de", "en"
    List<Widget> widgetList = [];
    if (getOccurrence() != "") {
      widgetList.add(
        Text(getOccurrence(), style: Theme.of(context).textTheme.titleSmall),
      );
    }
    widgetList.add(
      Text("${getTitle().toUpperCase()}: ${getDescription(languageCode)}"),
    );
    if (getUsedBy() != "") {
      widgetList.add(Text(getUsedBy()));
    }
    if (getDeclare() != "") {
      widgetList.add(Text(getDeclare()));
    }
    if (getEffect() != "") {
      widgetList.add(Text(getEffect()));
    }
    if (getBattletraitTable().isNotEmpty) {
      widgetList.add(
        Table(
          border: TableBorder.all(),
          columnWidths: const <int, TableColumnWidth>{
            0: IntrinsicColumnWidth(),
            1: FlexColumnWidth(),
          },
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          children:
              getBattletraitTable().entries.map((battletraitTableEntry) {
                return TableRow(
                  children: [
                    TableCell(child: Text(battletraitTableEntry.key)),
                    TableCell(child: Text(battletraitTableEntry.value)),
                  ],
                );
              }).toList(),
        ),
      );
    }
    if (getRunes().isNotEmpty) {
      widgetList.add(
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children:
              getRunes()
                  .map(
                    (rune) => Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          rune.name,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text("Standard: ${rune.standardEffect}"),
                        Text("Enhanced: ${rune.enhancedEffect}"),
                        const SizedBox(height: 8),
                      ],
                    ),
                  )
                  .toList(),
        ),
      );
    }
    return Card(
      child: Padding(
        padding: EdgeInsets.all(5),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: widgetList,
        ),
      ),
    );
  }
}

class Rune {
  final String _name;
  final String _standardEffect;
  final String _enhancedEffect;

  Rune({
    required String name,
    required String standardEffect,
    required String enhancedEffect,
  }) : _name = name,
       _standardEffect = standardEffect,
       _enhancedEffect = enhancedEffect;

  // Getter
  String get name => _name;
  String get standardEffect => _standardEffect;
  String get enhancedEffect => _enhancedEffect;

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
