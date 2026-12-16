import '../../domain/contracts/audio_source_resolver.dart';
import '../../domain/entities/resolved_audio_source.dart';
import '../../domain/entities/track.dart';
import '../datasources/youtube_music_platform_datasource.dart';

class YouTubeMusicAudioSourceResolver implements AudioSourceResolver {
  YouTubeMusicAudioSourceResolver({
    YouTubeMusicPlatformDatasource? datasource,
  }) : _datasource = datasource ?? YouTubeMusicPlatformDatasource();

  final YouTubeMusicPlatformDatasource _datasource;

  @override
  Future<ResolvedAudioSource> resolve(Track track) async {
    if (track.sourceType != TrackSourceType.youtubeMusic) {
      throw UnsupportedError(
        'YouTubeMusicAudioSourceResolver no admite canciones de '
        'tipo ${track.sourceType.name}.',
      );
    }

    final providerId = track.providerId;

    if (providerId == null || providerId.isEmpty) {
      throw StateError(
        'La canción "${track.title}" no tiene un ID de YouTube.',
      );
    }

    final result = await _datasource.resolveAudio(providerId);

    final url = result['url'] as String;
    final uri = Uri.tryParse(url);

    if (uri == null ||
        (uri.scheme != 'https' && uri.scheme != 'http') ||
        uri.host.isEmpty) {
      throw StateError(
        'InnerTubeX devolvió una URL de audio inválida.',
      );
    }

    final rawHeaders = result['headers'];
    final headers = <String, String>{};

    if (rawHeaders is Map) {
      for (final entry in rawHeaders.entries) {
        if (entry.key is String && entry.value is String) {
          headers[entry.key as String] = entry.value as String;
        }
      }
    }

    final rawMimeType = result['mimeType'];
    final mimeType = rawMimeType is String ? rawMimeType : null;

    return ResolvedAudioSource(
      uri: uri,
      headers: headers,
      mimeType: mimeType,
    );
  }
}