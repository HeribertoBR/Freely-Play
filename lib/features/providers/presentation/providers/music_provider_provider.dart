import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/providers/yotube_provider.dart';
import '../../data/registry/provider_registry.dart';

final providerRegistryProvider = Provider<ProviderRegistry>((ref) {
  return ProviderRegistry(
    providers: [
      YouTubeProvider(),
    ],
  );
});