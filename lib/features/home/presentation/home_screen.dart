import 'package:flutter/material.dart';
import 'package:islami/core/theme/app_colors.dart';
import 'package:islami/features/hadith/presentation/hadeth_screen.dart';
import 'package:islami/features/home/presentation/widgets/islami_nav_icons.dart';
import 'package:islami/features/quran/presentation/quran_tab.dart';
import 'package:islami/features/radio/presentation/radio_screen.dart';
import 'package:islami/features/sebha/presentation/sebha_screen.dart';
import 'package:islami/features/time/presentation/time_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  static const List<Widget> _tabs = [
    QuranTab(),
    HadithTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: IndexedStack(
        index: _currentIndex,
        children: _tabs,
      ),
      bottomNavigationBar: _IslamiBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}

class _IslamiBottomNavBar extends StatelessWidget {
  const _IslamiBottomNavBar({
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const List<({String label, NavIconType icon})> _items = [
    (label: 'Quran', icon: NavIconType.quran),
    (label: 'Hadith', icon: NavIconType.hadith),
    (label: 'Sebha', icon: NavIconType.sebha),
    (label: 'Radio', icon: NavIconType.radio),
    (label: 'Time', icon: NavIconType.time),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primaryGold,
      padding: EdgeInsets.only(
        top: 8,
        bottom: MediaQuery.paddingOf(context).bottom + 8,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(_items.length, (index) {
          final item = _items[index];
          final isSelected = index == currentIndex;
          return GestureDetector(
            key: ValueKey('nav_${item.label.toLowerCase()}'),
            behavior: HitTestBehavior.opaque,
            onTap: () => onTap(index),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.navPillOverlay
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: IslamiNavIcon(
                    type: item.icon,
                    size: 24,
                    color: isSelected
                        ? AppColors.white
                        : AppColors.darkBackground,
                  ),
                ),
                if (isSelected) ...[
                  const SizedBox(height: 3),
                  Text(
                    item.label,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ],
            ),
          );
        }),
      ),
    );
  }
}
