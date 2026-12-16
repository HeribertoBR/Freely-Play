import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/youtube_music_data_source.dart';
import '../../data/datasources/youtube_music_platform_data_source.dart';
import '../../data/repositories/youtube_music_repository_impl.dart';
import '../../domain/contracts/youtube_music_repository.dart';
import '../../domain/usecases/search_youtube_tracks.dart';

final youtubeMusicDataSourceProvider =
    Provider<YouTubeMusicDataSource>((ref) {
  return YouTubeMusicPlatformDataSource();
});

final youtubeMusicRepositoryProvider =
    Provider<YouTubeMusicRepository>((ref) {
  final dataSource = ref.watch(youtubeMusicDataSourceProvider);

  return YouTubeMusicRepositoryImpl(
    dataSource: dataSource,
  );
});

final searchYouTubeTracksProvider =
    Provider<SearchYouTubeTracks>((ref) {
  final repository = ref.watch(youtubeMusicRepositoryProvider);

  return SearchYouTubeTracks(repository);
});