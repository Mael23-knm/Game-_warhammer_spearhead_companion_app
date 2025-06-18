import 'package:flutter/material.dart';
import 'dart:math' as math;

/// Widget qui ajoute une animation de tremblement (jiggle) à son enfant
class JiggleWidget extends StatefulWidget {
  final Widget child;
  final bool shouldJiggle;
  final Duration duration;
  final double maxRotation;
  final double maxOffset;

  const JiggleWidget({
    Key? key,
    required this.child,
    this.shouldJiggle = false,
    this.duration = const Duration(milliseconds: 700),
    this.maxRotation = 0.05,
    this.maxOffset = 3.0,
  }) : super(key: key);

  @override
  State<JiggleWidget> createState() => _JiggleWidgetState();
}

class _JiggleWidgetState extends State<JiggleWidget> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;
  late Animation<Offset> _offsetAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _setupAnimations();

    if (widget.shouldJiggle) {
      _startJiggling();
    }
  }

  @override
  void didUpdateWidget(JiggleWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.shouldJiggle != oldWidget.shouldJiggle) {
      if (widget.shouldJiggle) {
        _startJiggling();
      } else {
        _stopJiggling();
      }
    }
  }

  void _setupAnimations() {
    // Animation de rotation qui va d'un côté à l'autre
    _rotationAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0, end: widget.maxRotation)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 25,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: widget.maxRotation, end: -widget.maxRotation)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: -widget.maxRotation, end: 0)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 25,
      ),
    ]).animate(_controller);

    // Animation de déplacement qui va d'un côté à l'autre
    _offsetAnimation = TweenSequence<Offset>([
      TweenSequenceItem(
        tween: Tween<Offset>(
          begin: Offset.zero,
          end: Offset(widget.maxOffset, 0),
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 25,
      ),
      TweenSequenceItem(
        tween: Tween<Offset>(
          begin: Offset(widget.maxOffset, 0),
          end: Offset(-widget.maxOffset, 0),
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<Offset>(
          begin: Offset(-widget.maxOffset, 0),
          end: Offset.zero,
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 25,
      ),
    ]).animate(_controller);
  }

  void _startJiggling() {
    _controller.repeat();
  }

  void _stopJiggling() {
    _controller.stop();
    _controller.reset();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: _offsetAnimation.value,
          child: Transform.rotate(
            angle: _rotationAnimation.value,
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}