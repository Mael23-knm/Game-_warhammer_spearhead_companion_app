import 'package:flutter/material.dart';
import 'dart:async';

import 'package:warhammer_spearhead_companion_app/data/gamestaterepository.dart';

class PhasePage extends StatefulWidget {
  PhasePage(this.gameStateRepository, {super.key});
  GameStateRepository gameStateRepository;

  @override
  State<PhasePage> createState() => _PhasePageState();
}

class _PhasePageState extends State<PhasePage> {
  String _timeString = '';
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _updateTime();
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (Timer t) => _updateTime(),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _updateTime() {
    final now = DateTime.now();
    final hour = now.hour.toString().padLeft(2, '0');
    final minute = now.minute.toString().padLeft(2, '0');
    setState(() {
      _timeString = '$hour:$minute';
    });
  }

  final List<Map<String, dynamic>> phases = const [
    {'title': 'Start of Turn', 'color': Colors.black},
    {'title': 'Hero Phase', 'color': Color(0xFFD4AF37)},
    {'title': 'Movement Phase', 'color': Colors.grey},
    {'title': 'Shooting Phase', 'color': Color(0xFF006D77)},
    {'title': 'Charge Phase', 'color': Color(0xFFDD6E00)},
    {'title': 'Combat Phase', 'color': Color(0xFF8B0000)},
    {'title': 'End of Turn', 'color': Color(0xFF6A0DAD)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Die Phasen mit Chevrons
          ...List.generate(phases.length, (index) {
            final phase = phases[index];
            final topPosition =
                index * (200 - 40.0) +
                50; // +50 um Platz für die Statusleiste zu lassen

            return Positioned(
              top: topPosition,
              left: 0,
              right: 0,
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (context) => PhaseDetailPage(
                            title: phase['title'],
                            color: phase['color'],
                          ),
                    ),
                  );
                },
                child: ClipPath(
                  clipper: DoubleDownwardChevronClipper(),
                  child: Container(
                    height: 200,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color.lerp(phase['color'], Colors.white, 0.2)!,
                          phase['color'],
                          Color.lerp(phase['color'], Colors.black, 0.2)!,
                        ],
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      phase['title'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 50,
                        fontWeight: FontWeight.bold,
                        shadows: [
                          Shadow(
                            blurRadius: 2,
                            color: Colors.black87,
                            offset: Offset(1, 1),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),

          // Statusleiste im iPhone 15-Stil
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 50,
              color: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SafeArea(
                bottom: false,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Zeit
                    Text(
                      _timeString,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    // Rechte Anzeigen (WLAN, Akku, usw.)
                    Row(
                      children: [
                        const Icon(
                          Icons.signal_cellular_4_bar,
                          color: Colors.white,
                          size: 16,
                        ),
                        const SizedBox(width: 6),
                        const Icon(Icons.wifi, color: Colors.white, size: 16),
                        const SizedBox(width: 6),
                        // Icône de batterie horizontale personnalisée
                        Container(
                          width: 22,
                          height: 12,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white, width: 1),
                            borderRadius: BorderRadius.circular(2),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 18,
                                margin: const EdgeInsets.all(1),
                                color: Colors.white,
                              ),
                              // Kleines Ende des Akkus
                              Container(
                                width: 2,
                                height: 6,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.only(
                                    topRight: Radius.circular(1),
                                    bottomRight: Radius.circular(1),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PhaseDetailPage extends StatelessWidget {
  final String title;
  final Color color;

  const PhaseDetailPage({super.key, required this.title, required this.color});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), backgroundColor: color),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 20),
            Text('Details zur Phase $title'),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Zurück'),
            ),
          ],
        ),
      ),
    );
  }
}

class DoubleDownwardChevronClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    const double cut = 40.0;

    return Path()
      ..moveTo(0, 0) // top left
      ..lineTo(size.width / 2, cut) // top middle dip
      ..lineTo(size.width, 0) // top right
      ..lineTo(size.width, size.height - cut) // bottom right edge (raised)
      ..lineTo(size.width / 2, size.height) // bottom middle dip (down)
      ..lineTo(0, size.height - cut) // bottom left edge (raised)
      ..close();
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
