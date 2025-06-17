import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'dart:async';

import 'package:warhammer_spearhead_companion_app/data/gamestaterepository.dart';
import 'package:warhammer_spearhead_companion_app/domain/gamephase.dart';
import 'package:warhammer_spearhead_companion_app/utils/localization.dart';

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
    _redirectTimer = Timer(const Duration(seconds: 3), () {
      navigateToNextPage();
    });
  }

  @override
  void dispose() {
    _redirectTimer?.cancel();
    super.dispose();
  }

  void navigateToNextPage() {
    GoRouter.of(context).pushNamed(
      "ingameFactionScreen",
      pathParameters: {
        'gameId': widget.gameStateRepository.getGameState().getGameId(),
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> phases = [
      {'title': context.loc.startOfTurn, 'color': Colors.black},
      {'title': context.loc.heroPhase, 'color': Color(0xFFD4AF37)},
      {'title': context.loc.movementPhase, 'color': Colors.grey},
      {'title': context.loc.shootingPhase, 'color': Color(0xFF006D77)},
      {'title': context.loc.chargePhase, 'color': Color(0xFFDD6E00)},
      {'title': context.loc.combatPhase, 'color': Color(0xFF8B0000)},
      {'title': context.loc.endOfTurn, 'color': Color(0xFF6A0DAD)},
    ];

    // Berechne die Höhe jedes Chevrons basierend auf der Bildschirmhöhe
    final screenHeight = MediaQuery.of(context).size.height;
    final chevronHeight =
        screenHeight / phases.length * 1.2; // 1.2 für Überlappung
    final cutHeight = chevronHeight * 0.2; // 20% der Höhe für den Ausschnitt

    return Scaffold(
      body: Stack(
        children: [
          // Die Phasen mit Chevrons
          ...List.generate(phases.length, (index) {
            final phase = phases[index];
            final topPosition = index * (chevronHeight - cutHeight);

            // Vérifier si cette phase est la phase actuelle
            final currentPhase = widget.gameStateRepository.getGameState().getCurrentPhase();
            final isCurrentPhase = currentPhase != null && currentPhase.getCurrentPhase().index == index;
            
            return Positioned(
              top: topPosition,
              left: 0,
              right: 0,
              child: Stack(
                children: [
                  // Ombre en dessous (rendue en premier pour être derrière)
                  if (isCurrentPhase)
                    Positioned(
                      left: 15,
                      right: 15,
                      top: 10,
                      child: Container(
                        height: chevronHeight,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.8),
                              blurRadius: 20,
                              spreadRadius: 8,
                              offset: Offset(0, 5),
                            ),
                          ],
                        ),
                      ),
                    ),
                  
                  // Phase avec clipper
                  Transform.translate(
                    offset: isCurrentPhase ? const Offset(0, -8) : Offset.zero,
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: isCurrentPhase ? 15 : 0),
                      child: ClipPath(
                      clipper: DoubleDownwardChevronClipper(cutHeight: cutHeight),
                      child: Container(
                        height: chevronHeight,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color.lerp(phase['color'], Colors.white, isCurrentPhase ? 0.4 : 0.2)!,
                              phase['color'],
                              Color.lerp(phase['color'], Colors.black, isCurrentPhase ? 0.1 : 0.2)!,
                            ],
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          phase['title'],
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: chevronHeight * (isCurrentPhase ? 0.28 : 0.25),
                            fontWeight: FontWeight.bold,
                            shadows: [
                              Shadow(
                                blurRadius: isCurrentPhase ? 4 : 2,
                                color: Colors.black87,
                                offset: Offset(1, 1),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  ),
                ],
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
      ..lineTo(
        size.width,
        size.height - cutHeight,
      ) // bottom right edge (raised)
      ..lineTo(size.width / 2, size.height) // bottom middle dip (down)
      ..lineTo(0, size.height - cutHeight) // bottom left edge (raised)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return oldClipper is DoubleDownwardChevronClipper &&
        oldClipper.cutHeight != cutHeight;
  }
}
