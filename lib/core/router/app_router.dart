import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/login_page.dart';
import '../../features/auth/register_page.dart';
import '../../features/home/home_page.dart';
import '../../features/discover/discover_page.dart';
import '../../features/interests/interests_page.dart';
import '../../features/sell/sell_tickets_page.dart';
import '../../features/listings/my_listings_page.dart';
import '../../features/profile/profile_page.dart';
import '../../providers/auth_provider.dart';

final goRouterProvider = Provider<GoRouter>((ref) {
  final authProv = ref.watch(authProvider.notifier);

  return GoRouter(
    initialLocation: '/discover',
    refreshListenable: GoRouterRefreshStream(ref),
    redirect: (context, state) {
      final isLoggedIn = authProv.isAuthenticated;

      final isLoginRoute =
          state.matchedLocation == '/login' ||
          state.matchedLocation == '/register';

      if (!isLoggedIn && !isLoginRoute) {
        return '/login';
      }
      if (isLoggedIn && isLoginRoute) {
        return '/discover';
      }

      // No redirect needed
      return null;
    },
    routes: [
      // Auth Routes
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterPage(),
      ),

      // Protected Routes with Shell for Bottom Navigation
      ShellRoute(
        builder: (context, state, child) {
          return HomePage(child: child);
        },
        routes: [
          GoRoute(
            path: '/discover',
            name: 'discover',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const DiscoverPage(),
            ),
          ),
          GoRoute(
            path: '/interests',
            name: 'interests',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const InterestsPage(),
            ),
          ),
          GoRoute(
            path: '/sell',
            name: 'sell',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const SellTicketsPage(),
            ),
          ),
          GoRoute(
            path: '/my-listings',
            name: 'my-listings',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const MyListingsPage(),
            ),
          ),
          GoRoute(
            path: '/profile',
            name: 'profile',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const ProfilePage(),
            ),
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Page not found: ${state.uri}'))),
  );
});

// Helper class to listen to Riverpod state changes
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(this.ref) {
    ref.listen(authProvider, (_, __) {
      notifyListeners();
    });
  }

  final Ref ref;

  @override
  void dispose() {
    // Important: don't dispose the provider
    super.dispose();
  }
}
