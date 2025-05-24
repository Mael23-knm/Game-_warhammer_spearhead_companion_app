import 'package:expandable_page_view/expandable_page_view.dart';
import 'package:flutter/material.dart';
import 'package:warhammer_spearhead_companion_app/domain/regimentability.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/ui/pageindicator.dart';

class RegimentAbilitiesSection extends StatefulWidget {
  const RegimentAbilitiesSection(this.regimentAbilities, {super.key});
  final List<RegimentAbility> regimentAbilities;

  @override
  State<RegimentAbilitiesSection> createState() =>
      _RegimentAbilitiesSectionState();
}

class _RegimentAbilitiesSectionState extends State<RegimentAbilitiesSection>
    with TickerProviderStateMixin {
  late TabController _tabController;
  int _currentPageIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: widget.regimentAbilities.length,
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
    if (widget.regimentAbilities.isEmpty) return const SizedBox.shrink();
    final generatedPages =
        widget.regimentAbilities
            .map((regimentAbility) => regimentAbility.getPage(context))
            .toList();

    return Column(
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

  void _handlePageChanged(int index) {
    setState(() {
      _currentPageIndex = index;
      _tabController.index = index;
    });
  }

  void _updateCurrentPageIndex(int index) {
    _tabController.index = index;
    setState(() => _currentPageIndex = index);
  }
}
