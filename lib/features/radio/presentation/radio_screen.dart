import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/theme/app_colors.dart';
import 'package:islami/core/widgets/tab_background.dart';
import 'package:islami/features/radio/data/radio_item.dart';
import 'package:islami/features/radio/presentation/widgets/radio_card.dart';

class RadioTab extends StatefulWidget {
  const RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  int _selectedTabIndex = 0;
  late List<RadioItem> _stations;
  late List<RadioItem> _reciters;

  @override
  void initState() {
    super.initState();
    _stations = List<RadioItem>.from(defaultRadioStations);
    _reciters = List<RadioItem>.from(defaultReciters);
  }

  List<RadioItem> get _activeList =>
      _selectedTabIndex == 0 ? _stations : _reciters;

  void _togglePlay(int index) {
    setState(() {
      final list = _activeList;
      final current = list[index];
      list[index] = current.copyWith(isPlaying: !current.isPlaying);
    });
  }

  void _toggleMute(int index) {
    setState(() {
      final list = _activeList;
      final current = list[index];
      list[index] = current.copyWith(isMuted: !current.isMuted);
    });
  }

  @override
  Widget build(BuildContext context) {
    final items = _activeList;

    return TabBackground(
      backgroundAsset: AppAssets.radioBg,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 16),
            _SegmentedToggle(
              selectedIndex: _selectedTabIndex,
              onSelect: (index) => setState(() => _selectedTabIndex = index),
            ),
            const SizedBox(height: 18),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.only(bottom: 20),
                itemCount: items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  return RadioCard(
                    item: items[index],
                    onTogglePlay: () => _togglePlay(index),
                    onToggleMute: () => _toggleMute(index),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SegmentedToggle extends StatelessWidget {
  const _SegmentedToggle({
    required this.selectedIndex,
    required this.onSelect,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 42,
      decoration: BoxDecoration(
        color: AppColors.segmentedBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          _buildSegment(label: 'Radio', index: 0),
          _buildSegment(label: 'Reciters', index: 1),
        ],
      ),
    );
  }

  Widget _buildSegment({required String label, required int index}) {
    final isSelected = selectedIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => onSelect(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primaryGold : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? AppColors.darkBackground : AppColors.white,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
