import 'package:flutter/material.dart';
import 'package:warhammer_spearhead_companion_app/domain/entity_base.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/theme/colors.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/expandable_text.dart';

abstract class TraitBase extends EntityBase {
  final String _occurrence;
  final String _effect;
  final String _declare;
  final String _usedBy;

  TraitBase(
    super.key,
    this._occurrence,
    super._title,
    super._description,
    this._effect,
    this._declare,
    this._usedBy,
    super._keywords,
  );

  String getOccurrence() => _occurrence;
  String getEffect() => _effect;
  String getDeclare() => _declare;
  String getUsedBy() => _usedBy;

  TextStyle? getOccurrenceTextStyle(BuildContext context) {
    return Theme.of(context).textTheme.bodySmall?.copyWith(
      color: AppColors.darkerAppTextColor,
      fontWeight: FontWeight.bold,
    );
  }

  Container getOccurrenceContainer(BuildContext context) {
    return Container(
      width: double.infinity,
      alignment: Alignment.center,
      //padding: const EdgeInsets.fromLTRB(, top, right, bottom),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
        //borderRadius: BorderRadius.circular(12),
        color: AppColors.darkerAppBgColor,
        //border: Border.all(color: AppColors.appBorderColor, width: 2),
      ),

      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 0, horizontal: 10),
        child: ExpandableText(
          text: getOccurrence(),
          style: getOccurrenceTextStyle(context),
          maxLines: 1,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget getEffectRichText(BuildContext context) {
    return getTraitPropertyRichText(context, "Effect", _effect);
  }

  Widget getDeclareRichText(BuildContext context) {
    return getTraitPropertyRichText(context, "Declare", _declare);
  }

  Widget getUsedByRichText(BuildContext context) {
    return getTraitPropertyRichText(context, "Used by", _usedBy);
  }
}
