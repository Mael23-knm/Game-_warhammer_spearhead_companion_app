import 'package:flutter/material.dart';
import 'package:warhammer_spearhead_companion_app/domain/enhancement.dart';
import 'package:warhammer_spearhead_companion_app/domain/entity_base.dart';
import 'package:warhammer_spearhead_companion_app/domain/unitability.dart';
import 'package:warhammer_spearhead_companion_app/domain/weapon.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/cardcaroussel.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/expandable_text.dart';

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
      'possibleGeneralEnhancements':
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

  @override
  Card getPage(BuildContext context) {
    List<Widget> widgetList = [];
    widgetList.add(
      Center(
        child: Text(
          getTitle(),
          style: Theme.of(context).textTheme.headlineMedium,
          textAlign: TextAlign.center,
        ),
      ),
    );
    widgetList.add(
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(
              //maxWidth: (MediaQuery.of(context).size.width - 10) * 0.5,
              maxWidth: (MediaQuery.of(context).size.width - 28) * 0.5,
            ),
            child: Column(
              //crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ExpandableText(
                  text: getDescription(),
                  style: Theme.of(context).textTheme.bodySmall,
                  textAlign: TextAlign.center,
                ),

                getStatCard(context),
              ],
            ),
          ),
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: (MediaQuery.of(context).size.width - 28) * 0.5,
            ),
            child: Column(
              //crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(getImgPath(), fit: BoxFit.scaleDown),
                Text(
                  "Keywords: ${getKeywords().join(", ")}",
                  style: Theme.of(context).textTheme.bodySmall,
                  softWrap: true,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
    widgetList.add(
      CardCaroussel(
        getWeapons(),
        "Weapons",
        Theme.of(context).textTheme.headlineSmall,
      ),
    );
    widgetList.add(
      CardCaroussel(
        getAbilities(),
        "Abilities",
        Theme.of(context).textTheme.headlineSmall,
      ),
    );
    if (isGeneral() && getPossibleGeneralEnhancements().isNotEmpty) {
      widgetList.add(
        CardCaroussel(
          getPossibleGeneralEnhancements(),
          "Enhancements",
          Theme.of(context).textTheme.headlineSmall,
        ),
      );
    }
    return Card(
      surfaceTintColor:
          Theme.of(context).textTheme.headlineLarge?.backgroundColor ??
          Colors.transparent,
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: widgetList,
        ),
      ),
    );
  }

  Card getStatCard(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.transparent,

      child: Padding(
        padding: const EdgeInsets.all(5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: TextSpan(
                style: Theme.of(context).textTheme.bodySmall,
                children: [
                  WidgetSpan(
                    child: Icon(
                      Icons.groups,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                  TextSpan(text: " "),
                  TextSpan(text: "Count: $_count"),
                ],
              ),
            ),
            RichText(
              text: TextSpan(
                style: Theme.of(context).textTheme.bodySmall,
                children: [
                  WidgetSpan(
                    child: Icon(
                      Icons.favorite,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                  TextSpan(text: " "),
                  TextSpan(text: "Health: $_health"),
                ],
              ),
            ),
            RichText(
              text: TextSpan(
                style: Theme.of(context).textTheme.bodySmall,
                children: [
                  WidgetSpan(
                    child: Icon(
                      Icons.directions_run,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                  TextSpan(text: " "),
                  TextSpan(text: "Move: ${_move.toStringAsFixed(1)}\""),
                ],
              ),
            ),
            RichText(
              text: TextSpan(
                style: Theme.of(context).textTheme.bodySmall,
                children: [
                  WidgetSpan(
                    child: Icon(
                      Icons.shield,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                  TextSpan(text: " "),
                  TextSpan(text: "Save: $_save+"),
                ],
              ),
            ),
            RichText(
              text: TextSpan(
                style: Theme.of(context).textTheme.bodySmall,
                children: [
                  WidgetSpan(
                    child: Icon(
                      Icons.flag,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                  TextSpan(text: " "),
                  TextSpan(text: "Control: $_control"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
