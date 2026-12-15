import '../entities/music_provider_info.dart';

abstract class MusicProvider {
  MusicProviderInfo get info;

  Future<bool> initialize();

  Future<void> dispose();
}