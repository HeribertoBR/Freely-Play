import '../../domain/contracts/music_provider.dart';
import '../../domain/entities/music_provider_info.dart';

class ProviderRegistry {
  ProviderRegistry({
    required List<MusicProvider> providers,
  }) : _providers = {
          for (final provider in providers)
            provider.info.id: provider,
        };

  final Map<String, MusicProvider> _providers;

  List<MusicProviderInfo> get availableProviders {
    return _providers.values
        .map((provider) => provider.info)
        .toList(growable: false);
  }

  MusicProvider? getProvider(String id) {
    return _providers[id];
  }

  bool contains(String id) {
    return _providers.containsKey(id);
  }
}