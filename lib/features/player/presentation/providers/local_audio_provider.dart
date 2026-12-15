
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/local_audio_datasource.dart';
import '../../domain/entities/track.dart';

final localAudioDatasourceProvider = Provider<LocalAudioDatasource>((ref) {
  return LocalAudioDatasource();
});

final testTrackProvider = Provider<Track>((ref) {
  return ref.watch(localAudioDatasourceProvider).testTrack;
});
