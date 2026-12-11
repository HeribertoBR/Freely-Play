import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) {
        return const Scaffold(
        body: Center(
          child: Text('Welcome to Freely Play! - inicio'),
        ),
      );
      },
    ),
  ],
);