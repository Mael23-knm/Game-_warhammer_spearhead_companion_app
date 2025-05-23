import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:warhammer_spearhead_companion_app/domain/battletrait.dart';
import '../../utils/localization.dart';

class BattletraitsSection extends StatefulWidget {
  const BattletraitsSection(this.battletraits, {super.key});
  final List<Battletrait> battletraits;

  @override
  State<BattletraitsSection> createState() => _BattletraitsSectionState();
}

class _BattletraitsSectionState extends State<BattletraitsSection>
    with TickerProviderStateMixin {
  late PageController _pageController;
  late TabController _tabController;
  int _currentPageIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _tabController = TabController(
      length: super.widget.battletraits.length,
      vsync: this,
    );
  }

  @override
  void dispose() {
    super.dispose();
    _pageController.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Locale currentLocale = Localizations.localeOf(context);
    String languageCode = currentLocale.languageCode; // z. B. "de", "en"
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        PageView(
          controller: _pageController,
          onPageChanged: _handlePageChanged,
          children:
              super.widget.battletraits.map((battletrait) {
                return _buildBattletraitPage(battletrait, languageCode);
              }).toList(),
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
    _tabController.index = currentPageIndex;
    setState(() {
      _currentPageIndex = currentPageIndex;
    });
  }

  void _updateCurrentPageIndex(int index) {
    _tabController.index = index;
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  Container _buildBattletraitPage(
    Battletrait battletrait,
    String languageCode,
  ) {
    List<Widget> widgetList = [];
    if (battletrait.occurrence != ""){
      widgetList.add(Text(battletrait.occurrence, style: Theme.of(context).textTheme.titleSmall,));
    }
    widgetList.add(
      Text(
        "${battletrait.title.toUpperCase()}: ${battletrait.getDescription(languageCode)}",
      ),
    );
    if (battletrait.usedBy != "") {
      widgetList.add(Text(battletrait.usedBy));
    }
    if (battletrait.declare != "") {
      widgetList.add(Text(battletrait.declare));
    }
    if (battletrait.effect != "") {
      widgetList.add(Text(battletrait.effect));
    }
    if (battletrait.battletraitTable.isNotEmpty) {
      widgetList.add(
        Table(
          border: TableBorder.all(),
          columnWidths: const <int, TableColumnWidth>{
            0: IntrinsicColumnWidth(),
            1: FlexColumnWidth(),
          },
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          children:
              battletrait.battletraitTable.entries.map((battletraitTableEntry) {
                return TableRow(
                  children: [
                    TableCell(child: Text(battletraitTableEntry.key)),
                    TableCell(child: Text(battletraitTableEntry.value)),
                  ],
                );
              }).toList(),
        ),
      );
    }
    if (battletrait.runes.isNotEmpty) {
      widgetList.add(
        Column(
          children:
              battletrait.runes
                  .map(
                    (rune) => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          rune.name,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text("Standard: ${rune.standardEffect}"),
                        Text("Enhanced: ${rune.enhancedEffect}"),
                        const SizedBox(height: 8),
                      ],
                    ),
                  )
                  .toList(),
        ),
      );
    }

    return Container(
      padding: EdgeInsets.all(5),
      child: Column(children: widgetList),
    );
  }
}

class PageIndicator extends StatelessWidget {
  const PageIndicator({
    super.key,
    required this.tabController,
    required this.currentPageIndex,
    required this.onUpdateCurrentPageIndex,
  });

  final int currentPageIndex;
  final TabController tabController;
  final void Function(int) onUpdateCurrentPageIndex;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          IconButton(
            splashRadius: 16.0,
            padding: EdgeInsets.zero,
            onPressed: () {
              if (currentPageIndex == 0) {
                return;
              }
              onUpdateCurrentPageIndex(currentPageIndex - 1);
            },
            icon: const Icon(Icons.arrow_left_rounded, size: 32.0),
          ),
          TabPageSelector(
            controller: tabController,
            color: colorScheme.surface,
            selectedColor: colorScheme.primary,
          ),
          IconButton(
            splashRadius: 16.0,
            padding: EdgeInsets.zero,
            onPressed: () {
              if (currentPageIndex == 2) {
                return;
              }
              onUpdateCurrentPageIndex(currentPageIndex + 1);
            },
            icon: const Icon(Icons.arrow_right_rounded, size: 32.0),
          ),
        ],
      ),
    );
  }
}
