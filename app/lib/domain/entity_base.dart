import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/expandable_text.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/theme/colors.dart';

abstract class EntityBase {
  final String _key;
  String _title;
  final String _description;
  final List<String> _keywords;
  Map<dynamic, dynamic> getPageArgs = const {};

  EntityBase(this._key, this._title, this._description, this._keywords, {
    this.getPageArgs = const {},
  }) ;

  String getKey() => _key;
  String getTitle() => _title;
  String getDescription() => _description;

  List<String> getKeywords() => _keywords;

  void setTitle(String newTitle) {
    _title = newTitle;
  }

  Map<String, dynamic> toJson();

  factory EntityBase.fromJson(Map<String, dynamic> json) {
    throw UnimplementedError("EntityBase.fromJson is not implemented");
  }

  Widget getPage(BuildContext context, {int zIndex = 0}) {
    throw UnimplementedError("getPage is not implemented");
  }

  Card getMenuItemCard(BuildContext context) {
    bool getImagePathImplemented = true;
    try {
      getImagePath();
    } catch (unimplementedError) {
      getImagePathImplemented = false;
    }
    return Card(
      margin: EdgeInsets.all(0),
      elevation: 1,
      color: Colors.transparent,
      surfaceTintColor: AppColors.highlightBgColor1,
      child: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.all(5),
        child:
            getImagePathImplemented
                ? _getMenuItemCardContentWithImage(context)
                : _getMenuItemCardContentWithoutImage(context),
      ),
    );
  }

  Widget _getMenuItemCardContentWithImage(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(
            getImagePath(),
            fit: BoxFit.scaleDown,
            errorBuilder:
                (context, error, stackTrace) => const Icon(Icons.broken_image),
          ),
        ),

        AutoSizeText(
          getTitle(),
          style: const TextStyle(fontSize: 14),
          textAlign: TextAlign.center,
          maxLines: 2,
          minFontSize: 12,
          overflow: TextOverflow.ellipsis,
          wrapWords: false,
        ),
      ],
    );
  }

  Widget _getMenuItemCardContentWithoutImage(BuildContext context) {
    return AutoSizeText(
      getTitle(),
      style: const TextStyle(fontSize: 14),
      textAlign: TextAlign.center,
      maxLines: 5,
      minFontSize: 12,
      overflow: TextOverflow.ellipsis,
      wrapWords: false,
    );
  }

  GestureDetector getMenuItem(BuildContext context) {
    throw UnimplementedError("getMenuItem is not implemented");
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
        textAlign: TextAlign.center,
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
            : BoxDecoration(
              //color: AppColors.darkerAppBgColor
            );
    TextStyle? style =
        isFooterContainer
            ? Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: AppColors.darkerAppTextColor)
            : Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: AppColors.textColor1);

    Widget keywordsWidget = getTraitPropertyRichText(
      context,
      "Keywords",
      getKeywords().join(', '),
      style: style,
    );

    return Container(
      alignment: Alignment.center,
      //padding: const EdgeInsets.fromLTRB(, top, right, bottom),
      decoration: decoration,

      //margin: const EdgeInsets.fromLTRB(5, 0, 5, 5),
      child: keywordsWidget,
    );
  }

  String getImagePath() {
    throw UnimplementedError("getImagePath is not implemented");
  }
}
