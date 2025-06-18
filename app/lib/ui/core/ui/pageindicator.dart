import 'package:flutter/material.dart';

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
        children: [
          IconButton(
            splashRadius: 16.0,
            padding: EdgeInsets.zero,
            onPressed:
                currentPageIndex > 0
                    ? () => onUpdateCurrentPageIndex(currentPageIndex - 1)
                    : null,
            icon: const Icon(Icons.arrow_left_rounded, size: 32.0),
          ),
          /*TabPageSelector(
            controller: tabController,
            color: colorScheme.surface,
            selectedColor: colorScheme.primary,
          ),*/
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    tabController.length,
                    (index) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: currentPageIndex == index ? 16.0 : 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color:
                              currentPageIndex == index
                                  ? colorScheme.primary
                                  : colorScheme.surface,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: colorScheme.outline),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          IconButton(
            splashRadius: 16.0,
            padding: EdgeInsets.zero,
            onPressed:
                currentPageIndex < tabController.length - 1
                    ? () => onUpdateCurrentPageIndex(currentPageIndex + 1)
                    : null,
            icon: const Icon(Icons.arrow_right_rounded, size: 32.0),
          ),
        ],
      ),
    );
  }
}
