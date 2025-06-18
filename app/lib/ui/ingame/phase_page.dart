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

class _PhasePageState extends State<PhasePage> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _slideAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;
  Timer? _redirectTimer;
  int _currentPhaseIndex = 0;
  bool _isSpecialPhase = false;

  @override
  void initState() {
    super.initState();
    
    // Get current phase index from gamestate
    final currentPhase = widget.gameStateRepository.getGameState().getCurrentPhase();
    _currentPhaseIndex = currentPhase?.getCurrentPhase().index ?? 0;
    
    // Check if this is a special phase (Start of Turn or End of Turn)
    _isSpecialPhase = _currentPhaseIndex == 0 || _currentPhaseIndex == 6;
    
    // Setup animation controller
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    
    _slideAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutBack,
      ),
    );
    
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutBack,
      ),
    );
    
    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Interval(0.3, 1.0, curve: Curves.easeIn),
      ),
    );
    
    // Start animation
    _animationController.forward();
    
    // For special phases (Start of Turn and End of Turn), redirect after 4 seconds
    // For regular phases, redirect after 3 seconds
    if (_isSpecialPhase) {
      _redirectTimer = Timer(const Duration(seconds: 4), () {
        navigateToNextPage();
      });
    } else {
      // For regular phases
      _redirectTimer = Timer(const Duration(seconds: 3), () {
        navigateToNextPage();
      });
    }
  }

  @override
  void dispose() {
    _redirectTimer?.cancel();
    _animationController.dispose();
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

    // Calculate chevron height based on screen height
    final screenHeight = MediaQuery.of(context).size.height;
    final chevronHeight = screenHeight / phases.length * 1.2; // 1.2 for overlap
    final cutHeight = chevronHeight * 0.2; // 20% of height for the cutout

    return Scaffold(
      body: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return Stack(
            children: [
              // Background
              Container(color: Colors.black),
              
              // All phases with chevrons
              ...List.generate(phases.length, (index) {
                final phase = phases[index];
                final topPosition = index * (chevronHeight - cutHeight);
                
                // For non-current phases, show them with reduced opacity
                if (index != _currentPhaseIndex) {
                  return Positioned(
                    top: topPosition,
                    left: 0,
                    right: 0,
                    child: Opacity(
                      opacity: 0.5,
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
                              fontSize: chevronHeight * 0.25,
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
                } else {
                  // For current phase, apply the dynamic animation
                  final slideOffset = MediaQuery.of(context).size.width * _slideAnimation.value;
                  
                  return Positioned(
                    top: topPosition,
                    left: slideOffset,
                    right: -slideOffset,
                    child: Opacity(
                      opacity: _opacityAnimation.value,
                      child: Transform.scale(
                        scale: _scaleAnimation.value,
                        child: ClipPath(
                          clipper: DoubleDownwardChevronClipper(cutHeight: cutHeight),
                          child: Container(
                            height: chevronHeight,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Color.lerp(phase['color'], Colors.white, 0.3)!,
                                  phase['color'],
                                  Color.lerp(phase['color'], Colors.black, 0.2)!,
                                ],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.7),
                                  blurRadius: 15,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              phase['title'],
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: chevronHeight * 0.3,
                                fontWeight: FontWeight.bold,
                                shadows: [
                                  Shadow(
                                    blurRadius: 4,
                                    color: Colors.black87,
                                    offset: Offset(2, 2),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }
              }),
              
              // No continue button needed
            ],
          );
        },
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