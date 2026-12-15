
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../providers/settings_provider.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Configuración'),
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildSectionTitle('Apariencia'),

          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.palette_outlined),
            title: const Text('Tema'),
            subtitle: const Text('Personaliza la apariencia'),
            trailing: DropdownButton<String>(
              value: settings.themeMode,
              underline: const SizedBox(),
              items: const [
                DropdownMenuItem(
                  value: 'dark',
                  child: Text('Oscuro'),
                ),
                DropdownMenuItem(
                  value: 'light',
                  child: Text('Claro'),
                ),
                DropdownMenuItem(
                  value: 'system',
                  child: Text('Sistema'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  notifier.updateTheme(value);
                }
              },
            ),
          ),

          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: const Icon(Icons.color_lens_outlined),
            title: const Text('Color dinámico'),
            subtitle: const Text(
              'Utilizar colores del sistema',
            ),
            value: settings.dynamicColor,
            onChanged: notifier.updateDynamicColor,
          ),

          const Divider(height: 32),

          _buildSectionTitle('Reproducción'),

          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: const Icon(Icons.queue_music),
            title: const Text('Reproducción sin interrupciones'),
            subtitle: const Text(
              'Reducir los silencios entre canciones',
            ),
            value: settings.gaplessPlayback,
            onChanged: notifier.updateGaplessPlayback,
          ),

          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.graphic_eq),
            title: const Text('Calidad de audio'),
            subtitle: const Text(
              'Selecciona tu calidad preferida',
            ),
            trailing: DropdownButton<String>(
              value: settings.audioQuality,
              underline: const SizedBox(),
              items: const [
                DropdownMenuItem(
                  value: 'low',
                  child: Text('Baja'),
                ),
                DropdownMenuItem(
                  value: 'medium',
                  child: Text('Media'),
                ),
                DropdownMenuItem(
                  value: 'high',
                  child: Text('Alta'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  notifier.updateAudioQuality(value);
                }
              },
            ),
          ),

          const Divider(height: 32),

          _buildSectionTitle('Proveedor musical'),

          const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.music_note),
            title: Text('YouTube'),
            subtitle: Text(
              'Proveedor inicial de Freely Play',
            ),
          ),

          const Divider(height: 32),

          _buildSectionTitle('Acerca de'),

          const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.info_outline),
            title: Text('Freely Play'),
            subtitle: Text('Versión 1.0.0'),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
