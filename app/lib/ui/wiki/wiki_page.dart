import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';
import 'package:warhammer_spearhead_companion_app/data/factionrepository.dart';
import 'package:warhammer_spearhead_companion_app/domain/entity_base.dart';
import 'package:warhammer_spearhead_companion_app/domain/faction.dart';
import 'package:warhammer_spearhead_companion_app/domain/unit.dart';
import 'package:warhammer_spearhead_companion_app/domain/weapon.dart';
import 'package:warhammer_spearhead_companion_app/ui/core/theme/colors.dart';
import '../../utils/localization.dart';
import '../core/ui/titlebar.dart';

class WikiPage extends StatefulWidget {
  const WikiPage({super.key});

  @override
  State<WikiPage> createState() => _WikiPageState();
}

class _WikiPageState extends State<WikiPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  late List<Faction> factionItems;
  late List<Unit> unitItems;
  late List<Weapon> itemItems;

  List<Faction> _filteredFactions = [];
  List<Unit> _filteredUnits = [];
  List<Weapon> _filteredItems = [];

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController
      ..removeListener(_onSearchChanged)
      ..dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() {
      _searchQuery = _searchController.text.toLowerCase();
    });
  }

  @override
  Widget build(BuildContext context) {
    final query = _searchQuery; // niemals null

    // Daten laden
    factionItems = Provider.of<FactionRepository>(context).getAllFactions();
    unitItems = factionItems.expand((f) => f.getUnits()).toList();
    itemItems = unitItems.expand((u) => u.getWeapons()).toList();

    // Filter mit Safe‑Null‑Zugriff und korrekten Getter-Aufrufen
    _filteredFactions = factionItems.where((f) {
      final title = f.getTitle();
      return (title?.toLowerCase() ?? '').contains(query);
    }).toList();

    _filteredUnits = unitItems.where((u) {
      final title = u.getTitle();
      return (title?.toLowerCase() ?? '').contains(query);
    }).toList();

    _filteredItems = itemItems.where((w) {
      final title = w.getTitle();
      return (title?.toLowerCase() ?? '').contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: Colors.grey[400],
      appBar: Titlebar(context.loc.wiki_title),
      body: ListView(
        padding: const EdgeInsets.only(top: 10, bottom: 16),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.amber),
                  borderRadius: BorderRadius.circular(25),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide:
                      const BorderSide(color: Colors.amber, width: 2),
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          _buildExpansionTile("Factions", _filteredFactions),
          _buildExpansionTile("Units", _filteredUnits),
          _buildExpansionTile("Items", _filteredItems),
        ],
      ),
    );
  }

  Widget _buildExpansionTile(String title, List<EntityBase> items) {
    if (items.isEmpty) {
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
            title: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'No entries found.',
                  style: TextStyle(color: AppColors.textColor1),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.appBgColor1,
          border: Border.all(color: Colors.blue.shade900, width: 1.5),
          borderRadius: BorderRadius.circular(8),
        ),
        child: ExpansionTile(
          initiallyExpanded: true,
          iconColor: AppColors.textColor1,
          collapsedIconColor: AppColors.textColor1,
          title: Text(
            '$title (${items.length})',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: StaggeredGrid.count(
                crossAxisCount: 4,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                axisDirection: AxisDirection.down,
                children: items.map((item) {
                  return item.getMenuItem(context);
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
