import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../data/repositories/settings_repository.dart';
import '../../domain/entities/app_settings.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository();
});

final settingsProvider = StateNotifierProvider<SettingsNotifier, AppSettings>((
  ref,
) {
  final repository = ref.watch(settingsRepositoryProvider);

  return SettingsNotifier(repository);
});

class SettingsNotifier extends StateNotifier<AppSettings> {
  SettingsNotifier(this._repository) : super(const AppSettings()) {
    loadSettings();
  }

  final SettingsRepository _repository;

  Future<void> loadSettings() async {
    final settings = await _repository.loadSettings();
    state = settings;
  }

  Future<void> updateSettings(AppSettings settings) async {
    state = settings;
    await _repository.saveSettings(settings);
  }

  Future<void> updateTheme(String themeMode) async {
    await updateSettings(state.copyWith(themeMode: themeMode));
  }

  Future<void> updateDynamicColor(bool enabled) async {
    await updateSettings(state.copyWith(dynamicColor: enabled));
  }

  Future<void> updateGaplessPlayback(bool enabled) async {
    await updateSettings(state.copyWith(gaplessPlayback: enabled));
  }

  Future<void> updateAudioQuality(String quality) async {
    await updateSettings(state.copyWith(audioQuality: quality));
  }

  Future<void> updateResumePlayback(bool enabled) async {
    await updateSettings(state.copyWith(resumePlayback: enabled));
  }

  Future<void> updateMusicProvider(String providerId) async {
    await updateSettings(state.copyWith(selectedMusicProviderId: providerId));
  }
}
