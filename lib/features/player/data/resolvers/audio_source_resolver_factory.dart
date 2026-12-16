import '../../domain/contracts/audio_source_resolver.dart';
import '../../domain/entities/track.dart';

class AudioSourceResolverFactory {
  AudioSourceResolverFactory({
    required AudioSourceResolver localResolver,
    required AudioSourceResolver youtubeMusicResolver,
  }) : _localResolver = localResolver,
       _youtubeMusicResolver = youtubeMusicResolver;

  final AudioSourceResolver _localResolver;
  final AudioSourceResolver _youtubeMusicResolver;

  AudioSourceResolver getResolver(Track track) {
    switch (track.sourceType) {
      case TrackSourceType.local:
        return _localResolver;

      case TrackSourceType.youtubeMusic:
        return _youtubeMusicResolver;
    }
  }
}