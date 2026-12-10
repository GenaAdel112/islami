import 'package:flutter/material.dart';

class OrnamentalCornerPainter extends CustomPainter {
  const OrnamentalCornerPainter({
    required this.color,
    this.flipHorizontal = false,
  });

  final Color color;
  final bool flipHorizontal;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;

    canvas.save();
    if (flipHorizontal) {
      canvas.translate(size.width, 0);
      canvas.scale(-1, 1);
    }

    final w = size.width;
    final h = size.height;

    final path = Path()
      ..moveTo(4, 4)
      ..lineTo(w * 0.85, 4)
      ..moveTo(4, 4)
      ..lineTo(4, h * 0.85)
      ..moveTo(12, 12)
      ..quadraticBezierTo(w * 0.45, 8, w * 0.65, 22)
      ..quadraticBezierTo(w * 0.35, h * 0.35, 22, h * 0.65)
      ..quadraticBezierTo(8, h * 0.45, 12, 12);

    canvas.drawPath(path, paint);
    canvas.drawCircle(const Offset(18, 18), 4, paint);
    canvas.drawCircle(Offset(w * 0.42, 14), 3, paint);
    canvas.drawCircle(Offset(14, h * 0.42), 3, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant OrnamentalCornerPainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.flipHorizontal != flipHorizontal;
}

class BottomMosqueSilhouettePainter extends CustomPainter {
  const BottomMosqueSilhouettePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final w = size.width;
    final h = size.height;
    final cx = w / 2;

    final path = Path()
      ..moveTo(0, h)
      ..lineTo(0, h * 0.72)
      ..lineTo(w * 0.08, h * 0.72)
      ..lineTo(w * 0.08, h * 0.42)
      ..lineTo(w * 0.10, h * 0.28)
      ..lineTo(w * 0.12, h * 0.42)
      ..lineTo(w * 0.12, h * 0.68)
      ..quadraticBezierTo(w * 0.18, h * 0.45, w * 0.24, h * 0.68)
      ..lineTo(w * 0.28, h * 0.68)
      ..lineTo(w * 0.28, h * 0.24)
      ..lineTo(w * 0.30, h * 0.12)
      ..lineTo(w * 0.32, h * 0.24)
      ..lineTo(w * 0.32, h * 0.60)
      ..quadraticBezierTo(w * 0.38, h * 0.42, w * 0.42, h * 0.60)
      ..quadraticBezierTo(cx, h * 0.06, w * 0.58, h * 0.60)
      ..quadraticBezierTo(w * 0.62, h * 0.42, w * 0.68, h * 0.60)
      ..lineTo(w * 0.68, h * 0.24)
      ..lineTo(w * 0.70, h * 0.12)
      ..lineTo(w * 0.72, h * 0.24)
      ..lineTo(w * 0.72, h * 0.68)
      ..lineTo(w * 0.76, h * 0.68)
      ..quadraticBezierTo(w * 0.82, h * 0.45, w * 0.88, h * 0.68)
      ..lineTo(w * 0.88, h * 0.42)
      ..lineTo(w * 0.90, h * 0.28)
      ..lineTo(w * 0.92, h * 0.42)
      ..lineTo(w * 0.92, h * 0.72)
      ..lineTo(w, h * 0.72)
      ..lineTo(w, h)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant BottomMosqueSilhouettePainter oldDelegate) =>
      oldDelegate.color != color;
}
