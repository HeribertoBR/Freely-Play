
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/track_model.dart';
import '../../domain/entities/track.dart';

class SavedQueue {
  const SavedQueue({
    required this.tracks,
    required this.currentIndex,
  });

  final List<Track> tracks;
  final int currentIndex;
}

class LocalQueueDatasource {
  static const String _queueKey = 'freely_play_saved_queue';

  Future<void> saveQueue({
    required List<Track> tracks,
    required int currentIndex,
  }) async {
    final preferences = await SharedPreferences.getInstance();

    final data = {
      'tracks': tracks.map((track) {
        final model = TrackModel(
          id: track.id,
          title: track.title,
          artist: track.artist,
          album: track.album,
          duration: track.duration,
          artworkUrl: track.artworkUrl,
          sourceUri: track.sourceUri,
        );

        return model.toMap();
      }).toList(),
      'currentIndex': currentIndex,
    };

    await preferences.setString(
      _queueKey,
      jsonEncode(data),
    );
  }

  Future<SavedQueue?> loadQueue() async {
    final preferences = await SharedPreferences.getInstance();

    final savedData = preferences.getString(_queueKey);

    if (savedData == null) {
      return null;
    }

    try {
      final data = jsonDecode(savedData) as Map<String, dynamic>;

      final tracksData = data['tracks'] as List<dynamic>;

      final tracks = tracksData.map((item) {
        return TrackModel.fromMap(
          Map<String, dynamic>.from(item as Map),
        );
      }).toList();

      if (tracks.isEmpty) {
        return null;
      }

      final savedIndex = data['currentIndex'] as int? ?? 0;

      final currentIndex = savedIndex >= 0 &&
              savedIndex < tracks.length
          ? savedIndex
          : 0;

      return SavedQueue(
        tracks: tracks,
        currentIndex: currentIndex,
      );
    } catch (_) {
      await preferences.remove(_queueKey);
      return null;
    }
  }

  Future<void> clearQueue() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove(_queueKey);
  }
}
