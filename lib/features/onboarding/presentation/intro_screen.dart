import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/theme/app_colors.dart';
import 'package:islami/core/widgets/islami_header.dart';
import 'package:islami/features/home/presentation/home_screen.dart';

class _IntroPageData {
  const _IntroPageData({
    required this.title,
    this.subtitle,
    required this.imageAsset,
  });

  final String title;
  final String? subtitle;
  final String imageAsset;
}

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  static const List<_IntroPageData> _pages = [
    _IntroPageData(
      title: 'Welcome To Islmi App',
      imageAsset: AppAssets.intro1,
    ),
    _IntroPageData(
      title: 'Welcome To Islami',
      subtitle: 'We Are Very Excited To Have You In Our Community',
      imageAsset: AppAssets.intro2,
    ),
    _IntroPageData(
      title: 'Reading the Quran',
      subtitle: 'Read, and your Lord is the Most Generous',
      imageAsset: AppAssets.intro3,
    ),
    _IntroPageData(
      title: 'Bearish',
      subtitle: 'Praise the name of your Lord, the Most High',
      imageAsset: AppAssets.intro4,
    ),
    _IntroPageData(
      title: 'Holy Quran Radio',
      subtitle:
          'You can listen to the Holy Quran Radio through the application for free and easily',
      imageAsset: AppAssets.intro5,
    ),
  ];

  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goNext() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOut,
      );
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const HomeScreen()),
      );
    }
  }

  void _goBack() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _currentPage == _pages.length - 1;

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: SafeArea(
        child: Column(
          children: [
            const IslamiHeader(),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) =>
                    _IntroPageContent(data: _pages[index]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 18),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 68,
                    child: _currentPage > 0
                        ? TextButton(
                            onPressed: _goBack,
                            child: const Text(
                              'Back',
                              style: TextStyle(
                                color: AppColors.primaryGold,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(_pages.length, (index) {
                      final active = index == _currentPage;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 7,
                        width: active ? 18 : 7,
                        decoration: BoxDecoration(
                          color: active
                              ? AppColors.primaryGold
                              : AppColors.white.withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      );
                    }),
                  ),
                  SizedBox(
                    width: 68,
                    child: TextButton(
                      onPressed: _goNext,
                      child: Text(
                        isLast ? 'Finish' : 'Next',
                        style: const TextStyle(
                          color: AppColors.primaryGold,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IntroPageContent extends StatelessWidget {
  const _IntroPageContent({required this.data});

  final _IntroPageData data;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          const SizedBox(height: 12),
          Expanded(
            child: Image.asset(
              data.imageAsset,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            data.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.primaryGold,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (data.subtitle != null) ...[
            const SizedBox(height: 14),
            Text(
              data.subtitle!,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.primaryGold,
                fontSize: 16,
                fontWeight: FontWeight.w700,
                height: 1.4,
              ),
            ),
          ],
          const SizedBox(height: 28),
        ],
      ),
    );
  }
}
