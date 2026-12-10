import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/theme/app_colors.dart';
import 'package:islami/core/widgets/tab_background.dart';
import 'package:islami/features/sebha/presentation/widgets/sebha_beads_painter.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  static const int _maxCount = 33;
  static const List<String> _azkar = [
    'سبحان الله',
    'الحمد لله',
    'الله أكبر',
  ];

  int _counter = 0;
  int _zekrIndex = 0;
  double _turns = 0;

  void _onSebhaTap() {
    setState(() {
      _turns += 1 / _maxCount;
      _counter++;
      if (_counter >= _maxCount) {
        _counter = 0;
        _zekrIndex = (_zekrIndex + 1) % _azkar.length;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return TabBackground(
      backgroundAsset: AppAssets.sebhaBg,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 12),
            const Text(
              'سَبِّحِ اسْمَ رَبِّكَ الأعلى',
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.white,
                fontSize: 32,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _onSebhaTap,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 62,
                        width: 100,
                        child: CustomPaint(
                          painter: SebhaHeadPainter(),
                        ),
                      ),
                      SizedBox(
                        width: 310,
                        height: 310,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            AnimatedRotation(
                              turns: _turns,
                              duration: const Duration(milliseconds: 220),
                              curve: Curves.easeOut,
                              child: const CustomPaint(
                                size: Size(310, 310),
                                painter: SebhaRingPainter(beadCount: _maxCount),
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  _azkar[_zekrIndex],
                                  textDirection: TextDirection.rtl,
                                  style: const TextStyle(
                                    color: AppColors.white,
                                    fontSize: 34,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 14),
                                Text(
                                  '$_counter',
                                  style: const TextStyle(
                                    color: AppColors.white,
                                    fontSize: 36,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
