
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController =
      TextEditingController();

  String _selectedCategory = 'Todos';
  String _query = '';

  static const List<String> _categories = [
    'Todos',
    'Canciones',
    'Artistas',
    'Álbumes',
  ];

  static const List<_SearchItem> _catalog = [
    _SearchItem(
      title: 'Midnight City',
      subtitle: 'M83',
      category: 'Canciones',
      icon: Icons.music_note,
      color: Color(0xFF6544A0),
    ),
    _SearchItem(
      title: 'Blinding Lights',
      subtitle: 'The Weeknd',
      category: 'Canciones',
      icon: Icons.music_note,
      color: Color(0xFF9B4268),
    ),
    _SearchItem(
      title: 'Daft Punk',
      subtitle: 'Artista',
      category: 'Artistas',
      icon: Icons.person,
      color: Color(0xFF176C78),
    ),
    _SearchItem(
      title: 'Random Access Memories',
      subtitle: 'Daft Punk',
      category: 'Álbumes',
      icon: Icons.album,
      color: Color(0xFF725B35),
    ),
    _SearchItem(
      title: 'The Weeknd',
      subtitle: 'Artista',
      category: 'Artistas',
      icon: Icons.person,
      color: Color(0xFF9B4268),
    ),
    _SearchItem(
      title: 'Hurry Up, We’re Dreaming',
      subtitle: 'M83',
      category: 'Álbumes',
      icon: Icons.album,
      color: Color(0xFF6544A0),
    ),
  ];

  List<_SearchItem> get _filteredItems {
    return _catalog.where((item) {
      final matchesCategory = _selectedCategory == 'Todos' ||
          item.category == _selectedCategory;

      final normalizedQuery = _query.trim().toLowerCase();

      final matchesQuery = normalizedQuery.isEmpty ||
          item.title.toLowerCase().contains(normalizedQuery) ||
          item.subtitle.toLowerCase().contains(normalizedQuery);

      return matchesCategory && matchesQuery;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    setState(() {
      _query = value;
    });
  }

  void _clearSearch() {
    _searchController.clear();

    setState(() {
      _query = '';
    });
  }

  void _selectCategory(String category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    final results = _filteredItems;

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
            Text(
              'Buscar',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: AppDimensions.space8),
            Text(
              'Encuentra canciones, artistas y álbumes.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: AppDimensions.space24),

            _buildSearchField(),

            const SizedBox(height: AppDimensions.space16),

            _buildCategoryFilters(),

            const SizedBox(height: AppDimensions.space24),

            Text(
              _query.isEmpty
                  ? 'Explorar música'
                  : 'Resultados (${results.length})',
              style: Theme.of(context).textTheme.titleLarge,
            ),

            const SizedBox(height: AppDimensions.space12),

            Expanded(
              child: results.isEmpty
                  ? _buildEmptyState()
                  : _buildResults(results),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      onChanged: _onSearchChanged,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: '¿Qué quieres escuchar?',
        prefixIcon: const Icon(Icons.search),
        suffixIcon: _query.isNotEmpty
            ? IconButton(
                onPressed: _clearSearch,
                icon: const Icon(Icons.close),
              )
            : null,
        filled: true,
        fillColor: AppColors.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            AppDimensions.radius16,
          ),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildCategoryFilters() {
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
              labelStyle: TextStyle(
                color: selected
                    ? Colors.white
                    : AppColors.textSecondary,
                fontWeight: selected
                    ? FontWeight.w600
                    : FontWeight.normal,
              ),
              side: BorderSide.none,
              showCheckmark: false,
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildResults(List<_SearchItem> results) {
    return ListView.separated(
      padding: const EdgeInsets.only(
        bottom: AppDimensions.space24,
      ),
      itemCount: results.length,
      separatorBuilder: (_, __) =>
          const SizedBox(height: AppDimensions.space8),
      itemBuilder: (context, index) {
        final item = results[index];

        return _SearchResultTile(item: item);
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.space24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.search_off,
              size: 56,
              color: AppColors.textSecondary,
            ),
            const SizedBox(height: AppDimensions.space16),
            Text(
              'No encontramos resultados',
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppDimensions.space8),
            Text(
              'Prueba con otro término o cambia la categoría.',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchItem {
  const _SearchItem({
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

class _SearchResultTile extends StatelessWidget {
  const _SearchResultTile({
    required this.item,
  });

  final _SearchItem item;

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
      subtitle: Text(
        item.subtitle,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: const Icon(
        Icons.more_horiz,
        color: AppColors.textSecondary,
      ),
    );
  }
}
