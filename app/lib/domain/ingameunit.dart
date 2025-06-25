import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:warhammer_spearhead_companion_app/data/gamestaterepository.dart';
import 'package:warhammer_spearhead_companion_app/data/localplayerprovider.dart';
import 'package:warhammer_spearhead_companion_app/domain/enhancement.dart';
import 'package:warhammer_spearhead_companion_app/domain/entity_base.dart';
import 'package:warhammer_spearhead_companion_app/domain/player.dart';
import 'package:warhammer_spearhead_companion_app/domain/unit.dart';
import 'package:warhammer_spearhead_companion_app/domain/unitability.dart';
import 'package:warhammer_spearhead_companion_app/domain/weapon.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/cardcaroussel.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/customcard.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/expandable_text.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/valuechangerbuttonset.dart';

class IngameUnit extends EntityBase {
  final String _imagePath;
  int _health;
  double _move;
  final int _save;
  final int _control;
  final List<Weapon> _weapons;
  final List<UnitAbility> _abilities;
  final List<Enhancement> _possibleGeneralEnhancements;
  final bool _isGeneral;
  final Unit _baseUnit;

  IngameUnit(
    super.key,
    this._imagePath,
    super.title,
    super.description,
    super.keywords,
    this._health,
    this._move,
    this._save,
    this._control,
    this._weapons,
    this._abilities,
    this._possibleGeneralEnhancements,
    this._isGeneral,
    this._baseUnit,
  );

  IngameUnit.fromUnit(this._baseUnit)
    : _imagePath = _baseUnit.getImagePath(),
      _health = _baseUnit.getHealth(),
      _move = _baseUnit.getMove(),
      _save = _baseUnit.getSave(),
      _control = _baseUnit.getControl(),
      _weapons = _baseUnit.getWeapons(),
      _abilities = _baseUnit.getAbilities(),
      _possibleGeneralEnhancements = _baseUnit.getPossibleGeneralEnhancements(),
      _isGeneral = _baseUnit.isGeneral(),
      super(
        _baseUnit.getKey(),
        _baseUnit.getTitle(),
        _baseUnit.getDescription(),
        _baseUnit.getKeywords(),
      );

  factory IngameUnit.fromJson(Map<String, dynamic> json) {
    return IngameUnit(
      json['key'] as String,
      json['imagePath'] as String? ?? '',
      json['title'] as String,
      json['description'] as String,
      List<String>.from(json['keywords'] ?? []),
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
      json['baseUnit'] as Unit,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'key': getKey(),
      'imagePath': _imagePath,
      'title': getTitle(),
      'description': getDescription(),
      'keywords': getKeywords(),
      'health': _health,
      'move': _move,
      'save': _save,
      'control': _control,
      'weapons': _weapons.map((w) => w.toJson()).toList(),
      'abilities': _abilities.map((a) => a.toJson()).toList(),
      'possibleGeneralEnhancements':
          _possibleGeneralEnhancements.map((e) => e.toJson()).toList(),
      'isGeneral': _isGeneral,
      'baseUnit': _baseUnit.toJson(),
    };
  }

  @override
  String getImagePath() => _imagePath;

  int getHealth() => _health;
  double getMove() => _move;
  int getSave() => _save;
  int getControl() => _control;
  List<Weapon> getWeapons() => _weapons;
  List<UnitAbility> getAbilities() => _abilities;
  List<Enhancement> getPossibleGeneralEnhancements() =>
      _possibleGeneralEnhancements;
  bool isGeneral() => _isGeneral;

  void decreaseHealth(int amount) {
    _health = (_health - amount).clamp(0, _baseUnit.getHealth());
  }

  void increaseHealth(int amount) {
    _health = (_health + amount).clamp(0, _baseUnit.getHealth());
  }

  void decreaseMove(double amount) {
    _move = (_move - amount).clamp(0, _baseUnit.getMove());
  }

  void increaseMove(double amount) {
    _move = (_move + amount).clamp(0, _baseUnit.getMove());
  }

  @override
  Widget getPage(
    BuildContext context, {
    int zIndex = 1,
    bool opponentView = false,
  }) {
    List<Widget> widgetList = [];

    if (zIndex > 0) {
      widgetList.add(getTitleContainer(context, firstElement: true));
    }

    widgetList.add(getUnitInfoWidget(context, opponentView = opponentView));
    widgetList.add(
      CardCaroussel(
        getWeapons(),
        "Weapons",
        Theme.of(context).textTheme.headlineSmall,
        zIndex: zIndex + 1,
      ),
    );
    widgetList.add(
      CardCaroussel(
        getAbilities(),
        "Abilities",
        Theme.of(context).textTheme.headlineSmall,
        zIndex: zIndex + 1,
      ),
    );
    if (isGeneral() && getPossibleGeneralEnhancements().isNotEmpty) {
      widgetList.add(
        CardCaroussel(
          getPossibleGeneralEnhancements(),
          "Enhancements",
          Theme.of(context).textTheme.headlineSmall,
          zIndex: zIndex + 1,
        ),
      );
    }
    return CustomCard(widgetList: widgetList, zIndex: zIndex);
  }

  Card getStatCard(BuildContext context, {bool opponentView = false}) {
    Player? localPlayer =
        Provider.of<LocalPlayerProvider>(context).getLocalPlayer();
    GameStateRepository gsRepo = Provider.of<GameStateRepository>(context);
    Player? currentlyViewedPlayer =
        opponentView
            ? gsRepo.findOpponent(localPlayer?.getUsername())
            : gsRepo.findPlayerByUsername(localPlayer?.getUsername());

    Consumer stats = Consumer<GameStateRepository>(
      builder: (context, gsRepo, _) {
        final player = currentlyViewedPlayer;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.favorite,
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
                // const SizedBox(width: 4),
                Text(
                  "Health: ${getHealth()}",
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                // const SizedBox(width: 8),
              ],
            ),
            if (!opponentView) ...[
              ValueChangerButtonSet(
                onPressedDecrease:
                    () => gsRepo.decreaseHealth(player!, getKey()),
                onPressedIncrease:
                    () => gsRepo.increaseHealth(player!, getKey()),
                statIcon: Icons.favorite_border_outlined,
              ),
            ],
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.directions_run,
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
                // const SizedBox(width: 4),
                Text(
                  "Move: ${getMove().toStringAsFixed(1)}\"",
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                // const SizedBox(width: 8),
              ],
            ),
            if (!opponentView) ...[
              ValueChangerButtonSet(
                onPressedDecrease:
                    () => gsRepo.decreaseMovement(player!, getKey()),
                onPressedIncrease:
                    () => gsRepo.increaseMovement(player!, getKey()),
                statIcon: Icons.directions_run_outlined,
              ),
            ],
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
                  TextSpan(text: "Save: ${getSave()}+"),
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
                  TextSpan(text: "Control: ${getControl()}"),
                ],
              ),
            ),
          ],
        );
      },
    );

    return Card(
      elevation: 0,
      color: Colors.transparent,

      child: Padding(padding: const EdgeInsets.all(5), child: stats),
    );
  }

  Widget getUnitInfoWidget(BuildContext context, bool opponentView) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Expanded(
          child: Column(
            //crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ExpandableText(
                text: getDescription(),
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
              getStatCard(context, opponentView: opponentView),
            ],
          ),
        ),

        Expanded(
          child: Column(
            //crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(10, 10, 0, 10),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    getImagePath(),
                    fit: BoxFit.scaleDown,
                    errorBuilder:
                        (context, error, stackTrace) =>
                            const Icon(Icons.broken_image),
                  ),
                ),
              ),

              getKeywordsContainer(context, isFooterContainer: false),
            ],
          ),
        ),
      ],
    );
  }
}
