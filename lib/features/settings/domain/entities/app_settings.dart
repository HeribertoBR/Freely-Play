
class AppSettings {
  const AppSettings({
    this.themeMode = 'dark',
    this.dynamicColor = false,
    this.gaplessPlayback = true,
    this.audioQuality = 'high',
  });

  final String themeMode;
  final bool dynamicColor;
  final bool gaplessPlayback;
  final String audioQuality;

  AppSettings copyWith({
    String? themeMode,
    bool? dynamicColor,
    bool? gaplessPlayback,
    String? audioQuality,
  }) {
    return AppSettings(
      themeMode: themeMode ?? this.themeMode,
      dynamicColor: dynamicColor ?? this.dynamicColor,
      gaplessPlayback: gaplessPlayback ?? this.gaplessPlayback,
      audioQuality: audioQuality ?? this.audioQuality,
    );
  }
}
