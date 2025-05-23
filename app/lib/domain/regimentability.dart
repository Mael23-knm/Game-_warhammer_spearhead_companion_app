import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:warhammer_spearhead_companion_app/domain/trait_base.dart';

class RegimentAbility extends TraitBase {
  RegimentAbility(
    super.occurrence,
    super.title,
    super.descriptions,
    super.effect,
    super.declare,
    super.usedBy,
  );

  factory RegimentAbility.fromJson(Map<String, dynamic> json) {
    return RegimentAbility(
      json['occurrence'] as String,
      json['title'] as String,
      Map<String, String>.from(json['descriptions'] ?? {}),
      json['effect'] as String,
      json['declare'] as String,
      json['usedBy'] as String,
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
    };
  }

  @override
  Container getPage(BuildContext context) {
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
    return Container(
      padding: EdgeInsets.all(5),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [Expanded(child: Column(children: widgetList))],
      ),
    );
  }
}
