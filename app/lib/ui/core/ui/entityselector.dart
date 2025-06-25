import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:warhammer_spearhead_companion_app/domain/entity_base.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/theme/colors.dart';

class EntitySelector extends StatefulWidget {
  final String title;
  final List<EntityBase> items;
  final void Function(EntityBase selected)? onSelected;

  const EntitySelector({
    super.key,
    required this.title,
    required this.items,
    this.onSelected,
  });

  @override
  State<EntitySelector> createState() => _EntitySelectorState();
}

class _EntitySelectorState extends State<EntitySelector> {
  EntityBase? _selected;

  void _handleSelect(EntityBase item) {
    setState(() {
      _selected = item;
    });
    widget.onSelected?.call(item);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.appBgColor1,
          border: Border.all(color: Colors.blue.shade900, width: 1.5),
          borderRadius: BorderRadius.circular(8),
        ),
        child: ExpansionTile(
          iconColor: AppColors.textColor1,
          collapsedIconColor: AppColors.textColor1,
          initiallyExpanded: true,
          title: Text(widget.title, style: const TextStyle(fontWeight: FontWeight.bold)),
          children: [
            Padding(
              padding: const EdgeInsets.all(5),
              child: StaggeredGrid.count(
                crossAxisCount: 4,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                axisDirection: AxisDirection.down,
                children: widget.items.map((item) {
                  bool isSelected = item == _selected;
                  return GestureDetector(
                    onTap: () => _handleSelect(item),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: isSelected ? Colors.amber : Colors.transparent,
                          width: 3,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: item.getMenuItemCard(context),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  EntityBase? getSelected() => _selected;
}
