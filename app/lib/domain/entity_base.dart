import 'package:flutter/material.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/expandable_text.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/theme/colors.dart';

abstract class EntityBase {
  final String _key;
  final String _title;
  final String _description;
  final List<String> _keywords;

  EntityBase(this._key, this._title, this._description, this._keywords);

  String getKey() => _key;
  String getTitle() => _title;
  String getDescription() => _description;

  List<String> getKeywords() => _keywords;

  Map<String, dynamic> toJson();

  factory EntityBase.fromJson(Map<String, dynamic> json) {
    throw UnimplementedError("EntityBase.fromJson is not implemented");
  }

  Widget getPage(BuildContext context) {
    throw UnimplementedError("getPage is not implemented");
  }

  Widget getTraitPropertyRichText(
    BuildContext context,
    String title,
    String text, {
    TextStyle? style,
  }) {
    style ??= Theme.of(context).textTheme.bodySmall;

    return Padding(
      padding: const EdgeInsets.fromLTRB(5, 2.5, 5, 2.5),
      child: RichText(
        text: TextSpan(
          style: style,
          children: [
            TextSpan(
              style: style?.copyWith(fontWeight: FontWeight.bold),
              text: "$title: ",
            ),
            TextSpan(text: text),
          ],
        ),
      ),
    );
  }

  Widget getTitleContainer(BuildContext context, {bool firstElement = false}) {
    BoxDecoration decoration =
        firstElement
            ? BoxDecoration(
              color: Theme.of(context).textTheme.headlineSmall?.backgroundColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            )
            : BoxDecoration(
              color: Theme.of(context).textTheme.headlineSmall?.backgroundColor,
            );

    return Container(
      alignment: Alignment.center,
      width: double.infinity,
      decoration: decoration,
      padding: const EdgeInsets.all(5.0),
      child: Text(
        getTitle().toUpperCase(),
        style: Theme.of(context).textTheme.headlineSmall,
      ),
    );
  }

  Widget getDescriptionWidget(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(5),
      child: ExpandableText(
        text: getDescription(),
        style: Theme.of(context).textTheme.bodyMedium,
        maxLines: 2,
        textAlign: TextAlign.center,
      ),
    );
  }

  Container getKeywordsContainer(
    BuildContext context, {
    bool isFooterContainer = true,
  }) {
    BoxDecoration decoration =
        isFooterContainer
            ? BoxDecoration(
              color: AppColors.darkerAppBgColor,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(12),
                bottomRight: Radius.circular(12),
              ),
            )
            : BoxDecoration(color: AppColors.darkerAppBgColor);

    Widget keywordsWidget = getTraitPropertyRichText(
      context,
      "Keywords",
      getKeywords().join(', '),
      style: Theme.of(
        context,
      ).textTheme.bodySmall?.copyWith(color: AppColors.darkerAppTextColor),
    );

    return Container(
      alignment: Alignment.center,
      //padding: const EdgeInsets.fromLTRB(, top, right, bottom),
      decoration: decoration,
      margin: const EdgeInsets.fromLTRB(5, 0, 5, 5),

      child: keywordsWidget,
    );
  }
}
