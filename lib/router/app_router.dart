import 'package:go_router/go_router.dart';
import '../screens/screens.dart';
import '../providers/providers.dart';

GoRouter createAppRouter(AuthProvider authProvider) {
  return GoRouter(
    redirect: (context, state) {
      final isLoggedIn = authProvider.isLoggedIn;

      // If not logged in and not on auth routes
      if (!isLoggedIn) {
        if (state.matchedLocation != '/login' && state.matchedLocation != '/signup') {
          return '/login';
        }
        return null;
      }

      // If logged in but trying to access auth routes
      if (isLoggedIn && (state.matchedLocation == '/login' || state.matchedLocation == '/signup')) {
        return '/';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/explore',
        builder: (context, state) => const ExploreScreen(),
      ),
      GoRoute(
        path: '/favorites',
        builder: (context, state) => const FavoritesScreen(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/workout-detail/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return WorkoutDetailScreen(workoutId: id);
        },
      ),
    ],
  );
}
