import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/just_audio_playback_repository.dart';
import '../../domain/contracts/playback_repository.dart';
import '../../domain/entities/playback_state.dart';
import '../../domain/entities/track.dart';

import 'local_audio_provider.dart';

import 'package:flutter/foundation.dart';
import '../../domain/contracts/audio_source_resolver.dart';
import '../../data/resolvers/local_audio_source_resolver.dart';

import '../../data/resolvers/audio_source_resolver_factory.dart';
import '../../data/resolvers/youtube_music_audio_source_resolver.dart';

final localAudioSourceResolverProvider = Provider<AudioSourceResolver>((ref) {
  return LocalAudioSourceResolver();
});

final youtubeMusicAudioSourceResolverProvider =
    Provider<AudioSourceResolver>((ref) {
      return YouTubeMusicAudioSourceResolver();
    });

final audioSourceResolverFactoryProvider =
    Provider<AudioSourceResolverFactory>((ref) {
      return AudioSourceResolverFactory(
        localResolver: ref.watch(localAudioSourceResolverProvider),
        youtubeMusicResolver: ref.watch(
          youtubeMusicAudioSourceResolverProvider,
        ),
      );
    });

final playbackRepositoryProvider = Provider<PlaybackRepository>((ref) {
  final repository = JustAudioPlaybackRepository(
    resolverFactory: ref.watch(audioSourceResolverFactoryProvider),
  );

  ref.onDispose(() {
    unawaited(repository.dispose());
  });

  return repository;
});

class PlayerController extends Notifier<PlaybackState> {
  late PlaybackRepository _repository;

  @override
  PlaybackState build() {
    _repository = ref.watch(playbackRepositoryProvider);

    final subscription = _repository.playbackStateStream.listen((
      playbackState,
    ) {
      state = playbackState;
    });

    ref.onDispose(() {
      unawaited(subscription.cancel());
    });

    return _repository.currentState;
  }

  /// Agrega una canción a la cola.
  Future<void> addToQueue(Track track) async {
    await _repository.addToQueue(track);
  }

  /// Elimina una canción de la cola.
  Future<void> removeFromQueue(int index) async {
    await _repository.removeFromQueue(index);
  }

  /// Reproduce una canción y establece su cola.
  Future<void> playTrack(
    Track track, {
    List<Track> queue = const [],
    int initialIndex = 0,
  }) async {
    await _repository.playTrack(
      track,
      queue: queue,
      initialIndex: initialIndex,
    );
  }

  /// Reanuda la reproducción.
  // Future<void> play() async {
  //   await _repository.play();
  // }
  Future<void> play() async {
    try {
      await _repository.play();
    } catch (error, stackTrace) {
      debugPrint('Error al reproducir audio: $error');
      debugPrintStack(stackTrace: stackTrace);
      rethrow;
    }
  }

  /// Pausa la reproducción.
  Future<void> pause() async {
    await _repository.pause();
  }

  /// Alterna entre reproducir y pausar.
  Future<void> togglePlayPause() async {
    if (state.isPlaying) {
      await pause();
    } else {
      await play();
    }
  }

  /// Detiene la reproducción.
  Future<void> stop() async {
    await _repository.stop();
  }

  /// Reproduce la siguiente canción.
  Future<void> skipToNext() async {
    await _repository.skipToNext();
  }

  /// Reproduce la canción anterior.
  Future<void> skipToPrevious() async {
    await _repository.skipToPrevious();
  }

  /// Reproduce una canción específica de la cola.
  Future<void> playQueueItem(int index) async {
    await _repository.playQueueItem(index);
  }

  /// Cambia la posición de reproducción.
  Future<void> seek(Duration position) async {
    await _repository.seek(position);
  }

  /// Activa o desactiva el modo aleatorio.
  Future<void> setShuffleMode(bool enabled) async {
    await _repository.setShuffleMode(enabled);
  }

  /// Cambia el modo de repetición.
  Future<void> setRepeatMode(RepeatMode mode) async {
    await _repository.setRepeatMode(mode);
  }

  /// Cambia el volumen del reproductor.
  Future<void> setVolume(double volume) async {
    await _repository.setVolume(volume);
  }

  Future<void> initialize() async {
    final restored = await _repository.restoreQueue();

    if (!restored) {
      final track = ref.read(testTrackProvider);
      await _repository.prepareTrack(track, queue: [track]);
    }
  }
}

final playerProvider = NotifierProvider<PlayerController, PlaybackState>(
  PlayerController.new,
);

final initializePlayerProvider = FutureProvider<void>((ref) async {
  await ref.read(playerProvider.notifier).initialize();
});
