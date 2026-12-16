import '../../domain/contracts/audio_source_resolver.dart';
import '../../domain/entities/track.dart';

class LocalAudioSourceResolver implements AudioSourceResolver {
  @override
  Future<Uri> resolve(Track track) async {
    if (track.sourceType != TrackSourceType.local) {
      throw UnsupportedError(
        'LocalAudioSourceResolver no admite canciones de '
        'tipo ${track.sourceType.name}.',
      );
    }

    final sourceUri = track.sourceUri;

    if (sourceUri == null) {
      throw StateError(
        'La canción "${track.title}" no tiene una fuente de audio.',
      );
    }

    return sourceUri;
  }
}