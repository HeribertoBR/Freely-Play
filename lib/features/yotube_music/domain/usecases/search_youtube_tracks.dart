import '../../../player/domain/entities/track.dart';
import '../contracts/youtube_music_repository.dart';

class SearchYouTubeTracks {
  SearchYouTubeTracks(this._repository);

  final YouTubeMusicRepository _repository;

  Future<List<Track>> call(String query) {
    return _repository.searchTracks(query);
  }
}