import 'package:flutter/material.dart';

class SuccessTickAnimation extends StatefulWidget {
  const SuccessTickAnimation({super.key});

  @override
  State<SuccessTickAnimation> createState() => _SuccessTickAnimationState();
}

class _SuccessTickAnimationState extends State<SuccessTickAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();

    _scaleAnimation =
        CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Container(
        width: 64,
        height: 64,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Color(0xFF316836),
        ),
        child: const Icon(
          Icons.check_rounded,
          color: Colors.white,
          size: 36,
        ),
      ),
    );
  }
}

