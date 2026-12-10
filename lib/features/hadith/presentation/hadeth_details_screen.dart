import 'package:flutter/material.dart';
import 'package:islami/core/theme/app_colors.dart';
import 'package:islami/core/widgets/ornamental_decorations.dart';
import 'package:islami/features/hadith/data/hadith_model.dart';

class HadithDetailsScreen extends StatelessWidget {
  const HadithDetailsScreen({
    super.key,
    required this.hadith,
  });

  final HadithModel hadith;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        backgroundColor: AppColors.darkBackground,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.primaryGold),
        title: Text(
          'Hadith ${hadith.number}',
          style: const TextStyle(
            color: AppColors.primaryGold,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const CustomPaint(
                  size: Size(76, 76),
                  painter: OrnamentalCornerPainter(color: AppColors.primaryGold),
                ),
                Text(
                  hadith.title,
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(
                    color: AppColors.primaryGold,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const CustomPaint(
                  size: Size(76, 76),
                  painter: OrnamentalCornerPainter(
                    color: AppColors.primaryGold,
                    flipHorizontal: true,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Text(
                hadith.content,
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.primaryGold,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  height: 1.75,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 90,
            width: double.infinity,
            child: CustomPaint(
              painter: BottomMosqueSilhouettePainter(
                color: AppColors.primaryGold.withValues(alpha: 0.35),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
