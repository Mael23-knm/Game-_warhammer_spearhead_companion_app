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
  final Map<dynamic, dynamic> getPageArgs;

  @override
  State<CardCaroussel> createState() => _CardCarousselState();
}

class _CardCarousselState extends State<CardCaroussel>
    with TickerProviderStateMixin {
  late TabController _tabController;
  late PageController _pageController;
  int _currentPageIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: widget.itemlist.length, vsync: this);
    _pageController = PageController(initialPage: _currentPageIndex);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.itemlist.isEmpty) return const SizedBox.shrink();

    List<Widget> generatedPages =
        widget.itemlist.map((item) {
          if (item is IngameUnit && widget.getPageArgs.isNotEmpty) {
            return item.getPage(
              context,
              zIndex: widget.zIndex,
              opponentView: widget.getPageArgs['opponentview'],
            );
          }
          return item.getPage(context, zIndex: widget.zIndex);
        }).toList();

    final border =
        widget.zIndex % 2 == 0
            ? Border.all(color: Colors.transparent, width: 0)
            : Border.all(
              color: widget.titleStyle?.color ?? Colors.black54,
              width: 3,
            );

    return Padding(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: widget.titleStyle?.backgroundColor ?? Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              //border: border,
            ),
            child: Text(
              widget.title,
              style: widget.titleStyle,
              textAlign: TextAlign.center,
            ),
          ),
          ExpandablePageView.builder(
            controller: _pageController,
            onPageChanged: _handlePageChanged,
            itemCount: generatedPages.length,
            itemBuilder: (context, index) => generatedPages[index],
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

  void _handlePageChanged(int index) {
    setState(() {
      _currentPageIndex = index;
      _tabController.index = index;
    });
  }

  void _updateCurrentPageIndex(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }
}
