
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';

class PlayerPage extends StatelessWidget {
  const PlayerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reproduciendo'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppDimensions.screenPadding),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: double.infinity,
              height: 280,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(
                  AppDimensions.radius24,
                ),
              ),
              child: const Icon(
                Icons.music_note,
                size: 100,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(height: AppDimensions.space32),

            Text(
              'Sin reproducción',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: AppDimensions.space8),
            Text(
              'Selecciona una canción para comenzar.',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: AppDimensions.space32),

            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.shuffle, color: AppColors.textSecondary),
                SizedBox(width: AppDimensions.space32),
                Icon(
                  Icons.skip_previous,
                  size: 36,
                  color: AppColors.textSecondary,
                ),
                SizedBox(width: AppDimensions.space24),
                Icon(
                  Icons.play_circle_fill,
                  size: 64,
                  color: AppColors.primary,
                ),
                SizedBox(width: AppDimensions.space24),
                Icon(
                  Icons.skip_next,
                  size: 36,
                  color: AppColors.textSecondary,
                ),
                SizedBox(width: AppDimensions.space32),
                Icon(Icons.repeat, color: AppColors.textSecondary),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
