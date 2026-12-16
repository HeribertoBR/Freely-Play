import '../../../player/domain/entities/track.dart';

abstract class YouTubeMusicDataSource {
  /// Obtiene canciones desde la fuente externa de YouTube Music.
  Future<List<Track>> search(String query);
}