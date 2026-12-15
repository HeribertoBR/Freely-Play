
class AppSettings {
  const AppSettings({
    this.themeMode = 'dark',
    this.dynamicColor = false,
    this.gaplessPlayback = true,
    this.audioQuality = 'high',
    this.resumePlayback = true,
    this.selectedMusicProviderId = 'youtube',
  });

  final String themeMode;
  final bool dynamicColor;
  final bool gaplessPlayback;
  final String audioQuality;
  final bool resumePlayback;
  final String selectedMusicProviderId;

  AppSettings copyWith({
    String? themeMode,
    bool? dynamicColor,
    bool? gaplessPlayback,
    String? audioQuality,
    bool? resumePlayback,
    String? selectedMusicProviderId,
  }) {
    return AppSettings(
      themeMode: themeMode ?? this.themeMode,
      dynamicColor: dynamicColor ?? this.dynamicColor,
      gaplessPlayback: gaplessPlayback ?? this.gaplessPlayback,
      audioQuality: audioQuality ?? this.audioQuality,
      resumePlayback: resumePlayback ?? this.resumePlayback,
      selectedMusicProviderId: selectedMusicProviderId ?? this.selectedMusicProviderId,
    );
  }
}
