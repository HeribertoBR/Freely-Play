
import '../../../player/domain/entities/track.dart';

abstract class YouTubeMusicRepository {
  /// Busca canciones en el catálogo de YouTube Music.
  Future<List<Track>> searchTracks(String query);
}
