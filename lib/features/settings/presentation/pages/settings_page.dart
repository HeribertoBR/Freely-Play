import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/services/app_info_service.dart';
import '../../../providers/presentation/providers/music_provider_provider.dart';
import '../providers/settings_provider.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);
    final registry = ref.watch(providerRegistryProvider);
    final providers = registry.availableProviders;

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
                DropdownMenuItem(value: 'dark', child: Text('Oscuro')),
                DropdownMenuItem(value: 'light', child: Text('Claro')),
                DropdownMenuItem(value: 'system', child: Text('Sistema')),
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
            subtitle: const Text('Utilizar colores del sistema'),
            value: settings.dynamicColor,
            onChanged: notifier.updateDynamicColor,
          ),

          const Divider(height: 32),

          _buildSectionTitle('Reproducción'),

          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: const Icon(Icons.queue_music),
            title: const Text('Reproducción sin interrupciones'),
            subtitle: const Text('Reducir los silencios entre canciones'),
            value: settings.gaplessPlayback,
            onChanged: notifier.updateGaplessPlayback,
          ),

          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: const Icon(Icons.play_circle_outline),
            title: const Text('Reanudar reproducción'),
            subtitle: const Text(
              'Recordar la reproducción para futuras sesiones',
            ),
            value: settings.resumePlayback,
            onChanged: notifier.updateResumePlayback,
          ),

          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.graphic_eq),
            title: const Text('Calidad de audio'),
            subtitle: const Text('Selecciona tu calidad preferida'),
            trailing: DropdownButton<String>(
              value: settings.audioQuality,
              underline: const SizedBox(),
              items: const [
                DropdownMenuItem(value: 'low', child: Text('Baja')),
                DropdownMenuItem(value: 'medium', child: Text('Media')),
                DropdownMenuItem(value: 'high', child: Text('Alta')),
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

          if (providers.isEmpty)
            const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.info_outline),
              title: Text('Sin proveedores disponibles'),
            ),

          ...providers.map((provider) {
            final selected = settings.selectedMusicProviderId == provider.id;

            return Card(
              color: selected
                  ? Theme.of(context).colorScheme.primaryContainer
                  : Theme.of(context).colorScheme.surface,
              child: RadioListTile<String>(
                value: provider.id,
                groupValue: settings.selectedMusicProviderId,
                onChanged: provider.isAvailable
                    ? (value) {
                        if (value != null) {
                          notifier.updateMusicProvider(value);
                        }
                      }
                    : null,
                secondary: Icon(
                  provider.id == 'youtube'
                      ? Icons.play_circle_outline
                      : Icons.music_note,
                ),
                title: Text(provider.name),
                subtitle: Text(provider.description),
                selected: selected,
              ),
            );
          }),

          const Divider(height: 32),

          _buildSectionTitle('Almacenamiento'),

          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.settings_backup_restore),
            title: const Text('Preferencias de la aplicación'),
            subtitle: const Text(
              'Tus configuraciones se guardan localmente en el dispositivo.',
            ),
            trailing: const Icon(
              Icons.check_circle_outline,
              color: Colors.green,
            ),
          ),

          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.music_note_outlined),
            title: const Text('Caché musical'),
            subtitle: const Text(
              'El almacenamiento de música en caché todavía no está implementado.',
            ),
          ),

          _buildSectionTitle('Acerca de'),

          _buildAppInfo(context),
        ],
      ),
    );
  }

  Widget _buildAppInfo(BuildContext context) {
    return FutureBuilder<PackageInfo>(
      future: AppInfoService.getAppInfo(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const ListTile(
            leading: Icon(Icons.music_note),
            title: Text('Freely Play'),
            subtitle: Text('Cargando información...'),
          );
        }

        if (snapshot.hasError || !snapshot.hasData) {
          return const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Freely Play'),
            subtitle: Text('No se pudo obtener la información'),
          );
        }

        final info = snapshot.data!;

        final version = '${info.version}+${info.buildNumber}';

        return Column(
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.music_note),
              title: Text(AppConstants.appName),
              subtitle: Text('Versión ${info.version}'),
              trailing: Text(
                'Build ${info.buildNumber}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.description_outlined),
              title: const Text('Descripción'),
              subtitle: const Text(
                'Tu música, tu espacio. Una experiencia musical '
                'personalizable y extensible.',
              ),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.balance_outlined),
              title: const Text('Licencias de código abierto'),
              subtitle: const Text(
                'Consulta las licencias de las dependencias utilizadas.',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                showLicensePage(
                  context: context,
                  applicationName: AppConstants.appName,
                  applicationVersion: version,
                  applicationLegalese:
                      '© ${DateTime.now().year} '
                      '${AppConstants.appName}',
                );
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 8),
      child: Text(
        title,
        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
      ),
    );
  }
}
