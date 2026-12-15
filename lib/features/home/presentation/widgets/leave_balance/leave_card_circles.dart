import 'package:flutter/material.dart';

import '../../../../../core/constants/colors.dart';

/// Soft decorative rings drawn behind the leave balance card content.
/// Positions are taken from the Figma card (350 x 200) and scaled to the card size.
class LeaveCardCircles extends StatelessWidget {
  const LeaveCardCircles({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomPaint(painter: _LeaveCardCirclesPainter());
  }
}

class _LeaveCardCirclesPainter extends CustomPainter {
  const _LeaveCardCirclesPainter();

  static const double _figmaWidth = 350;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / _figmaWidth;

    /// (x, y, radius, strokeWidth, opacity) from Figma
    const rings = [
      [38.5, 35.5, 59.0, 1.0, 0.18],
      [327.5, 198.5, 41.0, 1.0, 0.18],
      [41.5, 39.5, 97.5, 30.0, 0.08],
      [41.5, 39.5, 127.5, 30.0, 0.04],
    ];

    for (final ring in rings) {
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = ring[3] * scale
        ..color = ColorRes.borderLight.withValues(alpha: ring[4]);
      canvas.drawCircle(
        Offset(ring[0] * scale, ring[1] * scale),
        ring[2] * scale,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
