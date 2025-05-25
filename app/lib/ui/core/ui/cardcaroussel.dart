import 'package:expandable_page_view/expandable_page_view.dart';
import 'package:flutter/material.dart';
import 'package:warhammer_spearhead_companion_app/domain/entity_base.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/pageindicator.dart';

class CardCaroussel extends StatefulWidget {
  const CardCaroussel(this.itemlist, this.title, {super.key});
  final List<EntityBase> itemlist;
  final String title;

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
    final generatedPages =
        widget.itemlist.map((item) => item.getPage(context)).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(widget.title, style: Theme.of(context).textTheme.headlineSmall),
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
