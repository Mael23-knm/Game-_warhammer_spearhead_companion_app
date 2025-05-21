import 'package:flutter/material.dart';
import '../../utils/localization.dart';

class WikiPage extends StatefulWidget {
  const WikiPage({super.key});

  @override
  State<WikiPage> createState() => _WikiPageState();
}

class _WikiPageState extends State<WikiPage> {
  final List<Map<String, String>> factionItems = List.generate(
    20,
    (index) => {
      'image': 'assets/test/testfaction.jpg',
      'label': 'Faction A',
    },
  );

  final List<Map<String, String>> unitItems = [
    {'image': 'assets/test/testunit.jpg', 'label': 'Arkanaut Company'},
    {'image': 'assets/test/testunit2.jpg', 'label': 'Berserkers'},
    {'image': 'assets/test/testunit3.jpg', 'label': 'Liberators'},
  ];

  final List<Map<String, String>> itemItems = [
    {'image': 'assets/test/testitem.jpg', 'label': 'Hullbreaker Armor'},
    {'image': 'assets/test/testitem.jpg', 'label': 'Sword of power'},
  ];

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
          _buildExpansionTile("Factions", factionItems),
          _buildExpansionTile("Units", unitItems),
          _buildExpansionTile("Items", itemItems),
        ],
      ),
    );
  }

  Widget _buildExpansionTile(String title, List<Map<String, String>> items) {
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
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.count(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                crossAxisCount: 4,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.65,
                children: items.map((item) {
                  return Column(
                    children: [
                      Expanded(
                        child: Image.asset(
                          item['image']!,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.broken_image),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item['label']!,
                        style: const TextStyle(fontSize: 12),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
