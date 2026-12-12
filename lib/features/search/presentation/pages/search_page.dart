
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_dimensions.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.screenPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Buscar',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: AppDimensions.space8),
            Text(
              'Encuentra tu música favorita.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: AppDimensions.space24),

            TextField(
              decoration: InputDecoration(
                hintText: 'Canciones, artistas, álbumes...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    AppDimensions.radius16,
                  ),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: AppDimensions.space32),

            Text(
              'Explorar',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: AppDimensions.space16),

            const Center(
              child: Text(
                'Aquí aparecerán las categorías musicales.',
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
