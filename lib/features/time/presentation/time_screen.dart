import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/theme/app_colors.dart';
import 'package:islami/core/widgets/tab_background.dart';
import 'package:islami/features/time/presentation/widgets/azkar_card.dart';
import 'package:islami/features/time/presentation/widgets/pray_time_card.dart';

class TimeTab extends StatelessWidget {
  const TimeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return TabBackground(
      backgroundAsset: AppAssets.timeBg,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const PrayTimeCard(),
            const SizedBox(height: 18),
            const Text(
              'Azkar',
              style: TextStyle(
                color: AppColors.offWhite,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 14),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.78,
              children: const [
                AzkarCard(
                  title: 'Evening Azkar',
                  type: AzkarType.evening,
                ),
                AzkarCard(
                  title: 'Morning Azkar',
                  type: AzkarType.morning,
                ),
                AzkarCard(
                  title: 'Waking Azkar',
                  type: AzkarType.waking,
                ),
                AzkarCard(
                  title: 'Sleeping Azkar',
                  type: AzkarType.sleeping,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
