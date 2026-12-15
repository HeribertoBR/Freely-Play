
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:freely_play/core/theme/app_colors.dart';
import 'package:freely_play/core/theme/app_dimensions.dart';
import 'package:freely_play/features/player/presentation/providers/player_provider.dart';

class MiniPlayer extends ConsumerWidget {
  const MiniPlayer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playback = ref.watch(playerProvider);
    final track = playback.currentTrack;

    return Material(
      color: AppColors.surfaceElevated,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.space16,
          vertical: AppDimensions.space12,
        ),
        child: Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: () => context.push('/player'),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radius8,
                        ),
                      ),
                      child: const Icon(
                        Icons.music_note,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: AppDimensions.space12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            track?.title ?? 'Freely Play',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            track?.artist ?? 'Selecciona una canción',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            IconButton(
              tooltip: playback.isPlaying ? 'Pausar' : 'Reproducir',
              onPressed: track == null
                  ? null
                  : () {
                      ref
                          .read(playerProvider.notifier)
                          .togglePlayPause();
                    },
              icon: Icon(
                playback.isPlaying ? Icons.pause : Icons.play_arrow,
                color: track == null
                    ? AppColors.textSecondary
                    : AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
