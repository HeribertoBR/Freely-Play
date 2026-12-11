import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../features/home/presentation/desing_system_preview_page.dart';
final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) {
        return const DesignSystemPreviewPage();
      },
    ),
  ],
);