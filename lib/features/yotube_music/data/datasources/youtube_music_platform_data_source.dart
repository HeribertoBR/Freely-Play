import 'package:flutter/services.dart';

import '../../../player/domain/entities/track.dart';
import '../models/youtube_music_track_model.dart';
import 'youtube_music_channel.dart';
import 'youtube_music_data_source.dart';

class YouTubeMusicPlatformDataSource
    implements YouTubeMusicDataSource {
  static const MethodChannel _channel = MethodChannel(
    youtubeMusicChannelName,
  );

  @override
  Future<List<Track>> search(String query) async {
    final results = await _channel.invokeListMethod<Map<dynamic, dynamic>>(
      'searchTracks',
      {'query': query},
    );

    if (results == null) {
      return [];
    }

    return results
        .map(
          (result) => YouTubeMusicTrackModel.fromMap(
            Map<String, dynamic>.from(result),
          ),
        )
        .toList();
  }
}