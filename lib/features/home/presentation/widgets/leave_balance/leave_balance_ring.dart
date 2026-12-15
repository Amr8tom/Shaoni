import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/colors.dart';

/// Small white progress ring with the percentage in the middle.
class LeaveBalanceRing extends StatelessWidget {
  const LeaveBalanceRing({super.key, required this.progress});

  /// From 0.0 to 1.0
  final double progress;

  @override
  Widget build(BuildContext context) {
    final value = progress.clamp(0.0, 1.0);

    return SizedBox(
      width: AppSizes.leaveRingSize,
      height: AppSizes.leaveRingSize,
      child: CustomPaint(
        painter: _RingPainter(progress: value),
        child: Center(
          child: Text(
            '${(value * 100).round()}%',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: ColorRes.surfaceLight,
                  fontWeight: FontWeight.w700,
                  fontSize: AppSizes.iconXs * 0.95,
                ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final strokeWidth = size.width * 0.08;
    final rect = Rect.fromLTWH(
      strokeWidth / 2,
      strokeWidth / 2,
      size.width - strokeWidth,
      size.height - strokeWidth,
    );

    /// Track
    canvas.drawArc(
      rect,
      0,
      math.pi * 2,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..color = ColorRes.white.withValues(alpha: 0.25),
    );

    /// Progress (starts from the top)
    canvas.drawArc(
      rect,
      -math.pi / 2,
      math.pi * 2 * progress,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round
        ..color = ColorRes.white,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
