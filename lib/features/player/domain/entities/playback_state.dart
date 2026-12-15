
import 'track.dart';

enum PlaybackStatus {
  idle,
  loading,
  ready,
  buffering,
  completed,
  error,
}

enum RepeatMode {
  off,
  one,
  all,
}

class PlaybackState {
  const PlaybackState({
    this.currentTrack,
    this.queue = const [],
    this.currentIndex = -1,
    this.status = PlaybackStatus.idle,
    this.isPlaying = false,
    this.position = Duration.zero,
    this.duration = Duration.zero,
    this.shuffleEnabled = false,
    this.repeatMode = RepeatMode.off,
    this.errorMessage,
  });

  final Track? currentTrack;
  final List<Track> queue;
  final int currentIndex;

  final PlaybackStatus status;
  final bool isPlaying;

  final Duration position;
  final Duration duration;

  final bool shuffleEnabled;
  final RepeatMode repeatMode;

  final String? errorMessage;

  PlaybackState copyWith({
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
    return PlaybackState(
      currentTrack: clearCurrentTrack
          ? null
          : currentTrack ?? this.currentTrack,
      queue: queue ?? this.queue,
      currentIndex: currentIndex ?? this.currentIndex,
      status: status ?? this.status,
      isPlaying: isPlaying ?? this.isPlaying,
      position: position ?? this.position,
      duration: duration ?? this.duration,
      shuffleEnabled: shuffleEnabled ?? this.shuffleEnabled,
      repeatMode: repeatMode ?? this.repeatMode,
      errorMessage: clearError
          ? null
          : errorMessage ?? this.errorMessage,
    );
  }
}
