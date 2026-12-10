import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:islami/core/theme/app_colors.dart';

class SplashMosqueLogoPainter extends CustomPainter {
  const SplashMosqueLogoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w / 2;

    final goldGradient = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColors.beadHighlight,
          AppColors.primaryGold,
          AppColors.beadShadow,
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h));

    final crescentPath = Path.combine(
      PathOperation.difference,
      Path()
        ..addOval(
          Rect.fromCenter(
            center: Offset(cx, h * 0.56),
            width: w * 0.88,
            height: h * 0.72,
          ),
        ),
      Path()
        ..addOval(
          Rect.fromCenter(
            center: Offset(cx, h * 0.44),
            width: w * 0.76,
            height: h * 0.66,
          ),
        ),
    );
    canvas.drawPath(crescentPath, goldGradient);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - 66, h * 0.30, 22, h * 0.36),
        const Radius.circular(3),
      ),
      goldGradient,
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx - 55, h * 0.27), width: 28, height: 22),
      goldGradient,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx + 44, h * 0.30, 22, h * 0.36),
        const Radius.circular(3),
      ),
      goldGradient,
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx + 55, h * 0.27), width: 28, height: 22),
      goldGradient,
    );

    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx, h * 0.38), width: 72, height: 48),
      goldGradient,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cx - 34, h * 0.46, 68, h * 0.26),
        const Radius.circular(4),
      ),
      goldGradient,
    );

    final doorPaint = Paint()..color = AppColors.darkBackground;
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(cx - 11, h * 0.57, 22, h * 0.16),
        topLeft: const Radius.circular(11),
        topRight: const Radius.circular(11),
      ),
      doorPaint,
    );

    for (final pos in [
      Offset(cx - 55, h * 0.16),
      Offset(cx, h * 0.19),
      Offset(cx + 55, h * 0.16),
    ]) {
      final miniCrescent = Path.combine(
        PathOperation.difference,
        Path()..addOval(Rect.fromCircle(center: pos, radius: 6)),
        Path()
          ..addOval(
            Rect.fromCircle(center: pos.translate(2, -2), radius: 5),
          ),
      );
      canvas.drawPath(miniCrescent, goldGradient);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class SplashRosettePainter extends CustomPainter {
  const SplashRosettePainter({this.petals = 10});

  final int petals;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) * 0.44;
    final paint = Paint()
      ..color = AppColors.primaryGold.withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    for (var i = 0; i < petals; i++) {
      final angle = (2 * math.pi / petals) * i;
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(angle);
      final petal = Path()
        ..moveTo(0, 0)
        ..quadraticBezierTo(radius * 0.35, -radius * 0.35, radius, 0)
        ..quadraticBezierTo(radius * 0.35, radius * 0.35, 0, 0);
      canvas.drawPath(petal, paint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant SplashRosettePainter oldDelegate) =>
      oldDelegate.petals != petals;
}
