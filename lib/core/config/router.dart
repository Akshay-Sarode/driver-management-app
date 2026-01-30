import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

// We will import screens here as we create them.
// For now, I will use placeholders or comments to indicate where they go.
// Ideally, we should create a basic file for screens first so imports don't fail,
// but for the sake of flow, I will assume they exist or comment them out until created.

// Importing screens (will be created in next steps)
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/trip/presentation/screens/start_trip_screen.dart';
import '../../features/trip/presentation/screens/end_trip_screen.dart';
import '../../features/history/presentation/screens/history_screen.dart';

part 'router.g.dart';

@riverpod
GoRouter router(RouterRef ref) {
  return GoRouter(
    initialLocation: '/login', // TODO: Check auth state to redirect
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/start-trip',
        builder: (context, state) => const StartTripScreen(),
      ),
      GoRoute(
        path: '/end-trip',
        builder: (context, state) => const EndTripScreen(),
      ),
      GoRoute(
        path: '/history',
        builder: (context, state) => const HistoryScreen(),
      ),
    ],
  );
}
