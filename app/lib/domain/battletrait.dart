import 'package:flutter/material.dart';
import 'package:warhammer_spearhead_companion_app/domain/trait_base.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/theme/colors.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/customcard.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/dividerwidget.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/theme/theme.dart';

class Battletrait extends TraitBase {
  final Map<String, List<String>> _battletraitTable;
  final List<Rune> _runes;

  Battletrait(
    super.key,
    super.occurrence,
    super.title,
    super.description,
    super.effect,
    super.declare,
    super.usedBy,
    this._battletraitTable,
    this._runes,
    super.keywords,
  );

  // Getter
  Map<String, List<String>> getBattletraitTable() => _battletraitTable;
  List<Rune> getRunes() => _runes;

  factory Battletrait.fromJson(Map<String, dynamic> json) {
    Map<String, List<String>> battletraitTable = {};
    if (json['battletraitTable'] != null) {
      (json['battletraitTable'] as Map<String, dynamic>).forEach((key, value) {
        battletraitTable[key] = List<String>.from(value as List);
      });
    }
    return Battletrait(
      json['key'] as String,
      json['occurrence'] as String,
      json['title'] as String,
      json['description'] as String,
      json['effect'] as String,
      json['declare'] as String,
      json['usedBy'] as String,
      battletraitTable,
      (json['runes'] as List<dynamic>? ?? [])
          .map((r) => Rune.fromJson(r))
          .toList(),
      List<String>.from(json['keywords'] ?? []),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'key': getKey(),
      'occurrence': getOccurrence(),
      'title': getTitle(),
      'description': getDescription(),
      'effect': getEffect(),
      'declare': getDeclare(),
      'usedBy': getUsedBy(),
      'battletraitTable': getBattletraitTable().map((k, v) => MapEntry(k, v)),
      'runes': getRunes().map((r) => r.toJson()).toList(),
      'keywords': getKeywords(),
    };
  }

  @override
  Widget getPage(BuildContext context, {int zIndex = 1}) {
    List<Widget> widgetList = [];
    if (getOccurrence() != "") {
      widgetList.add(getOccurrenceContainer(context));
    }
    widgetList.add(getTitleContainer(context));

    widgetList.add(getDescriptionWidget(context));

    widgetList.add(DividerWidget(color: AppColors.darkerAppBgColor));

    if (getUsedBy() != "") {
      widgetList.add(getUsedByRichText(context));
    }
    if (getDeclare() != "") {
      widgetList.add(getDeclareRichText(context));
    }
    if (getEffect() != "") {
      widgetList.add(getEffectRichText(context));
    }

    widgetList.add(DividerWidget(color: AppColors.darkerAppBgColor));

    if (getBattletraitTable().isNotEmpty) {
      widgetList.add(getBattletraitTableWidget(context));
    }

    if (getBattletraitTable().isNotEmpty && getRunes().isNotEmpty) {
      widgetList.add(DividerWidget(color: AppColors.darkerAppBgColor));
    }

    if (getRunes().isNotEmpty) {
      widgetList.add(getRunesCard(context));
    }
    if (getKeywords().isNotEmpty) {
      widgetList.add(getKeywordsContainer(context));
    }

    return CustomCard(widgetList: widgetList, zIndex: zIndex);
  }

  Card getRunesCard(BuildContext context) {
    return Card(
      elevation: 0,
      child: Padding(
        padding: EdgeInsets.all(5),
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              child: Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: AppColors.highlightBgColor1,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.transparent, width: 0),
                ),
                child: Text(
                  "Runes",
                  style: AppTheme.getTextTheme().headlineSmall,
                  textAlign: TextAlign.center,
                ),
              ),
            ),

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
                            Container(
                              //margin: EdgeInsets.only(left: 5),
                              padding: EdgeInsets.fromLTRB(5, 0, 0, 0),

                              child: Container(
                                width: double.infinity,
                                padding: EdgeInsets.only(top: 5, bottom: 0),
                                alignment: Alignment.center,
                                child: Text(
                                  rune.name,
                                  textAlign: TextAlign.center,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.bodyLarge?.copyWith(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ),
                            ),
                            getTraitPropertyRichText(
                              context,
                              "Standard",
                              rune.standardEffect,
                            ),
                            getTraitPropertyRichText(
                              context,
                              "Enhanced",
                              rune.enhancedEffect,
                            ),
                            const SizedBox(height: 8),
                          ],
                        ),
                      )
                      .toList(),
            ),
          ],
        ),
      ),
    );
  }

  Card getBattletraitTableWidget(BuildContext context) {
    bool hasHeader = getBattletraitTable().entries.first.value.length == 1;

    MapEntry<String, List<String>> header = getBattletraitTable().entries.first;
    Iterable<MapEntry<String, List<String>>> battletraitTableContentIterator =
        getBattletraitTable().entries.skip(hasHeader ? 1 : 0);

    List<TableRow> tableRows = [];
    if (hasHeader) {
      tableRows.add(
        TableRow(
          children: [
            getWrappedTableCellKey(header.key),
            getWrappedTableCellKey(header.value.first),
          ],
        ),
      );
    }
    tableRows.addAll(
      battletraitTableContentIterator.map((battletraitTableEntry) {
        return TableRow(
          children: [
            getWrappedTableCellKey(battletraitTableEntry.key),
            getWrappedTableCellValueList(battletraitTableEntry.value, context),
          ],
        );
      }),
    );
    return Card(
      elevation: 0,
      margin: EdgeInsets.all(5),
      child: Table(
        border: TableBorder.symmetric(
          inside: BorderSide(color: AppColors.textColor1, width: 1.0),
        ),
        columnWidths: const <int, TableColumnWidth>{
          0: IntrinsicColumnWidth(),
          1: FlexColumnWidth(),
        },
        defaultVerticalAlignment: TableCellVerticalAlignment.middle,
        children: tableRows,
      ),
    );
  }

  TableCell getWrappedTableCellKey(String text) {
    return TableCell(
      verticalAlignment: TableCellVerticalAlignment.middle,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(text, textAlign: TextAlign.center),
      ),
    );
  }

  TableCell getWrappedTableCellValueList(
    List<String> values,
    BuildContext context,
  ) {
    return TableCell(
      verticalAlignment: TableCellVerticalAlignment.middle,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: getTraitPropertyRichText(context, values.first, values.last),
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
