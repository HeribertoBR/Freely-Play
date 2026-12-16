
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart' hide RepeatMode;
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
//import '../../domain/entities/playback_state.dart';
import '../../domain/entities/track.dart';
import '../providers/player_provider.dart';

class QueuePage extends ConsumerWidget {
  const QueuePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playback = ref.watch(playerProvider);
    final controller = ref.read(playerProvider.notifier);

    final queue = playback.queue;
    final currentIndex = playback.currentIndex;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const Text('Cola de reproducción'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: queue.isEmpty
            ? _buildEmptyState()
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.screenPadding,
                      vertical: AppDimensions.space16,
                    ),
                    child: Text(
                      '${queue.length} canciones en la cola',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                    ),
                  ),
                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.screenPadding,
                      ),
                      itemCount: queue.length,
                      separatorBuilder: (_, _) => const Divider(
                        height: 1,
                      ),
                      itemBuilder: (context, index) {
                        final track = queue[index];
                        final isCurrent = index == currentIndex;

                        return _buildTrackTile(
                          context: context,
                          track: track,
                          index: index,
                          isCurrent: isCurrent,
                          onTap: () {
                            controller.playQueueItem(index);
                          },
                          onRemove: isCurrent
                              ? null
                              : () {
                                  controller.removeFromQueue(index);
                                },
                        );
                      },
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildTrackTile({
    required BuildContext context,
    required Track track,
    required int index,
    required bool isCurrent,
    required VoidCallback onTap,
    required VoidCallback? onRemove,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        vertical: AppDimensions.space4,
      ),
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(
          AppDimensions.radius8,
        ),
        child: Container(
          width: 48,
          height: 48,
          color: AppColors.surfaceElevated,
          child: track.artworkUrl != null &&
                  track.artworkUrl!.isNotEmpty
              ? Image.network(
                  track.artworkUrl!,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const Icon(
                    Icons.music_note,
                    color: AppColors.textSecondary,
                  ),
                )
              : const Icon(
                  Icons.music_note,
                  color: AppColors.textSecondary,
                ),
        ),
      ),
      title: Text(
        track.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
          color: isCurrent ? AppColors.primary : null,
        ),
      ),
      subtitle: Text(
        isCurrent ? 'Reproduciendo · ${track.artist}' : track.artist,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: isCurrent
              ? AppColors.secondary
              : AppColors.textSecondary,
        ),
      ),
      trailing: isCurrent
          ? const Icon(
              Icons.graphic_eq,
              color: AppColors.primary,
            )
          : IconButton(
              icon: const Icon(Icons.close),
              tooltip: 'Eliminar de la cola',
              onPressed: onRemove,
            ),
      onTap: onTap,
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(
          AppDimensions.screenPadding,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.queue_music,
              size: 72,
              color: AppColors.textSecondary,
            ),
            const SizedBox(height: AppDimensions.space16),
            Text(
              'Tu cola está vacía',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppDimensions.space8),
            const Text(
              'Agrega canciones para comenzar a organizar '
              'tu reproducción.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
