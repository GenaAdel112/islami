import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/theme/app_colors.dart';

enum AzkarType { evening, morning, waking, sleeping }

class AzkarCard extends StatelessWidget {
  const AzkarCard({
    super.key,
    required this.title,
    required this.type,
  });

  final String title;
  final AzkarType type;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.darkBackground,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primaryGold, width: 1.8),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      child: Column(
        children: [
          Expanded(
            child: _buildIllustration(),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIllustration() {
    switch (type) {
      case AzkarType.evening:
        return Image.asset(AppAssets.eveningAzkar, fit: BoxFit.contain);
      case AzkarType.morning:
        return Image.asset(AppAssets.morningAzkar, fit: BoxFit.contain);
      case AzkarType.waking:
        return Image.asset(AppAssets.morningAzkar, fit: BoxFit.contain);
      case AzkarType.sleeping:
        return Image.asset(AppAssets.eveningAzkar, fit: BoxFit.contain);
    }
  }
}
