import 'package:flutter/material.dart';
import 'package:warhammer_spearhead_companion_app/domain/trait_base.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/customcard.dart';

class UnitAbility extends TraitBase {
  UnitAbility(
    super.key,
    super.occurrence,
    super.title,
    super.description,
    super.effect,
    super.declare,
    super.usedBy,
    super.keywords,
  );

  factory UnitAbility.fromJson(Map<String, dynamic> json) {
    return UnitAbility(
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
  Widget getPage(BuildContext context, {int zIndex = 2}) {
    List<Widget> widgetList = [];

    bool occurrenceIsEmpty = getOccurrence() == "";
    if (!occurrenceIsEmpty) {
      widgetList.add(getOccurrenceContainer(context));
    }

    widgetList.add(getTitleContainer(context, firstElement: occurrenceIsEmpty));
    widgetList.add(getDescriptionWidget(context));

    if (getUsedBy() != "") {
      widgetList.add(getUsedByRichText(context));
    }
    if (getDeclare() != "") {
      widgetList.add(getDeclareRichText(context));
    }
    if (getEffect() != "") {
      widgetList.add(getEffectRichText(context));
    }
    if (getKeywords().isNotEmpty) {
      widgetList.add(getKeywordsContainer(context, isFooterContainer: true));
    }

    return CustomCard(widgetList: widgetList, zIndex: zIndex);
  }
}
