
import '../../domain/entities/track.dart';

class TrackModel extends Track {
  const TrackModel({
    required super.id,
    required super.title,
    required super.artist,
    required super.album,
    required super.duration,
    super.artworkUrl,
    super.sourceUri,
  });

  factory TrackModel.fromMap(Map<String, dynamic> map) {
    final source = map['sourceUri'] as String?;

    return TrackModel(
      id: map['id'] as String,
      title: map['title'] as String,
      artist: map['artist'] as String,
      album: map['album'] as String,
      duration: Duration(
        milliseconds: map['durationMs'] as int,
      ),
      artworkUrl: map['artworkUrl'] as String?,
      sourceUri: source != null && source.isNotEmpty
          ? Uri.parse(source)
          : null,
    );
  }
}
