import 'package:go_router/go_router.dart';

import '../../features/home/presentation/pages/home_page.dart';
import '../../features/search/presentation/pages/search_page.dart';
import '../../features/player/presentation/pages/player_page.dart';
import '../../features/library/presentation/pages/library_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../shared/widgets/main_shell.dart';

import '../../features/player/presentation/pages/queue.dart';

import '../../features/search/presentation/pages/youtube_test_page.dart';

final appRouter = GoRouter(
  initialLocation: '/home',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainShell(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              name: 'home',
              builder: (context, state) => const HomePage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/search',
              name: 'search',
              builder: (context, state) => const SearchPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/library',
              name: 'library',
              builder: (context, state) => const LibraryPage(),
            ),
          ],
        ),
      ],
    ),

    GoRoute(
      path: '/settings',
      name: 'settings',
      //builder: (context, state) => const SettingsPage(),
      builder: (context, state) => const YouTubeTestPage(),
    ),

    GoRoute(
      path: '/player',
      name: 'player',
      builder: (context, state) => const PlayerPage(),
    ),

    GoRoute(
      path: '/queue',
      name: 'queue',
      builder: (context, state) => const QueuePage(),
    ),

    GoRoute(
      path: '/youtube-test',
      name: 'youtube-test',
      builder: (context, state) => const YouTubeTestPage(),
    ),
  ],
);
