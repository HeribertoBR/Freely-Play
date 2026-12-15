
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';

class LibraryPage extends StatefulWidget {
  const LibraryPage({super.key});

  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> {
  String _selectedCategory = 'Todo';

  static const List<String> _categories = [
    'Todo',
    'Listas',
    'Álbumes',
    'Artistas',
    'Canciones',
  ];

  static const List<_LibraryItem> _items = [
    _LibraryItem(
      title: 'Mis favoritos',
      subtitle: 'Lista de reproducción',
      category: 'Listas',
      icon: Icons.favorite,
      color: Color(0xFF9B4268),
    ),
    _LibraryItem(
      title: 'Random Access Memories',
      subtitle: 'Daft Punk · Álbum',
      category: 'Álbumes',
      icon: Icons.album,
      color: Color(0xFF725B35),
    ),
    _LibraryItem(
      title: 'Daft Punk',
      subtitle: 'Artista',
      category: 'Artistas',
      icon: Icons.person,
      color: Color(0xFF176C78),
    ),
    _LibraryItem(
      title: 'Midnight City',
      subtitle: 'M83 · Canción',
      category: 'Canciones',
      icon: Icons.music_note,
      color: Color(0xFF6544A0),
    ),
    _LibraryItem(
      title: 'The Weeknd',
      subtitle: 'Artista',
      category: 'Artistas',
      icon: Icons.person,
      color: Color(0xFF9B4268),
    ),
    _LibraryItem(
      title: 'Para escuchar después',
      subtitle: 'Lista de reproducción',
      category: 'Listas',
      icon: Icons.queue_music,
      color: Color(0xFF276B61),
    ),
  ];

  List<_LibraryItem> get _filteredItems {
    if (_selectedCategory == 'Todo') {
      return _items;
    }

    return _items
        .where((item) => item.category == _selectedCategory)
        .toList();
  }

  void _selectCategory(String category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    final items = _filteredItems;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppDimensions.screenPadding,
          AppDimensions.space24,
          AppDimensions.screenPadding,
          0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),

            const SizedBox(height: AppDimensions.space24),

            _buildCategories(),

            const SizedBox(height: AppDimensions.space24),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _selectedCategory == 'Todo'
                      ? 'Tu colección'
                      : _selectedCategory,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Text(
                  '${items.length} elementos',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),

            const SizedBox(height: AppDimensions.space12),

            Expanded(
              child: items.isEmpty
                  ? _buildEmptyState()
                  : _buildLibraryList(items),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tu biblioteca',
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        const SizedBox(height: AppDimensions.space8),
        Text(
          'Toda tu música en un solo lugar.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }

  Widget _buildCategories() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: _categories.map((category) {
          final selected = _selectedCategory == category;

          return Padding(
            padding: const EdgeInsets.only(
              right: AppDimensions.space8,
            ),
            child: ChoiceChip(
              label: Text(category),
              selected: selected,
              onSelected: (_) => _selectCategory(category),
              selectedColor: AppColors.primary,
              backgroundColor: AppColors.surface,
              side: BorderSide.none,
              showCheckmark: false,
              labelStyle: TextStyle(
                color: selected
                    ? Colors.white
                    : AppColors.textSecondary,
                fontWeight: selected
                    ? FontWeight.w600
                    : FontWeight.normal,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildLibraryList(List<_LibraryItem> items) {
    return ListView.separated(
      padding: const EdgeInsets.only(
        bottom: AppDimensions.space24,
      ),
      itemCount: items.length,
      separatorBuilder: (_, __) =>
          const SizedBox(height: AppDimensions.space8),
      itemBuilder: (context, index) {
        return _LibraryItemTile(item: items[index]);
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.library_music_outlined,
            size: 56,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: AppDimensions.space16),
          Text(
            'Tu biblioteca está vacía',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: AppDimensions.space8),
          Text(
            'Aquí aparecerá tu contenido musical.',
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _LibraryItem {
  const _LibraryItem({
    required this.title,
    required this.subtitle,
    required this.category,
    required this.icon,
    required this.color,
  });

  final String title;
  final String subtitle;
  final String category;
  final IconData icon;
  final Color color;
}

class _LibraryItemTile extends StatelessWidget {
  const _LibraryItemTile({
    required this.item,
  });

  final _LibraryItem item;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.space8,
        vertical: AppDimensions.space4,
      ),
      leading: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: item.color,
          borderRadius: BorderRadius.circular(
            AppDimensions.radius8,
          ),
        ),
        child: Icon(
          item.icon,
          color: Colors.white,
        ),
      ),
      title: Text(
        item.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(item.subtitle),
      trailing: const Icon(
        Icons.more_horiz,
        color: AppColors.textSecondary,
      ),
    );
  }
}
