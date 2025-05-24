import 'package:expandable_page_view/expandable_page_view.dart';
import 'package:flutter/material.dart';
import 'package:warhammer_spearhead_companion_app/domain/battletrait.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/pageindicator.dart';

class BattletraitsSection extends StatefulWidget {
  const BattletraitsSection(this.battletraits, {super.key});
  final List<Battletrait> battletraits;

  @override
  State<BattletraitsSection> createState() => _BattletraitsSectionState();
}

class _BattletraitsSectionState extends State<BattletraitsSection>
    with TickerProviderStateMixin {
  late TabController _tabController;
  int _currentPageIndex = 0;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(
      length: widget.battletraits.length,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.battletraits.isEmpty) return const SizedBox.shrink();
    final generatedPages =
        widget.battletraits
            .map((battletrait) => battletrait.getPage(context))
            .toList();

    return 
    Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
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
