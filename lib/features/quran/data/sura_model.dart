class SuraModel {
  const SuraModel({
    required this.number,
    required this.englishName,
    required this.arabicName,
    required this.versesCount,
    required this.verses,
  });

  final int number;
  final String englishName;
  final String arabicName;
  final int versesCount;
  final List<String> verses;
}

const List<String> _fatihaVerses = [
  'بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ',
  'الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ',
  'الرَّحْمَنِ الرَّحِيمِ',
  'مَالِكِ يَوْمِ الدِّينِ',
  'إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ',
  'اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ',
  'صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّينَ',
];

const List<SuraModel> defaultSurasList = [
  SuraModel(
    number: 1,
    englishName: 'Al-Fatiha',
    arabicName: 'الفاتحه',
    versesCount: 7,
    verses: _fatihaVerses,
  ),
  SuraModel(
    number: 2,
    englishName: 'Al-Baqarah',
    arabicName: 'البقرة',
    versesCount: 286,
    verses: [
      'الم',
      'ذَٰلِكَ الْكِتَابُ لَا رَيْبَ ۛ فِيهِ ۛ هُدًى لِّلْمُتَّقِينَ',
      'الَّذِينَ يُؤْمِنُونَ بِالْغَيْبِ وَيُقِيمُونَ الصَّلَاةَ وَمِمَّا رَزَقْنَاهُمْ يُنفِقُونَ',
    ],
  ),
  SuraModel(
    number: 3,
    englishName: 'Aal-E-Imran',
    arabicName: 'آل عمران',
    versesCount: 200,
    verses: [
      'الم',
      'اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ',
      'نَزَّلَ عَلَيْكَ الْكِتَابَ بِالْحَقِّ مُصَدِّقًا لِّمَا بَيْنَ يَدَيْهِ',
    ],
  ),
  SuraModel(
    number: 4,
    englishName: 'An-Nisa',
    arabicName: 'النساء',
    versesCount: 176,
    verses: [
      'يَا أَيُّهَا النَّاسُ اتَّقُوا رَبَّكُمُ الَّذِي خَلَقَكُم مِّن نَّفْسٍ وَاحِدَةٍ',
    ],
  ),
  SuraModel(
    number: 5,
    englishName: "Al-Ma'idah",
    arabicName: 'المائدة',
    versesCount: 120,
    verses: [
      'يَا أَيُّهَا الَّذِينَ آمَنُوا أَوْفُوا بِالْعُقُودِ',
    ],
  ),
  SuraModel(
    number: 21,
    englishName: 'Al-Anbiya',
    arabicName: 'الأنبياء',
    versesCount: 112,
    verses: [
      'اقْتَرَبَ لِلنَّاسِ حِسَابُهُمْ وَهُمْ فِي غَفْلَةٍ مُّعْرِضُونَ',
    ],
  ),
];
