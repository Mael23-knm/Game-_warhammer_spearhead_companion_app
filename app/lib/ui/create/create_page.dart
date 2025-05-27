import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:warhammer_spearhead_companion_app/domain/gamestate.dart';
import '../../utils/localization.dart';
import '../../ui/core/ui/titlebar.dart';

class CreatePage extends StatefulWidget {
  CreatePage({super.key});

  @override
  State<CreatePage> createState() => _CreatePageState();
}

class _CreatePageState extends State<CreatePage> {
  final TextEditingController _gameIdController = TextEditingController(text: "QWERTY69");

  @override
  void dispose() {
    _gameIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Titlebar(context.loc.create_title),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),
            const Text(
              "HOST GAME",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.amber),
            ),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(border: Border.all(color: Colors.black, width: 2)),
              padding: const EdgeInsets.all(10),
              child: Image.asset(
                'logo/Qrcode.png', // Platzhalter-Bild
                width: 200,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            Card(
              color: Colors.white,
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _gameIdController,
                            decoration: const InputDecoration(
                              labelText: "GameID",
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.copy),
                          onPressed: () {
                            Clipboard.setData(ClipboardData(text: _gameIdController.text));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("GameID copied to clipboard")),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  const ListTile(
                    leading: Icon(Icons.person, color: Colors.blue),
                    title: Text("Host: Host/Player 1"),
                    trailing: Icon(Icons.shield),
                  ),
                  const ListTile(
                    leading: Icon(Icons.person, color: Colors.blue),
                    title: Text("Client: Player 2"),
                    trailing: Icon(Icons.shield),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // Start game logic
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              child: const Text("Start Game", style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
