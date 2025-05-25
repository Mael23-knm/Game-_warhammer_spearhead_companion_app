import 'package:flutter/material.dart';
import 'package:warhammer_spearhead_companion_app/domain/trait_base.dart';

class RegimentAbility extends TraitBase {
  RegimentAbility(
    super.key,
    super.occurrence,
    super.title,
    super.description,
    super.effect,
    super.declare,
    super.usedBy,
    super.keywords,
  );

  factory RegimentAbility.fromJson(Map<String, dynamic> json) {
    return RegimentAbility(
      json['key'] as String,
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
      'key': getKey(),
      'occurrence': getOccurrence(),
      'title': getTitle(),
      'description': getDescription(),
      'effect': getEffect(),
      'declare': getDeclare(),
      'usedBy': getUsedBy(),
      'keywords': getKeywords(),
    };
  }

  @override
  Card getPage(BuildContext context) {
    List<Widget> widgetList = [];
    if (getOccurrence() != "") {
      widgetList.add(
        Text(getOccurrence(), style: Theme.of(context).textTheme.titleSmall),
      );
    }
    widgetList.add(Text("${getTitle().toUpperCase()}: ${getDescription()}"));
    if (getUsedBy() != "") {
      widgetList.add(Text("Used by: ${getUsedBy()}"));
    }
    if (getDeclare() != "") {
      widgetList.add(Text("Declare: ${getDeclare()}"));
    }
    if (getEffect() != "") {
      widgetList.add(Text("Effect: ${getEffect()}"));
    }
    if (getKeywords().isNotEmpty) {
      widgetList.add(Text("Keywords: ${getKeywords().join(', ')}"));
    }
    return Card(
      surfaceTintColor:
          Theme.of(context).textTheme.headlineLarge?.backgroundColor ??
          Colors.transparent,
      elevation: 3,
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
