import '../../domain/contracts/youtube_music_repository.dart';
import '../datasources/youtube_music_data_source.dart';
import '../../../player/domain/entities/track.dart';

class YouTubeMusicRepositoryImpl implements YouTubeMusicRepository {
  YouTubeMusicRepositoryImpl({
    required YouTubeMusicDataSource dataSource,
  }) : _dataSource = dataSource;

  final YouTubeMusicDataSource _dataSource;

  @override
  Future<List<Track>> searchTracks(String query) async {
    final normalizedQuery = query.trim();

    if (normalizedQuery.isEmpty) {
      return [];
    }

    return _dataSource.search(normalizedQuery);
  }
}