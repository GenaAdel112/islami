import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/theme/app_colors.dart';
import 'package:islami/core/widgets/ornamental_decorations.dart';
import 'package:islami/core/widgets/tab_background.dart';
import 'package:islami/features/hadith/data/hadith_model.dart';
import 'package:islami/features/hadith/presentation/hadeth_details_screen.dart';

class HadithTab extends StatefulWidget {
  const HadithTab({super.key});

  @override
  State<HadithTab> createState() => _HadithTabState();
}

class _HadithTabState extends State<HadithTab> {
  final PageController _pageController = PageController(viewportFraction: 0.78);
  int _activeIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TabBackground(
      backgroundAsset: AppAssets.hadethBg,
      child: Padding(
        padding: const EdgeInsets.only(top: 12, bottom: 20),
        child: PageView.builder(
          controller: _pageController,
          itemCount: defaultHadithList.length,
          onPageChanged: (index) => setState(() => _activeIndex = index),
          itemBuilder: (context, index) {
            final hadith = defaultHadithList[index];
            final isActive = index == _activeIndex;
            return AnimatedPadding(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              padding: EdgeInsets.symmetric(
                horizontal: 8,
                vertical: isActive ? 0 : 18,
              ),
              child: _HadithCard(
                hadith: hadith,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => HadithDetailsScreen(hadith: hadith),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

class _HadithCard extends StatelessWidget {
  const _HadithCard({
    required this.hadith,
    required this.onTap,
  });

  final HadithModel hadith;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
              height: 85,
              child: CustomPaint(
                painter: BottomMosqueSilhouettePainter(
                  color: AppColors.darkBackground.withValues(alpha: 0.20),
                ),
              ),
            ),
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const CustomPaint(
                        size: Size(62, 62),
                        painter: OrnamentalCornerPainter(
                          color: AppColors.darkBackground,
                        ),
                      ),
                      Text(
                        hadith.title,
                        textDirection: TextDirection.rtl,
                        style: const TextStyle(
                          color: AppColors.darkBackground,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const CustomPaint(
                        size: Size(62, 62),
                        painter: OrnamentalCornerPainter(
                          color: AppColors.darkBackground,
                          flipHorizontal: true,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(18, 0, 18, 24),
                    child: Text(
                      hadith.content,
                      textDirection: TextDirection.rtl,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppColors.darkBackground,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        height: 1.65,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
