import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:warhammer_spearhead_companion_app/domain/entity_base.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/customcard.dart';

class Weapon extends EntityBase {
  final String _type;
  final int _range;
  final String _attacks;
  final int _hit;
  final int _wound;
  final int _rend;
  final String _damage;
  final String _ability;

  Weapon(
    super.key,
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
      json['key'] as String,
      json['title'] as String,
      json['description'] as String? ?? '',
      List<String>.from(json['keywords'] ?? []),
      json['type'] as String? ?? '',
      json['range'] as int? ?? 0,
      json['attacks'] as String,
      json['hit'] as int? ?? 0,
      json['wound'] as int? ?? 0,
      json['rend'] as int? ?? 0,
      json['damage'] as String,
      json['ability'] as String? ?? '',
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'key': getKey(),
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

  get name => null;

  @override
  Widget getPage(BuildContext context, {int zIndex = 1}) {
    List<Widget> widgetList = [];
    if (zIndex > 0) {
      widgetList.add(getTitleContainer(context, firstElement: true));
    }
    widgetList.add(getStatTable(context));
    return CustomCard(widgetList: widgetList, zIndex: zIndex);
  }

  Widget getStatTable(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.all(5.0),
      child: Table(
        columnWidths: const <int, TableColumnWidth>{
          0: IntrinsicColumnWidth(),
          1: IntrinsicColumnWidth(),
        },
        defaultVerticalAlignment: TableCellVerticalAlignment.middle,
        children: [
          getTableRow(Icons.gavel, "Type", _type, context),
          getTableRow(
            Icons.straighten,
            "Range",
            (_type == 'melee') ? '-' : '$_range"',
            context,
          ),
          getTableRow(Icons.flash_on, "Attacks", _attacks.toString(), context),
          getTableRow(Icons.gps_fixed, "Hit", '$_hit+', context),
          getTableRow(Icons.healing, "Wound", '$_wound+', context),
          getTableRow(
            Icons.filter_none,
            "Rend",
            (_rend == 0) ? '-' : '$_rend',
            context,
          ),
          getTableRow(Icons.bolt, "Damage", _damage, context),
          getTableRow(
            Icons.auto_awesome,
            "Ability",
            _ability.isEmpty ? '-' : _ability,
            context,
          ),
        ],
      ),
    );
  }

  TableRow getTableRow(
    IconData iconData,
    String propertyName,
    String propertyValue,
    BuildContext context,
  ) {
    Icon icon = Icon(
      iconData,
      size: 16.0,
      color: Theme.of(context).colorScheme.onPrimary,
    );

    return TableRow(
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
          child: RichText(
            text: TextSpan(
              style: Theme.of(context).textTheme.bodySmall,
              children: [
                WidgetSpan(child: FittedBox(fit: BoxFit.fill, child: icon)),
                TextSpan(text: "   "),
                TextSpan(text: "$propertyName:"),
              ],
            ),
          ),
        ),

        Container(
          padding: const EdgeInsets.all(5.0),
          child: Text(
            propertyValue,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
      ],
    );
  }

  @override
  GestureDetector getMenuItem(BuildContext context) {
    return GestureDetector(
      onTap: () {
        GoRouter.of(context).pushNamed(
          'itemDetail',
          pathParameters: {'itemKey': getKey()},
          extra: toJson(),
        );
      },
      child: getMenuItemCard(context),
    );
  }
}
