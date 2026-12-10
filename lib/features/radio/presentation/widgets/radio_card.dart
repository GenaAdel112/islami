import 'package:flutter/material.dart';
import 'package:islami/core/theme/app_colors.dart';
import 'package:islami/features/radio/data/radio_item.dart';

class RadioCard extends StatelessWidget {
  const RadioCard({
    super.key,
    required this.item,
    required this.onTogglePlay,
    required this.onToggleMute,
  });

  final RadioItem item;
  final VoidCallback onTogglePlay;
  final VoidCallback onToggleMute;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 132,
      decoration: BoxDecoration(
        color: AppColors.primaryGold,
        borderRadius: BorderRadius.circular(20),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 76,
            child: CustomPaint(
              painter: item.isPlaying
                  ? const _WaveformPainter()
                  : const _MosqueSilhouettePainter(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  item.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.darkBackground,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(width: 36),
                    IconButton(
                      onPressed: onTogglePlay,
                      iconSize: 44,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      color: AppColors.darkBackground,
                      icon: Icon(
                        item.isPlaying
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                      ),
                    ),
                    const SizedBox(width: 14),
                    IconButton(
                      onPressed: onToggleMute,
                      iconSize: 28,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      color: AppColors.darkBackground,
                      icon: Icon(
                        item.isMuted
                            ? Icons.volume_off_rounded
                            : Icons.volume_up_rounded,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MosqueSilhouettePainter extends CustomPainter {
  const _MosqueSilhouettePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.darkBackground.withValues(alpha: 0.16)
      ..style = PaintingStyle.fill;

    final w = size.width;
    final h = size.height;
    final cx = w / 2;

    final path = Path()
      ..moveTo(0, h)
      ..lineTo(0, h * 0.72)
      ..lineTo(w * 0.06, h * 0.72)
      ..lineTo(w * 0.06, h * 0.45)
      ..lineTo(w * 0.08, h * 0.32)
      ..lineTo(w * 0.10, h * 0.45)
      ..lineTo(w * 0.10, h * 0.68)
      ..quadraticBezierTo(w * 0.15, h * 0.46, w * 0.20, h * 0.68)
      ..lineTo(w * 0.26, h * 0.68)
      ..lineTo(w * 0.26, h * 0.26)
      ..lineTo(w * 0.28, h * 0.14)
      ..lineTo(w * 0.30, h * 0.26)
      ..lineTo(w * 0.30, h * 0.62)
      ..quadraticBezierTo(w * 0.36, h * 0.44, w * 0.41, h * 0.62)
      // Central dome
      ..quadraticBezierTo(cx, h * 0.06, w * 0.59, h * 0.62)
      ..quadraticBezierTo(w * 0.64, h * 0.44, w * 0.70, h * 0.62)
      ..lineTo(w * 0.70, h * 0.26)
      ..lineTo(w * 0.72, h * 0.14)
      ..lineTo(w * 0.74, h * 0.26)
      ..lineTo(w * 0.74, h * 0.68)
      ..lineTo(w * 0.80, h * 0.68)
      ..quadraticBezierTo(w * 0.85, h * 0.46, w * 0.90, h * 0.68)
      ..lineTo(w * 0.90, h * 0.45)
      ..lineTo(w * 0.92, h * 0.32)
      ..lineTo(w * 0.94, h * 0.45)
      ..lineTo(w * 0.94, h * 0.72)
      ..lineTo(w, h * 0.72)
      ..lineTo(w, h)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _WaveformPainter extends CustomPainter {
  const _WaveformPainter();

  static const List<double> _heights = [
    0.25, 0.45, 0.32, 0.62, 0.40, 0.78, 0.55, 0.92, 0.60, 0.44,
    0.72, 0.50, 0.85, 0.42, 0.66, 0.36, 0.74, 0.58, 0.90, 0.48,
    0.64, 0.38, 0.80, 0.52, 0.88, 0.45, 0.70, 0.35, 0.60, 0.42,
    0.76, 0.50, 0.84, 0.44, 0.62, 0.30, 0.54, 0.36, 0.48, 0.26,
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.darkBackground.withValues(alpha: 0.22)
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;

    final step = size.width / (_heights.length + 1);
    for (var i = 0; i < _heights.length; i++) {
      final x = step * (i + 1);
      final barHeight = size.height * _heights[i];
      canvas.drawLine(
        Offset(x, size.height),
        Offset(x, size.height - barHeight),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
