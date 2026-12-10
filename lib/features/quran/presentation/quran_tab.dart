import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/theme/app_colors.dart';
import 'package:islami/core/widgets/tab_background.dart';
import 'package:islami/features/quran/data/sura_model.dart';
import 'package:islami/features/quran/presentation/soura_details_screen.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  final List<SuraModel> _mostRecently = [
    defaultSurasList[5], // Al-Anbiya
    defaultSurasList[0], // Al-Fatiha
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<SuraModel> get _filteredSuras {
    if (_query.trim().isEmpty) return defaultSurasList;
    final lower = _query.trim().toLowerCase();
    return defaultSurasList.where((sura) {
      return sura.englishName.toLowerCase().contains(lower) ||
          sura.arabicName.contains(_query.trim());
    }).toList();
  }

  void _openSura(SuraModel sura) {
    setState(() {
      _mostRecently.removeWhere((item) => item.number == sura.number);
      _mostRecently.insert(0, sura);
    });
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SouraDetailsScreen(sura: sura),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final suras = _filteredSuras;

    return TabBackground(
      backgroundAsset: AppAssets.quranBg,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _query = value),
              style: const TextStyle(color: AppColors.white),
              cursorColor: AppColors.primaryGold,
              decoration: InputDecoration(
                hintText: 'Sura Name',
                hintStyle: const TextStyle(
                  color: AppColors.offWhite,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
                prefixIcon: const Icon(
                  Icons.menu_book_rounded,
                  color: AppColors.primaryGold,
                ),
                filled: true,
                fillColor: AppColors.darkBackground.withValues(alpha: 0.7),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: AppColors.primaryGold,
                    width: 1.2,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: AppColors.primaryGold,
                    width: 1.8,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (_query.trim().isEmpty) ...[
              const Text(
                'Most Recently',
                style: TextStyle(
                  color: AppColors.offWhite,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 142,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _mostRecently.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final sura = _mostRecently[index];
                    return _MostRecentCard(
                      sura: sura,
                      onTap: () => _openSura(sura),
                    );
                  },
                ),
              ),
              const SizedBox(height: 14),
            ],
            const Text(
              'Suras List',
              style: TextStyle(
                color: AppColors.offWhite,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.only(bottom: 16),
                itemCount: suras.length,
                separatorBuilder: (_, _) => Divider(
                  color: AppColors.white.withValues(alpha: 0.35),
                  indent: 40,
                  endIndent: 40,
                ),
                itemBuilder: (context, index) {
                  final sura = suras[index];
                  return _SuraListTile(
                    sura: sura,
                    onTap: () => _openSura(sura),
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

class _MostRecentCard extends StatelessWidget {
  const _MostRecentCard({
    required this.sura,
    required this.onTap,
  });

  final SuraModel sura;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 270,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.primaryGold,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    sura.englishName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.darkBackground,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    sura.arabicName,
                    textDirection: TextDirection.rtl,
                    style: const TextStyle(
                      color: AppColors.darkBackground,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    '${sura.versesCount} Verses',
                    style: const TextStyle(
                      color: AppColors.darkBackground,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            Image.asset(
              AppAssets.mostRecentQuran,
              width: 112,
              height: 112,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }
}

class _SuraListTile extends StatelessWidget {
  const _SuraListTile({
    required this.sura,
    required this.onTap,
  });

  final SuraModel sura;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                const Icon(
                  Icons.brightness_low_rounded,
                  size: 52,
                  color: AppColors.white,
                ),
                Text(
                  '${sura.number}',
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sura.englishName,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${sura.versesCount} Verses',
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              sura.arabicName,
              textDirection: TextDirection.rtl,
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
