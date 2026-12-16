import '../entities/track.dart';

abstract class AudioSourceResolver {
  /// Obtiene el recurso de audio reproducible de una canción.
  Future<Uri> resolve(Track track);
}