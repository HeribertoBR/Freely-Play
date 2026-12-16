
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
    super.sourceType,
    super.providerId,
  });

  factory TrackModel.fromMap(Map<String, dynamic> map) {
    final source = map['sourceUri'] as String?;
    final sourceTypeName = map['sourceType'] as String?;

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
      sourceType: TrackSourceType.values.firstWhere(
        (type) => type.name == sourceTypeName,
        orElse: () => TrackSourceType.local,
      ),
      providerId: map['providerId'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'artist': artist,
      'album': album,
      'durationMs': duration.inMilliseconds,
      'artworkUrl': artworkUrl,
      'sourceUri': sourceUri?.toString(),
      'sourceType': sourceType.name,
      'providerId': providerId,
    };
  }
}
