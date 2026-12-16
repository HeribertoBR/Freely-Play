import '../models/track_model.dart';

class LocalAudioDatasource {
  TrackModel get testTrack {
    return TrackModel(
      id: 'local-test-001',
      title: 'Canción de prueba',
      artist: 'Freely Play',
      album: 'Audio local',
      duration: Duration.zero,
      sourceUri: Uri.parse(
        'asset:///assets/audio/cancion_prueba.mp3',
      ),
    );
  }
}