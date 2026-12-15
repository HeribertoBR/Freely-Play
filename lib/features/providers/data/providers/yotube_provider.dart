import '../../domain/contracts/music_provider.dart';
import '../../domain/entities/music_provider_info.dart';

class YouTubeProvider implements MusicProvider {
  @override
  MusicProviderInfo get info => const MusicProviderInfo(
        id: 'youtube',
        name: 'YouTube',
        description: 'Proveedor musical inicial de Freely Play',
        isAvailable: true,
      );

  @override
  Future<bool> initialize() async {
    // La integración real se implementará posteriormente.
    return true;
  }

  @override
  Future<void> dispose() async {
    // Liberación de recursos cuando exista integración real.
  }
}