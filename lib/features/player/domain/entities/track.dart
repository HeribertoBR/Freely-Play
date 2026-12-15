
class Track {
  const Track({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    required this.duration,
    this.artworkUrl,
    this.sourceUri,
  });

  final String id;
  final String title;
  final String artist;
  final String album;
  final Duration duration;
  final String? artworkUrl;

  /// Ubicación del recurso de audio, si está disponible.
  final Uri? sourceUri;
}
