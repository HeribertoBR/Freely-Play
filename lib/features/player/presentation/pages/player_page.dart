
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart' hide RepeatMode;
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../domain/entities/playback_state.dart';
import '../providers/player_provider.dart';

class PlayerPage extends ConsumerStatefulWidget {
  const PlayerPage({super.key});

  @override
  ConsumerState<PlayerPage> createState() => _PlayerPageState();
}

class _PlayerPageState extends ConsumerState<PlayerPage> {
  bool _isFavorite = false;
  double _volume = 0.8;

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds.remainder(60);

    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final playback = ref.watch(playerProvider);
    final controller = ref.read(playerProvider.notifier);
    final track = playback.currentTrack;

    final duration = playback.duration > Duration.zero
        ? playback.duration
        : track?.duration ?? Duration.zero;

    final position = playback.position;

    final progress = duration.inMilliseconds > 0
        ? (position.inMilliseconds / duration.inMilliseconds)
            .clamp(0.0, 1.0)
        : 0.0;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.keyboard_arrow_down),
          onPressed: () => context.pop(),
        ),
        title: const Column(
          children: [
            Text(
              'REPRODUCIENDO DESDE',
              style: TextStyle(
                fontSize: 10,
                letterSpacing: 1.2,
                color: AppColors.textSecondary,
              ),
            ),
            Text(
              'Freely Play',
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.screenPadding,
          ),
          child: Column(
            children: [
              const SizedBox(height: AppDimensions.space16),
              _buildArtwork(track?.artworkUrl),
              const SizedBox(height: AppDimensions.space32),
              _buildTrackInformation(
                title: track?.title ?? 'Sin reproducción',
                artist: track?.artist ?? 'Selecciona una canción',
                album: track?.album ?? 'Tu música, tu espacio.',
              ),
              const SizedBox(height: AppDimensions.space24),
              _buildProgress(
                progress: progress,
                position: position,
                duration: duration,
                onChanged: duration == Duration.zero
                    ? null
                    : (value) {
                        final newPosition = Duration(
                          milliseconds:
                              (value * duration.inMilliseconds).round(),
                        );

                        controller.seek(newPosition);
                      },
              ),
              const SizedBox(height: AppDimensions.space16),
              _buildPlaybackControls(playback),
              const SizedBox(height: AppDimensions.space32),
              _buildVolumeControl(controller),
              const SizedBox(height: AppDimensions.space24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildArtwork(String? artworkUrl) {
    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFF6544A0),
              Color(0xFF176C78),
              Color(0xFF101010),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(
            AppDimensions.radius24,
          ),
        ),
        child: artworkUrl != null && artworkUrl.isNotEmpty
            ? ClipRRect(
                borderRadius: BorderRadius.circular(
                  AppDimensions.radius24,
                ),
                child: Image.network(
                  artworkUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const Icon(
                    Icons.graphic_eq,
                    size: 110,
                    color: Colors.white,
                  ),
                ),
              )
            : const Icon(
                Icons.graphic_eq,
                size: 110,
                color: Colors.white,
              ),
      ),
    );
  }

  Widget _buildTrackInformation({
    required String title,
    required String artist,
    required String album,
  }) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppDimensions.space4),
              Text(
                artist,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: AppDimensions.space4),
              Text(
                album,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () {
            setState(() {
              _isFavorite = !_isFavorite;
            });
          },
          icon: Icon(
            _isFavorite ? Icons.favorite : Icons.favorite_border,
            color: _isFavorite
                ? AppColors.primary
                : AppColors.textSecondary,
            size: 28,
          ),
        ),
      ],
    );
  }

  Widget _buildProgress({
    required double progress,
    required Duration position,
    required Duration duration,
    required ValueChanged<double>? onChanged,
  }) {
    return Column(
      children: [
        Slider(
          value: progress,
          min: 0,
          max: 1,
          onChanged: onChanged,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.space4,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _formatDuration(position),
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
              Text(
                _formatDuration(duration),
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPlaybackControls(PlaybackState playback) {
    final controller = ref.read(playerProvider.notifier);
    final hasTrack = playback.currentTrack != null;

    final repeatActive = playback.repeatMode != RepeatMode.off;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: hasTrack
              ? () => controller.setShuffleMode(
                    !playback.shuffleEnabled,
                  )
              : null,
          icon: Icon(
            Icons.shuffle,
            color: playback.shuffleEnabled
                ? AppColors.secondary
                : AppColors.textSecondary,
          ),
        ),
        IconButton(
          onPressed: hasTrack ? controller.skipToPrevious : null,
          icon: const Icon(Icons.skip_previous, size: 34),
        ),
        IconButton(
          onPressed: hasTrack ? controller.togglePlayPause : null,
          icon: Icon(
            playback.isPlaying
                ? Icons.pause_circle
                : Icons.play_circle,
            size: 72,
            color: AppColors.primary,
          ),
        ),
        IconButton(
          onPressed: hasTrack ? controller.skipToNext : null,
          icon: const Icon(Icons.skip_next, size: 34),
        ),
        IconButton(
          onPressed: hasTrack
              ? () {
                  final nextMode = switch (playback.repeatMode) {
                    RepeatMode.off => RepeatMode.all,
                    RepeatMode.all => RepeatMode.one,
                    RepeatMode.one => RepeatMode.off,
                  };

                  controller.setRepeatMode(nextMode);
                }
              : null,
          icon: Icon(
            playback.repeatMode == RepeatMode.one
                ? Icons.repeat_one
                : Icons.repeat,
            color: repeatActive
                ? AppColors.secondary
                : AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildVolumeControl(PlayerController controller) {
    return Row(
      children: [
        const Icon(
          Icons.volume_down,
          color: AppColors.textSecondary,
          size: 20,
        ),
        Expanded(
          child: Slider(
            value: _volume,
            min: 0,
            max: 1,
            onChanged: (value) {
              setState(() {
                _volume = value;
              });

              controller.setVolume(value);
            },
          ),
        ),
        const Icon(
          Icons.volume_up,
          color: AppColors.textSecondary,
          size: 20,
        ),
      ],
    );
  }
}
