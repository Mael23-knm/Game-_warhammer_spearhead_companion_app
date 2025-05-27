import 'package:flutter/material.dart';
import 'package:warhammer_spearhead_companion_app/domain/trait_base.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/theme/colors.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/customcard.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/dividerwidget.dart';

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
    if (getKeywords().isNotEmpty) {
      widgetList.add(getKeywordsContainer(context));
    }
    return CustomCard(widgetList: widgetList, zIndex: zIndex);
  }
}
