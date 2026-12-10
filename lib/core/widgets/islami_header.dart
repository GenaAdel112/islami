import 'package:flutter/material.dart';
import 'package:islami/core/theme/app_colors.dart';

class IslamiHeader extends StatelessWidget {
  const IslamiHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 130,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _MosqueOutlinePainter(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(
              'Islami',
              style: TextStyle(
                color: AppColors.primaryGold,
                fontSize: 44,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.5,
                height: 1.0,
                shadows: [
                  Shadow(
                    color: AppColors.darkBackground.withValues(alpha: 0.7),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MosqueOutlinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primaryGold.withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final centerX = size.width / 2;
    final baseY = size.height - 6;

    final path = Path()
      // Left outer minaret & small dome
      ..moveTo(centerX - 135, baseY)
      ..lineTo(centerX - 135, baseY - 26)
      ..quadraticBezierTo(centerX - 125, baseY - 38, centerX - 115, baseY - 26)
      ..lineTo(centerX - 115, baseY - 12)
      ..lineTo(centerX - 102, baseY - 12)
      // Left tall minaret
      ..lineTo(centerX - 102, baseY - 68)
      ..lineTo(centerX - 96, baseY - 78)
      ..lineTo(centerX - 90, baseY - 68)
      ..lineTo(centerX - 90, baseY - 28)
      // Left side dome
      ..quadraticBezierTo(centerX - 74, baseY - 52, centerX - 58, baseY - 28)
      // Center grand dome
      ..quadraticBezierTo(centerX - 48, baseY - 82, centerX, baseY - 92)
      ..lineTo(centerX, baseY - 106)
      ..moveTo(centerX, baseY - 92)
      ..quadraticBezierTo(centerX + 48, baseY - 82, centerX + 58, baseY - 28)
      // Right side dome
      ..quadraticBezierTo(centerX + 74, baseY - 52, centerX + 90, baseY - 28)
      // Right tall minaret
      ..lineTo(centerX + 90, baseY - 68)
      ..lineTo(centerX + 96, baseY - 78)
      ..lineTo(centerX + 102, baseY - 68)
      ..lineTo(centerX + 102, baseY - 12)
      ..lineTo(centerX + 115, baseY - 12)
      // Right outer small dome
      ..lineTo(centerX + 115, baseY - 26)
      ..quadraticBezierTo(centerX + 125, baseY - 38, centerX + 135, baseY - 26)
      ..lineTo(centerX + 135, baseY);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
