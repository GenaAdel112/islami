import 'package:flutter/material.dart';
import 'package:islami/core/theme/app_colors.dart';
import 'package:islami/core/widgets/ornamental_decorations.dart';
import 'package:islami/features/quran/data/sura_model.dart';

class SouraDetailsScreen extends StatelessWidget {
  const SouraDetailsScreen({
    super.key,
    required this.sura,
  });

  final SuraModel sura;

  String get _formattedVerses {
    final buffer = StringBuffer();
    for (var i = 0; i < sura.verses.length; i++) {
      if (i > 0) buffer.write(' ');
      buffer.write('[${i + 1}] ${sura.verses[i]}');
    }
    return buffer.toString();
  }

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
          sura.englishName,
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
                  sura.arabicName,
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
          const SizedBox(height: 14),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Text(
                _formattedVerses,
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.primaryGold,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  height: 1.85,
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
