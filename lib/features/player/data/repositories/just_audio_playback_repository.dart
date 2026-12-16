import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';

import '../../domain/contracts/playback_repository.dart';
import '../../domain/entities/playback_state.dart';
import '../../domain/entities/track.dart';
import '../datasources/local_queue_datasource.dart';
import '../resolvers/audio_source_resolver_factory.dart';

class JustAudioPlaybackRepository implements PlaybackRepository {
  JustAudioPlaybackRepository({
    required AudioSourceResolverFactory resolverFactory,
    LocalQueueDatasource? queueDatasource,
  }) : _resolverFactory = resolverFactory,
       _queueDatasource = queueDatasource ?? LocalQueueDatasource() {
    _initializeListeners();
  }

  final AudioSourceResolverFactory _resolverFactory;
  final AudioPlayer _player = AudioPlayer();
  final LocalQueueDatasource _queueDatasource;

  PlaybackState _state = const PlaybackState();

  List<Track> _queue = [];

  final List<StreamSubscription<dynamic>> _subscriptions = [];

  final StreamController<PlaybackState> _stateController =
      StreamController<PlaybackState>.broadcast();

  @override
  PlaybackState get currentState => _state;

  @override
  Stream<PlaybackState> get playbackStateStream => _stateController.stream;

  void _initializeListeners() {
    _subscriptions.add(
      _player.playerStateStream.listen((playerState) {
        _updateState(
          isPlaying: playerState.playing,
          status: _mapProcessingState(playerState.processingState),
        );
      }),
    );

    _subscriptions.add(
      _player.positionStream.listen((position) {
        _updateState(position: position);
      }),
    );

    _subscriptions.add(
      _player.durationStream.listen((duration) {
        _updateState(
          duration: duration ?? _state.currentTrack?.duration ?? Duration.zero,
        );
      }),
    );

    _subscriptions.add(
      _player.currentIndexStream.listen((index) {
        final validIndex = index ?? -1;

        _updateState(
          currentIndex: validIndex,
          currentTrack: validIndex >= 0 && validIndex < _queue.length
              ? _queue[validIndex]
              : null,
          clearCurrentTrack: validIndex < 0 || validIndex >= _queue.length,
        );

        if (validIndex >= 0 && validIndex < _queue.length) {
          unawaited(_persistQueue(validIndex));
        } else if (_queue.isEmpty) {
          unawaited(_persistQueue());
        }
      }),
    );
  }

  PlaybackStatus _mapProcessingState(ProcessingState processingState) {
    switch (processingState) {
      case ProcessingState.idle:
        return PlaybackStatus.idle;
      case ProcessingState.loading:
        return PlaybackStatus.loading;
      case ProcessingState.buffering:
        return PlaybackStatus.buffering;
      case ProcessingState.ready:
        return PlaybackStatus.ready;
      case ProcessingState.completed:
        return PlaybackStatus.completed;
    }
  }

  Future<AudioSource> _createAudioSource(Track track) async {
    final resolver = _resolverFactory.getResolver(track);

    final resolvedSource = await resolver.resolve(track);
    final uri = resolvedSource.uri;

    if (uri.scheme == 'asset') {
      final assetPath = uri.path.replaceFirst(RegExp(r'^/'), '');
      return AudioSource.asset(assetPath);
    }

    return AudioSource.uri(
      uri,
      headers: resolvedSource.headers.isEmpty ? null : resolvedSource.headers,
    );
  }

  bool _hasValidSourceIdentity(Track track) {
    switch (track.sourceType) {
      case TrackSourceType.local:
        return track.sourceUri != null;

      case TrackSourceType.youtubeMusic:
        return track.providerId != null && track.providerId!.isNotEmpty;
    }
  }

  void _updateState({
    Track? currentTrack,
    bool clearCurrentTrack = false,
    List<Track>? queue,
    int? currentIndex,
    PlaybackStatus? status,
    bool? isPlaying,
    Duration? position,
    Duration? duration,
    bool? shuffleEnabled,
    RepeatMode? repeatMode,
    String? errorMessage,
    bool clearError = false,
  }) {
    _state = _state.copyWith(
      currentTrack: currentTrack,
      clearCurrentTrack: clearCurrentTrack,
      queue: queue,
      currentIndex: currentIndex,
      status: status,
      isPlaying: isPlaying,
      position: position,
      duration: duration,
      shuffleEnabled: shuffleEnabled,
      repeatMode: repeatMode,
      errorMessage: errorMessage,
      clearError: clearError,
    );

    if (!_stateController.isClosed) {
      _stateController.add(_state);
    }
  }

  Future<void> _persistQueue([int? currentIndex]) async {
    try {
      if (_queue.isEmpty) {
        await _queueDatasource.clearQueue();
        return;
      }

      final index = currentIndex ?? _player.currentIndex ?? _state.currentIndex;

      if (index < 0 || index >= _queue.length) {
        return;
      }

      await _queueDatasource.saveQueue(
        tracks: List.unmodifiable(_queue),
        currentIndex: index,
      );
    } catch (error, stackTrace) {
      debugPrint('Error al guardar la cola: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  @override
  Future<void> prepareTrack(
    Track track, {
    List<Track> queue = const [],
    int initialIndex = 0,
  }) async {
    final tracks = queue.isEmpty ? [track] : List<Track>.from(queue);

    if (initialIndex < 0 || initialIndex >= tracks.length) {
      throw RangeError.index(initialIndex, tracks);
    }

    for (final item in tracks) {
      if (!_hasValidSourceIdentity(item)) {
        throw StateError(
          'La canción "${item.title}" no tiene una identidad de origen válida.',
        );
      }
    }

    _queue = tracks;

    _updateState(
      queue: List.unmodifiable(_queue),
      currentIndex: initialIndex,
      currentTrack: tracks[initialIndex],
      status: PlaybackStatus.loading,
      isPlaying: false,
      position: Duration.zero,
      duration: tracks[initialIndex].duration,
      clearError: true,
    );

    try {
      final audioSources = await Future.wait(tracks.map(_createAudioSource));

      await _player.setAudioSources(audioSources, initialIndex: initialIndex);

      await _persistQueue(initialIndex);
    } catch (error) {
      _updateState(
        status: PlaybackStatus.error,
        isPlaying: false,
        errorMessage: error.toString(),
      );

      rethrow;
    }
  }

  @override
  Future<bool> restoreQueue() async {
    final savedQueue = await _queueDatasource.loadQueue();

    if (savedQueue == null || savedQueue.tracks.isEmpty) {
      return false;
    }

    final tracks = savedQueue.tracks;
    final initialIndex = savedQueue.currentIndex;

    try {
      _queue = List<Track>.from(tracks);

      final audioSources = await Future.wait(_queue.map(_createAudioSource));

      await _player.setAudioSources(audioSources, initialIndex: initialIndex);

      _updateState(
        queue: List.unmodifiable(_queue),
        currentIndex: initialIndex,
        currentTrack: _queue[initialIndex],
        status: PlaybackStatus.ready,
        isPlaying: false,
        position: Duration.zero,
        duration: _queue[initialIndex].duration,
        clearError: true,
      );

      return true;
    } catch (error, stackTrace) {
      debugPrint('Error al restaurar la cola: $error');
      debugPrintStack(stackTrace: stackTrace);

      // Conservamos la cola aunque alguna fuente no pueda resolverse.
      _queue = List<Track>.from(tracks);

      _updateState(
        queue: List.unmodifiable(_queue),
        currentIndex: initialIndex,
        currentTrack: _queue[initialIndex],
        status: PlaybackStatus.error,
        isPlaying: false,
        position: Duration.zero,
        duration: _queue[initialIndex].duration,
        errorMessage: error.toString(),
      );

      // Evita que initialize() sustituya la cola por la canción de prueba.
      return true;
    }
  }

  @override
  Future<void> playTrack(
    Track track, {
    List<Track> queue = const [],
    int initialIndex = 0,
  }) async {
    await prepareTrack(track, queue: queue, initialIndex: initialIndex);

    unawaited(_player.play());
  }

  @override
  Future<void> addToQueue(Track track) async {
    if (!_hasValidSourceIdentity(track)) {
      throw StateError(
        'La canción "${track.title}" no tiene una identidad de origen válida.',
      );
    }

    final audioSource = await _createAudioSource(track);

    await _player.addAudioSource(audioSource);
    _queue.add(track);

    _updateState(queue: List.unmodifiable(_queue));

    await _persistQueue();
  }

  @override
  Future<void> removeFromQueue(int index) async {
    if (index < 0 || index >= _queue.length) {
      throw RangeError.index(index, _queue);
    }

    await _player.removeAudioSourceAt(index);

    _queue.removeAt(index);

    final currentIndex = _player.currentIndex ?? -1;

    _updateState(
      queue: List.unmodifiable(_queue),
      currentIndex: currentIndex,
      currentTrack: currentIndex >= 0 && currentIndex < _queue.length
          ? _queue[currentIndex]
          : null,
      clearCurrentTrack: currentIndex < 0 || currentIndex >= _queue.length,
    );

    await _persistQueue(currentIndex);
  }

  @override
  Future<void> play() async {
    unawaited(_player.play());
  }

  @override
  Future<void> pause() async {
    await _player.pause();
  }

  @override
  Future<void> stop() async {
    await _player.stop();

    _updateState(
      status: PlaybackStatus.idle,
      isPlaying: false,
      position: Duration.zero,
    );
  }

  @override
  Future<void> skipToNext() async {
    if (_player.hasNext) {
      await _player.seekToNext();
    }
  }

  @override
  Future<void> skipToPrevious() async {
    if (_player.hasPrevious) {
      await _player.seekToPrevious();
    } else if (_player.position > Duration.zero) {
      await _player.seek(Duration.zero);
    }
  }

  @override
  Future<void> playQueueItem(int index) async {
    if (index < 0 || index >= _queue.length) {
      throw RangeError.index(index, _queue);
    }

    await _player.seek(Duration.zero, index: index);

    await _player.play();
  }

  @override
  Future<void> seek(Duration position) async {
    await _player.seek(position);
  }

  @override
  Future<void> setShuffleMode(bool enabled) async {
    await _player.setShuffleModeEnabled(enabled);

    _updateState(shuffleEnabled: enabled);
  }

  @override
  Future<void> setRepeatMode(RepeatMode mode) async {
    final loopMode = switch (mode) {
      RepeatMode.off => LoopMode.off,
      RepeatMode.one => LoopMode.one,
      RepeatMode.all => LoopMode.all,
    };

    await _player.setLoopMode(loopMode);

    _updateState(repeatMode: mode);
  }

  @override
  Future<void> dispose() async {
    for (final subscription in _subscriptions) {
      await subscription.cancel();
    }

    await _player.dispose();
    await _stateController.close();
  }

  @override
  Future<void> setVolume(double volume) async {
    await _player.setVolume(volume.clamp(0.0, 1.0));
  }
}
