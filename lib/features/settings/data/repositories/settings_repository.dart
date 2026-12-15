import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/entities/app_settings.dart';

class SettingsRepository {
  static const String _themeModeKey = 'theme_mode';
  static const String _dynamicColorKey = 'dynamic_color';
  static const String _gaplessPlaybackKey = 'gapless_playback';
  static const String _audioQualityKey = 'audio_quality';
  static const String _resumePlaybackKey = 'resume_playback';
  static const String _selectedMusicProviderKey = 'selected_music_provider';

  Future<AppSettings> loadSettings() async {
    final preferences = await SharedPreferences.getInstance();

    return AppSettings(
      themeMode: preferences.getString(_themeModeKey) ?? 'dark',
      dynamicColor: preferences.getBool(_dynamicColorKey) ?? false,
      gaplessPlayback: preferences.getBool(_gaplessPlaybackKey) ?? true,
      audioQuality: preferences.getString(_audioQualityKey) ?? 'high',
      resumePlayback: preferences.getBool(_resumePlaybackKey) ?? true,
      selectedMusicProviderId:
          preferences.getString(_selectedMusicProviderKey) ?? 'youtube',
    );
  }

  Future<void> saveSettings(AppSettings settings) async {
    final preferences = await SharedPreferences.getInstance();

    await preferences.setString(_themeModeKey, settings.themeMode);

    await preferences.setBool(_dynamicColorKey, settings.dynamicColor);

    await preferences.setBool(_gaplessPlaybackKey, settings.gaplessPlayback);

    await preferences.setString(_audioQualityKey, settings.audioQuality);

    await preferences.setBool(_resumePlaybackKey, settings.resumePlayback);

    await preferences.setString(
      _selectedMusicProviderKey,
      settings.selectedMusicProviderId,
    );
  }
}
