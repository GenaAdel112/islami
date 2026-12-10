import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:islami/core/theme/app_colors.dart';

class SebhaHeadPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;
    final paint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          AppColors.beadHighlight,
          AppColors.primaryGold,
          AppColors.beadShadow,
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.save();
    canvas.translate(centerX, size.height * 0.65);
    canvas.rotate(0.42);

    canvas.drawCircle(const Offset(0, 4), 13, paint);

    final neckPath = Path()
      ..moveTo(-9, -4)
      ..lineTo(-7, -34)
      ..lineTo(7, -34)
      ..lineTo(9, -4)
      ..close();
    canvas.drawPath(neckPath, paint);

    for (final dx in [-6.5, 0.0, 6.5]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(dx, -40), width: 4.5, height: 14),
          const Radius.circular(2),
        ),
        paint,
      );
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class SebhaRingPainter extends CustomPainter {
  const SebhaRingPainter({this.beadCount = 33});

  final int beadCount;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final ringRadius = (math.min(size.width, size.height) / 2) - 18;
    const beadRadius = 13.5;

    for (var i = 0; i < beadCount; i++) {
      final angle = -math.pi / 2 + (2 * math.pi * i / beadCount);
      final beadCenter = Offset(
        center.dx + ringRadius * math.cos(angle),
        center.dy + ringRadius * math.sin(angle),
      );

      final beadRect = Rect.fromCircle(center: beadCenter, radius: beadRadius);
      final paint = Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.35, -0.35),
          radius: 0.85,
          colors: [
            AppColors.beadHighlight,
            AppColors.primaryGold,
            AppColors.beadShadow,
          ],
          stops: [0.0, 0.55, 1.0],
        ).createShader(beadRect);

      canvas.drawCircle(beadCenter, beadRadius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant SebhaRingPainter oldDelegate) =>
      oldDelegate.beadCount != beadCount;
}
