enum TrackSourceType {
  local,
  youtubeMusic,
}

class Track {
  const Track({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    required this.duration,
    this.artworkUrl,
    this.sourceUri,
    this.sourceType = TrackSourceType.local,
    this.providerId,
  });

  final String id;
  final String title;
  final String artist;
  final String album;
  final Duration duration;
  final String? artworkUrl;

  /// Ubicación del recurso de audio, si está disponible.
  final Uri? sourceUri;

  /// Tipo de origen de la canción.
  final TrackSourceType sourceType;

  /// Identificador del proveedor, cuando corresponda.
  final String? providerId;
}