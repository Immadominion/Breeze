import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/onboarding/presentation/pages/splash_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_second_page.dart';
import '../../features/spray/presentation/pages/spray_page.dart';
import '../../features/wallet/presentation/pages/history_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../shared/widgets/main_navigation.dart';

/// App routing configuration using GoRouter
class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    routes: [
      // Splash and onboarding routes
      GoRoute(path: '/splash', builder: (context, state) => const SplashPage()),
      GoRoute(
        path: '/onboarding',
        pageBuilder: (context, state) =>
            NoTransitionPage(child: const OnboardingPage()),
      ),
      GoRoute(
        path: '/onboarding/second',
        pageBuilder: (context, state) =>
            NoTransitionPage(child: const OnboardingSecondPage()),
      ),

      // Main app routes with bottom navigation
      ShellRoute(
        builder: (context, state, child) => MainNavigation(child: child),
        routes: [
          GoRoute(
            path: '/spray',
            builder: (context, state) => const SprayPage(),
          ),
          GoRoute(
            path: '/history',
            builder: (context, state) => const HistoryPage(),
          ),
        ],
      ),

      // Additional routes that don't need bottom navigation
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfilePage(),
      ),
      GoRoute(
        path: '/spray/select-recipient',
        builder: (context, state) =>
            const Scaffold(body: Center(child: Text('Select Recipient Page'))),
      ),
      GoRoute(
        path: '/wallet/send',
        builder: (context, state) =>
            const Scaffold(body: Center(child: Text('Send Money Page'))),
      ),
      GoRoute(
        path: '/wallet/receive',
        builder: (context, state) =>
            const Scaffold(body: Center(child: Text('Receive Money Page'))),
      ),
      GoRoute(
        path: '/wallet/buy',
        builder: (context, state) =>
            const Scaffold(body: Center(child: Text('Buy Crypto Page'))),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64),
            const SizedBox(height: 16),
            Text('Page not found: ${state.uri}'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go('/spray'),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    ),
  );
}
