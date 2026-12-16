
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dynamic_color/dynamic_color.dart';

import 'core/constants/app_constants.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/settings/presentation/providers/settings_provider.dart';

import 'features/player/presentation/providers/player_provider.dart';
void main() {
  runApp(const ProviderScope(child: FreelyPlayApp()));
}

class FreelyPlayApp extends ConsumerWidget {
  const FreelyPlayApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    ref.watch(initializePlayerProvider);
    
    return DynamicColorBuilder(
      builder: (lightDynamic, darkDynamic) {
        final lightTheme = settings.dynamicColor &&
                lightDynamic != null
            ? AppTheme.dynamicLightTheme(lightDynamic)
            : AppTheme.lightTheme;

        final darkTheme = settings.dynamicColor &&
                darkDynamic != null
            ? AppTheme.dynamicDarkTheme(darkDynamic)
            : AppTheme.darkTheme;

        return MaterialApp.router(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: _getThemeMode(settings.themeMode),
          routerConfig: appRouter,
        );
      },
    );
  }

  ThemeMode _getThemeMode(String mode) {
    switch (mode) {
      case 'light':
        return ThemeMode.light;
      case 'system':
        return ThemeMode.system;
      case 'dark':
      default:
        return ThemeMode.dark;
    }
  }
}
