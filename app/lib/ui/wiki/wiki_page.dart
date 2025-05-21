import 'package:flutter/material.dart';
import '../../utils/localization.dart';

class WikiPage extends StatefulWidget {
  const WikiPage({super.key});

  @override
  State<WikiPage> createState() => _WikiPageState();
}

class _WikiPageState extends State<WikiPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[400],
      appBar: AppBar(
        title: Container(
          padding: const EdgeInsets.all(8),
          color: Colors.blue[900],
          child: Center(
            child: Text(
              context.loc.wiki_title.toUpperCase(),
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: Colors.yellow,
              ),
            ),
          ),
        ),
        toolbarHeight: 80,
      ),
      body: ListView(
        padding: const EdgeInsets.only(top: 10, bottom: 16),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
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
                  borderSide: const BorderSide(color: Colors.amber, width: 2),
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          _buildExpansionTile("Factions", ["Faction 1", "Faction 2"]),
          _buildExpansionTile("Units", ["Unit A", "Unit B"]),
          _buildExpansionTile("Items", ["Item X", "Item Y"]),
        ],
      ),

    );
  }

  Widget _buildExpansionTile(String title, List<String> children) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[200],
          border: Border.all(color: Colors.blue.shade900, width: 1.5),
          borderRadius: BorderRadius.circular(8),
        ),
        child: ExpansionTile(
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          children: children
              .map((item) => ListTile(
                    title: Text(item),
                    onTap: () {
                      // Inhalt öffnen
                    },
                  ))
              .toList(),
        ),
      ),
    );
  }
}
