
import 'package:flutter/services.dart';

class YouTubeMusicPlatformDatasource {
  static const MethodChannel _channel = MethodChannel(
    'com.freelyplay.freely_play/youtube_music',
  );

  Future<Map<String, dynamic>> resolveAudio(String videoId) async {
    if (videoId.isEmpty) {
      throw ArgumentError('El ID de YouTube no puede estar vacío.');
    }

    final result = await _channel.invokeMapMethod<String, dynamic>(
      'resolveAudio',
      {'videoId': videoId},
    );

    if (result == null) {
      throw StateError(
        'InnerTubeX devolvió una respuesta vacía.',
      );
    }

    final url = result['url'];

    if (url is! String || url.isEmpty) {
      throw StateError(
        'InnerTubeX devolvió una URL de audio inválida.',
      );
    }

    return result;
  }
}
