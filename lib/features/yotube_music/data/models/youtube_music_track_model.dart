import '../../../player/domain/entities/track.dart';

class YouTubeMusicTrackModel extends Track {
  const YouTubeMusicTrackModel({
    required String id,
    required String title,
    required String artist,
    required String album,
    required Duration duration,
    String? artworkUrl,
    String? providerId,
  }) : super(
         id: id,
         title: title,
         artist: artist,
         album: album,
         duration: duration,
         artworkUrl: artworkUrl,
         providerId: providerId,
         sourceType: TrackSourceType.youtubeMusic,
       );


  factory YouTubeMusicTrackModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return YouTubeMusicTrackModel(
      id: map['id'] as String,
      title: map['title'] as String,
      artist: map['artist'] as String? ?? 'Artista desconocido',
      album: map['album'] as String? ?? 'Álbum desconocido',
      duration: Duration(
        milliseconds: map['durationMs'] as int? ?? 0,
      ),
      artworkUrl: map['artworkUrl'] as String?,
      providerId: map['providerId'] as String?,
    );
  }
}