import 'package:flutter/material.dart';


class GlowGradient extends StatelessWidget {
  final Color? glowColor;
  final Color backgroundColor;
  final Alignment center;
  final double radius;

  const GlowGradient({
    super.key,
    this.glowColor,
    this.backgroundColor = const Color(0xFFFFFFFF),
    this.center = const Alignment(-0.7, -0.9),
    this.radius = 0.6,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: center,
            radius: radius,
            colors: [
              (glowColor ?? const Color(0xFF60A5FA)).withValues(alpha: 0.1),
              backgroundColor,
            ],
            stops: const [0, 1.0],
          ),
        ),
      ),
    );
  }
}
