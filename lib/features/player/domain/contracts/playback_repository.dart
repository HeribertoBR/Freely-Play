import '../entities/playback_state.dart';
import '../entities/track.dart';

abstract class PlaybackRepository {
  /// Estado actual del reproductor.
  PlaybackState get currentState;

  /// Cambios del estado de reproducción.
  Stream<PlaybackState> get playbackStateStream;

  /// Inicia la reproducción de una canción.
  Future<void> playTrack(
    Track track, {
    List<Track> queue = const [],
    int initialIndex = 0,
  });

  Future<void> prepareTrack(
    Track track, {
    List<Track> queue = const [],
    int initialIndex = 0,
  });

  /// Reanuda la reproducción.
  Future<void> play();

  /// Pausa la reproducción.
  Future<void> pause();

  /// Detiene la reproducción.
  Future<void> stop();

  /// Avanza a la siguiente canción.
  Future<void> skipToNext();

  /// Regresa a la canción anterior.
  Future<void> skipToPrevious();

  /// Reproduce una canción específica de la cola.
  Future<void> playQueueItem(int index);

  /// Busca una posición específica.
  Future<void> seek(Duration position);

  /// Activa o desactiva la reproducción aleatoria.
  Future<void> setShuffleMode(bool enabled);

  /// Cambia el modo de repetición.
  Future<void> setRepeatMode(RepeatMode mode);

  /// Libera los recursos del reproductor.
  Future<void> dispose();
  Future<void> addToQueue(Track track);

  Future<void> removeFromQueue(int index);

  /// Cambia el volumen del reproductor.
  Future<void> setVolume(double volume);

  /// Recupera la última cola guardada.
  /// Devuelve true si encontró y restauró una cola válida.
  Future<bool> restoreQueue();
}
