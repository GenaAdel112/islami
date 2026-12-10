class RadioItem {
  const RadioItem({
    required this.title,
    this.isPlaying = false,
    this.isMuted = false,
  });

  final String title;
  final bool isPlaying;
  final bool isMuted;

  RadioItem copyWith({
    bool? isPlaying,
    bool? isMuted,
  }) {
    return RadioItem(
      title: title,
      isPlaying: isPlaying ?? this.isPlaying,
      isMuted: isMuted ?? this.isMuted,
    );
  }
}

const List<RadioItem> defaultRadioStations = [
  RadioItem(title: 'Radio Ibrahim Al-Akdar'),
  RadioItem(title: 'Radio Al-Qaria Yassen', isPlaying: true, isMuted: true),
  RadioItem(title: 'Radio Ahmed Al-trabulsi'),
  RadioItem(title: 'Radio Addokali Mohammad Alalim'),
];

const List<RadioItem> defaultReciters = [
  RadioItem(title: 'Ibrahim Al-Akdar'),
  RadioItem(title: 'Akram Alalaqmi', isPlaying: true, isMuted: true),
  RadioItem(title: 'Majed Al-Enezi'),
  RadioItem(title: 'Malik shaibat Alhamed'),
];
