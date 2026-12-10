import 'package:flutter/material.dart';
import 'package:islami/core/theme/app_colors.dart';

class _PrayerSlot {
  const _PrayerSlot({
    required this.name,
    required this.time,
    required this.period,
  });

  final String name;
  final String time;
  final String period;
}

class PrayTimeCard extends StatefulWidget {
  const PrayTimeCard({super.key});

  @override
  State<PrayTimeCard> createState() => _PrayTimeCardState();
}

class _PrayTimeCardState extends State<PrayTimeCard> {
  static const List<_PrayerSlot> _prayers = [
    _PrayerSlot(name: 'Sunrise', time: '01:04', period: 'PM'),
    _PrayerSlot(name: 'Dhuhr', time: '01:01', period: 'PM'),
    _PrayerSlot(name: 'ASR', time: '04:38', period: 'PM'),
    _PrayerSlot(name: 'Maghrib', time: '07:57', period: 'PM'),
    _PrayerSlot(name: 'Isha', time: '09:57', period: 'PM'),
  ];

  late final PageController _pageController;
  int _activeIndex = 2;
  bool _isMuted = true;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      viewportFraction: 0.34,
      initialPage: _activeIndex,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      decoration: BoxDecoration(
        color: AppColors.darkGold,
        borderRadius: BorderRadius.circular(40),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _PrayCardCurvePainter(),
            ),
          ),
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Expanded(
                      child: Text(
                        '16 Jul,\n2024',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          height: 1.35,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Column(
                        children: [
                          Text(
                            'Pray Time',
                            style: TextStyle(
                              color: AppColors.darkBackground
                                  .withValues(alpha: 0.72),
                              fontSize: 19,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'Tuesday',
                            style: TextStyle(
                              color: AppColors.darkBackground,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Expanded(
                      child: Text(
                        '09 Muh,\n1446',
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          height: 1.35,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _prayers.length,
                  onPageChanged: (index) =>
                      setState(() => _activeIndex = index),
                  itemBuilder: (context, index) {
                    final isActive = index == _activeIndex;
                    return AnimatedPadding(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOut,
                      padding: EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: isActive ? 0 : 10,
                      ),
                      child: _PrayerSlotTile(
                        slot: _prayers[index],
                        isActive: isActive,
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 10, 22, 14),
                child: Row(
                  children: [
                    const SizedBox(width: 28),
                    Expanded(
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                          children: [
                            TextSpan(
                              text: 'Next Pray - ',
                              style: TextStyle(
                                color: AppColors.darkBackground
                                    .withValues(alpha: 0.72),
                              ),
                            ),
                            const TextSpan(
                              text: '02:32',
                              style: TextStyle(
                                color: AppColors.darkBackground,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => setState(() => _isMuted = !_isMuted),
                      child: Icon(
                        _isMuted
                            ? Icons.volume_off_rounded
                            : Icons.volume_up_rounded,
                        color: AppColors.darkBackground,
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PrayerSlotTile extends StatelessWidget {
  const _PrayerSlotTile({
    required this.slot,
    required this.isActive,
  });

  final _PrayerSlot slot;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.darkBackground,
            AppColors.bronzeGradientEnd,
          ],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            slot.name,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            slot.time,
            style: TextStyle(
              color: AppColors.white,
              fontSize: isActive ? 28 : 23,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            slot.period,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _PrayCardCurvePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primaryGold
      ..style = PaintingStyle.fill;

    final w = size.width;
    final h = size.height;
    const shoulderY = 74.0;

    final path = Path()
      ..moveTo(0, shoulderY)
      ..lineTo(w * 0.16, shoulderY)
      ..cubicTo(
        w * 0.25,
        shoulderY,
        w * 0.25,
        0,
        w * 0.35,
        0,
      )
      ..lineTo(w * 0.65, 0)
      ..cubicTo(
        w * 0.75,
        0,
        w * 0.75,
        shoulderY,
        w * 0.84,
        shoulderY,
      )
      ..lineTo(w, shoulderY)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
