import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:prueba_tecnica/presentation/presentation.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: <GoRoute>[
    GoRoute(
      path: '/',
      name: 'home',
      builder: (BuildContext context, GoRouterState state) =>
          const HomeScreen(),
    ),
    GoRoute(
      path: '/user/new',
      name: 'user_new',
      builder: (BuildContext context, GoRouterState state) =>
          const UserFormScreen(),
    ),

    GoRoute(
      path: '/user/:id',
      name: 'user_details',
      builder: (BuildContext context, GoRouterState state) {
        final id = state.pathParameters['id'];
        return UserDetailsScreen(userId: id!);
      },
    ),

    GoRoute(
      path: '/user/:id/edit',
      name: 'user_edit',
      builder: (BuildContext context, GoRouterState state) {
        final id = state.pathParameters['id']!;
        return UserFormEditScreen(userId: id);
      },
    ),
  ],
);
