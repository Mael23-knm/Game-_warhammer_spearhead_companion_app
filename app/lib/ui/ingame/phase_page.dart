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
  Timer? _redirectTimer;

  @override
  void initState() {
    super.initState();
    // Timer für die Weiterleitung nach 5 Sekunden
    _redirectTimer = Timer(const Duration(seconds: 5), () {
      navigateToNextPage();
    });
  }

  @override
  void dispose() {
    _redirectTimer?.cancel();
    super.dispose();
  }

  // Leere Funktion für die Weiterleitung, die später implementiert wird
  void navigateToNextPage() {
    // Diese Funktion wird später implementiert
    print('Weiterleitung zur nächsten Seite');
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
    // Berechne die Höhe jedes Chevrons basierend auf der Bildschirmhöhe
    final screenHeight = MediaQuery.of(context).size.height;
    final chevronHeight = screenHeight / phases.length * 1.2; // 1.2 für Überlappung
    final cutHeight = chevronHeight * 0.2; // 20% der Höhe für den Ausschnitt
    
    return Scaffold(
      body: Stack(
        children: [
          // Die Phasen mit Chevrons
          ...List.generate(phases.length, (index) {
            final phase = phases[index];
            final topPosition = index * (chevronHeight - cutHeight);

            return Positioned(
              top: topPosition,
              left: 0,
              right: 0,
              child: ClipPath(
                clipper: DoubleDownwardChevronClipper(cutHeight: cutHeight),
                child: Container(
                  height: chevronHeight,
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
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: chevronHeight * 0.25, // Dynamische Schriftgröße
                      fontWeight: FontWeight.bold,
                      shadows: const [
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
            );
          }),
        ],
      ),
    );
  }
}

class DoubleDownwardChevronClipper extends CustomClipper<Path> {
  final double cutHeight;
  
  DoubleDownwardChevronClipper({this.cutHeight = 40.0});
  
  @override
  Path getClip(Size size) {
    return Path()
      ..moveTo(0, 0) // top left
      ..lineTo(size.width / 2, cutHeight) // top middle dip
      ..lineTo(size.width, 0) // top right
      ..lineTo(size.width, size.height - cutHeight) // bottom right edge (raised)
      ..lineTo(size.width / 2, size.height) // bottom middle dip (down)
      ..lineTo(0, size.height - cutHeight) // bottom left edge (raised)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return oldClipper is DoubleDownwardChevronClipper && oldClipper.cutHeight != cutHeight;
  }
}