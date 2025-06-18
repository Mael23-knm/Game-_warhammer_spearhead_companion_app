import 'dart:io';

import 'package:expandable_page_view/expandable_page_view.dart';
import 'package:flutter/material.dart';
import 'package:warhammer_spearhead_companion_app/domain/entity_base.dart';
import 'package:warhammer_spearhead_companion_app/domain/ingameunit.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/pageindicator.dart';

class CardCaroussel extends StatefulWidget {
  const CardCaroussel(
    this.itemlist,
    this.title,
    this.titleStyle, {
    super.key,
    this.zIndex = 0,
    this.getPageArgs = const {},
  });
  final List<EntityBase> itemlist;
  final String title;
  final TextStyle? titleStyle;
  final int zIndex;
  final Map <dynamic,dynamic> getPageArgs;

  @override
  State<CardCaroussel> createState() => _CardCarousselState();
}

class _CardCarousselState extends State<CardCaroussel>
    with TickerProviderStateMixin {
  late TabController _tabController;
  int _currentPageIndex = 0;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: widget.itemlist.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.itemlist.isEmpty) return const SizedBox.shrink();
    List<Widget> generatedPages = [];
    if (widget.getPageArgs.isNotEmpty && widget.itemlist is List<IngameUnit>) {

      generatedPages = widget.itemlist
            .map((item) {
              IngameUnit ingameUnitItem = item as IngameUnit;
              return ingameUnitItem.getPage(context, zIndex: widget.zIndex, opponentView: widget.getPageArgs['opponentView']);
              })
            .toList();
    }
    else{
      generatedPages = widget.itemlist
            .map((item) => item.getPage(context, zIndex: widget.zIndex))
            .toList();
    }
        widget.itemlist
            .map((item) => item.getPage(context, zIndex: widget.zIndex))
            .toList();

    BoxBorder border =
        widget.zIndex % 2 == 0
            ? Border.all(color: Colors.transparent, width: 0)
            : Border.all(
              color: widget.titleStyle?.color ?? Colors.black54,
              width: 3,
            );
    return Padding(
      padding: EdgeInsets.all(0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: double.infinity,
            child: Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: widget.titleStyle?.backgroundColor ?? Colors.transparent,
                borderRadius: BorderRadius.circular(12),
                border: border,
              ),
              child: Text(
                widget.title,
                style: widget.titleStyle,
                textAlign: TextAlign.center,
              ),
            ),
          ),

          ExpandablePageView.builder(
            onPageChanged: _handlePageChanged,
            itemCount: generatedPages.length,
            itemBuilder: (context, index) {
              return generatedPages[index];
            },
          ),

          
          PageIndicator(
            tabController: _tabController,
            currentPageIndex: _currentPageIndex,
            onUpdateCurrentPageIndex: _updateCurrentPageIndex,
          ),
        ],
      ),
    );
  }

  void _handlePageChanged(int currentPageIndex) {
    setState(() {
      _currentPageIndex = currentPageIndex;
      _tabController.index = currentPageIndex;
    });
  }

  void _updateCurrentPageIndex(int index) {
    _tabController.index = index;
    setState(() => _currentPageIndex = index);
  }
}
