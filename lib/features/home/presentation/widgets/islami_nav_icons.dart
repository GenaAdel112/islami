import 'dart:math' as math;
import 'package:flutter/material.dart';

enum NavIconType { quran, hadith, sebha, radio, time }

class IslamiNavIcon extends StatelessWidget {
  const IslamiNavIcon({
    super.key,
    required this.type,
    required this.color,
    this.size = 24,
  });

  final NavIconType type;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _IslamiNavIconPainter(type: type, color: color),
      ),
    );
  }
}

class _IslamiNavIconPainter extends CustomPainter {
  const _IslamiNavIconPainter({required this.type, required this.color});

  final NavIconType type;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    final strokePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.9
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    switch (type) {
      case NavIconType.quran:
        // Closed Quran book with spine and crescent
        canvas.drawRRect(
          RRect.fromRectAndCorners(
            Rect.fromLTWH(w * 0.18, h * 0.10, w * 0.64, h * 0.80),
            topLeft: const Radius.circular(3),
            bottomLeft: const Radius.circular(3),
            topRight: const Radius.circular(4),
            bottomRight: const Radius.circular(4),
          ),
          strokePaint,
        );
        canvas.drawLine(
          Offset(w * 0.28, h * 0.10),
          Offset(w * 0.28, h * 0.90),
          strokePaint,
        );
        final crescent = Path.combine(
          PathOperation.difference,
          Path()
            ..addOval(
              Rect.fromCircle(
                center: Offset(w * 0.56, h * 0.48),
                radius: w * 0.16,
              ),
            ),
          Path()
            ..addOval(
              Rect.fromCircle(
                center: Offset(w * 0.62, h * 0.44),
                radius: w * 0.13,
              ),
            ),
        );
        canvas.drawPath(crescent, fillPaint);
        canvas.drawCircle(Offset(w * 0.61, h * 0.46), 1.6, fillPaint);

      case NavIconType.hadith:
        final leftPage = Path()
          ..moveTo(w * 0.50, h * 0.26)
          ..quadraticBezierTo(w * 0.30, h * 0.16, w * 0.12, h * 0.22)
          ..lineTo(w * 0.12, h * 0.78)
          ..quadraticBezierTo(w * 0.30, h * 0.72, w * 0.50, h * 0.84)
          ..close();
        final rightPage = Path()
          ..moveTo(w * 0.50, h * 0.26)
          ..quadraticBezierTo(w * 0.70, h * 0.16, w * 0.88, h * 0.22)
          ..lineTo(w * 0.88, h * 0.78)
          ..quadraticBezierTo(w * 0.70, h * 0.72, w * 0.50, h * 0.84)
          ..close();
        canvas.drawPath(leftPage, fillPaint);
        canvas.drawPath(rightPage, fillPaint);

      case NavIconType.sebha:
        final center = Offset(w * 0.46, h * 0.48);
        final rx = w * 0.30;
        final ry = h * 0.28;
        const dots = 12;
        for (var i = 0; i < dots; i++) {
          final angle = -math.pi / 4 + (2 * math.pi * i / dots);
          final dx = center.dx + rx * math.cos(angle) - (ry * 0.25 * math.sin(angle));
          final dy = center.dy + ry * math.sin(angle);
          canvas.drawCircle(Offset(dx, dy), 1.7, fillPaint);
        }
        canvas.drawLine(
          Offset(w * 0.66, h * 0.64),
          Offset(w * 0.78, h * 0.86),
          strokePaint,
        );
        canvas.drawLine(
          Offset(w * 0.70, h * 0.60),
          Offset(w * 0.86, h * 0.78),
          strokePaint,
        );

      case NavIconType.radio:
        canvas.drawLine(
          Offset(w * 0.28, h * 0.32),
          Offset(w * 0.52, h * 0.10),
          strokePaint,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.10, h * 0.32, w * 0.80, h * 0.54),
            const Radius.circular(5),
          ),
          fillPaint,
        );
        final cutoutPaint = Paint()
          ..color = color.computeLuminance() > 0.5
              ? const Color(0xFF4A4030)
              : const Color(0xFFE2BE7F)
          ..style = PaintingStyle.fill;
        canvas.drawCircle(Offset(w * 0.34, h * 0.59), w * 0.13, cutoutPaint);
        canvas.drawCircle(Offset(w * 0.66, h * 0.51), 2.0, cutoutPaint);
        canvas.drawCircle(Offset(w * 0.76, h * 0.51), 2.0, cutoutPaint);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.62, h * 0.64, w * 0.18, 3.2),
            const Radius.circular(1.5),
          ),
          cutoutPaint,
        );

      case NavIconType.time:
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.12, h * 0.12, w * 0.76, h * 0.76),
            const Radius.circular(6),
          ),
          fillPaint,
        );
        final barPaint = Paint()
          ..color = color.computeLuminance() > 0.5
              ? const Color(0xFF4A4030)
              : const Color(0xFFE2BE7F)
          ..strokeWidth = 2.6
          ..strokeCap = StrokeCap.round;
        canvas.drawLine(
          Offset(w * 0.32, h * 0.42),
          Offset(w * 0.32, h * 0.70),
          barPaint,
        );
        canvas.drawLine(
          Offset(w * 0.50, h * 0.30),
          Offset(w * 0.50, h * 0.70),
          barPaint,
        );
        canvas.drawLine(
          Offset(w * 0.68, h * 0.50),
          Offset(w * 0.68, h * 0.70),
          barPaint,
        );
    }
  }

  @override
  bool shouldRepaint(covariant _IslamiNavIconPainter oldDelegate) =>
      oldDelegate.type != type || oldDelegate.color != color;
}
