import '../entities/resolved_audio_source.dart';
import '../entities/track.dart';

abstract class AudioSourceResolver {
  /// Obtiene el recurso de audio reproducible de una canción.
  Future<ResolvedAudioSource> resolve(Track track);
}