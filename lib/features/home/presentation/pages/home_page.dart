import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../player/presentation/providers/player_provider.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  static const List<_MusicItem> recentMusic = [
    _MusicItem(
      title: 'Mix personal',
      subtitle: 'Tu selección musical',
      icon: Icons.headphones,
      color: Color(0xFF6845A5),
    ),
    _MusicItem(
      title: 'Descubrimientos',
      subtitle: 'Nuevos sonidos',
      icon: Icons.explore,
      color: Color(0xFF176C78),
    ),
    _MusicItem(
      title: 'Favoritos',
      subtitle: 'Tus canciones preferidas',
      icon: Icons.favorite,
      color: Color(0xFF9B4268),
    ),
    _MusicItem(
      title: 'Para escuchar',
      subtitle: 'Tu colección',
      icon: Icons.queue_music,
      color: Color(0xFF725B35),
    ),
  ];

  static const List<_MusicItem> recommendations = [
    _MusicItem(
      title: 'Sonidos relajantes',
      subtitle: 'Música para desconectar',
      icon: Icons.spa,
      color: Color(0xFF276B61),
    ),
    _MusicItem(
      title: 'Ritmos electrónicos',
      subtitle: 'Energía y movimiento',
      icon: Icons.graphic_eq,
      color: Color(0xFF6544A0),
    ),
    _MusicItem(
      title: 'Acústicos',
      subtitle: 'Melodías para disfrutar',
      icon: Icons.piano,
      color: Color(0xFF9A653E),
    ),
  ];

@override
Widget build(BuildContext context, WidgetRef ref) {
  final initialization = ref.watch(initializePlayerProvider);
    initialization.when(
    data: (_) {},
    loading: () {},
    error: (error, stackTrace) {
      debugPrint('Error al cargar audio de prueba: $error');
    },
  );
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              AppDimensions.screenPadding,
              AppDimensions.space24,
              AppDimensions.screenPadding,
              AppDimensions.space32,
            ),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildHeader(context),
                const SizedBox(height: AppDimensions.space32),
                _buildSectionTitle(context, 'Acceso rápido'),
                const SizedBox(height: AppDimensions.space16),
                _buildQuickAccess(),
                const SizedBox(height: AppDimensions.space32),
                _buildSectionTitle(
                  context,
                  'Para descubrir',
                  subtitle: 'Encuentra algo nuevo para escuchar.',
                ),
                const SizedBox(height: AppDimensions.space16),
                _buildRecommendations(),
                const SizedBox(height: AppDimensions.space32),
                _buildSectionTitle(
                  context,
                  'Tu espacio musical',
                  subtitle: 'Contenido que podrás organizar aquí.',
                ),
                const SizedBox(height: AppDimensions.space16),
                _buildLibraryCard(),
                const SizedBox(height: AppDimensions.space24),
              ]),
            ),
          ),
        ],
      ),
    );
  }


Widget _buildHeader(BuildContext context) {
  return Row(
    children: [
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'BUENAS VIBRAS',
              style: Theme.of(context).textTheme.labelMedium
                  ?.copyWith(
                    color: AppColors.secondary,
                    letterSpacing: 1.5,
                  ),
            ),
            const SizedBox(height: AppDimensions.space8),
            Text(
              'Tu música,\ntu espacio.',
              style: Theme.of(context).textTheme.headlineLarge
                  ?.copyWith(
                    fontWeight: FontWeight.bold,
                    height: 1.1,
                  ),
            ),
          ],
        ),
      ),
      Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(
            AppDimensions.radius16,
          ),
        ),
        child: IconButton(
          tooltip: 'Configuración',
          onPressed: () => context.pushNamed('settings'),
          icon: const Icon(
            Icons.settings_outlined,
            color: AppColors.primary,
            size: 26,
          ),
        ),
      ),
    ],
  );
}


  Widget _buildSectionTitle(
    BuildContext context,
    String title, {
    String? subtitle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        if (subtitle != null) ...[
          const SizedBox(height: AppDimensions.space4),
          Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ],
    );
  }

  Widget _buildQuickAccess() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: recentMusic.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: AppDimensions.space12,
        crossAxisSpacing: AppDimensions.space12,
        childAspectRatio: 2.5,
      ),
      itemBuilder: (context, index) {
        final item = recentMusic[index];

        return _QuickAccessCard(item: item);
      },
    );
  }

  Widget _buildRecommendations() {
    return SizedBox(
      height: 190,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: recommendations.length,
        separatorBuilder: (_, __) =>
            const SizedBox(width: AppDimensions.space16),
        itemBuilder: (context, index) {
          return _RecommendationCard(item: recommendations[index]);
        },
      ),
    );
  }

  Widget _buildLibraryCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppDimensions.space16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radius16),
      ),
      child: const Row(
        children: [
          Icon(Icons.library_music, size: 32, color: AppColors.primary),
          SizedBox(width: AppDimensions.space16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tu biblioteca está esperando',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                SizedBox(height: AppDimensions.space4),
                Text(
                  'Tus canciones, álbumes y listas estarán aquí.',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MusicItem {
  const _MusicItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
}

class _QuickAccessCard extends StatelessWidget {
  const _QuickAccessCard({required this.item});

  final _MusicItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          Container(
            width: 52,
            height: double.infinity,
            color: item.color,
            child: Icon(item.icon, color: Colors.white, size: 22),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.space8,
              ),
              child: Text(
                item.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RecommendationCard extends StatelessWidget {
  const _RecommendationCard({required this.item});

  final _MusicItem item;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 145,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: item.color,
                borderRadius: BorderRadius.circular(AppDimensions.radius16),
              ),
              child: Icon(item.icon, size: 48, color: Colors.white),
            ),
          ),
          const SizedBox(height: AppDimensions.space8),
          Text(
            item.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: AppDimensions.space4),
          Text(
            item.subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
