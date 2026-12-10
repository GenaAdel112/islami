import 'package:flutter/material.dart';
import 'package:islami/core/theme/app_colors.dart';
import 'package:islami/core/widgets/islami_header.dart';

class TabBackground extends StatelessWidget {
  const TabBackground({
    super.key,
    required this.backgroundAsset,
    required this.child,
  });

  final String backgroundAsset;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          backgroundAsset,
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.darkBackground.withValues(alpha: 0.38),
                AppColors.darkBackground.withValues(alpha: 0.65),
                AppColors.darkBackground.withValues(alpha: 0.95),
              ],
              stops: const [0.0, 0.48, 1.0],
            ),
          ),
        ),
        SafeArea(
          bottom: false,
          child: Column(
            children: [
              const IslamiHeader(),
              Expanded(child: child),
            ],
          ),
        ),
      ],
    );
  }
}
