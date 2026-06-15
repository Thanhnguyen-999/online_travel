import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/domain/models/user.dart';
import '../../features/auth/presentation/providers/auth_controller.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/cost_estimator/domain/models/trip_plan.dart';
import '../../features/cost_estimator/presentation/screens/estimate_result_screen.dart';
import '../../features/cost_estimator/presentation/screens/estimator_screen.dart';
import '../../features/destinations/domain/models/media_item.dart';
import '../../features/destinations/presentation/screens/destination_detail_screen.dart';
import '../../features/destinations/presentation/screens/home_screen.dart';
import '../../features/destinations/presentation/screens/search_screen.dart';
import '../../features/destinations/presentation/screens/service_detail_screen.dart';
import '../../features/media/presentation/screens/media_gallery_screen.dart';
import '../../features/media/presentation/screens/photo_viewer_screen.dart';
import '../../features/media/presentation/screens/video_player_screen.dart';
import '../../features/profile/presentation/screens/coin_history_screen.dart';
import '../../features/profile/presentation/screens/my_reviews_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/reviews/presentation/screens/reviews_screen.dart';
import '../../features/reviews/presentation/screens/write_review_screen.dart';
import '../app_shell.dart';
import '../splash_screen.dart';
import 'route_paths.dart';

part 'app_router.g.dart';

/// Các đường dẫn yêu cầu đăng nhập.
bool _requiresAuth(String location) =>
    location.startsWith(RoutePaths.profile) ||
    location.endsWith('/reviews/write');

@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  // Đăng nhập/đăng xuất → GoRouter tính lại redirect mà không rebuild router
  // (rebuild sẽ mất navigation stack).
  final authListenable = ValueNotifier<AsyncValue<User?>>(
    ref.read(authControllerProvider),
  );
  ref
    ..onDispose(authListenable.dispose)
    ..listen(authControllerProvider, (_, next) => authListenable.value = next);

  return GoRouter(
    initialLocation: RoutePaths.splash,
    debugLogDiagnostics: kDebugMode,
    refreshListenable: authListenable,
    redirect: (context, state) {
      final loggedIn = authListenable.value.value != null;
      final location = state.uri.toString();

      if (!loggedIn && _requiresAuth(state.matchedLocation)) {
        return '${RoutePaths.login}?from=${Uri.encodeComponent(location)}';
      }
      if (loggedIn &&
          (state.matchedLocation == RoutePaths.login ||
              state.matchedLocation == RoutePaths.register)) {
        final from = state.uri.queryParameters['from'];
        return from ?? RoutePaths.home;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: RoutePaths.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RoutePaths.login,
        builder: (context, state) => LoginScreen(
          redirectTo: state.uri.queryParameters['from'],
        ),
      ),
      GoRoute(
        path: RoutePaths.register,
        builder: (context, state) => RegisterScreen(
          redirectTo: state.uri.queryParameters['from'],
        ),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.home,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.search,
                builder: (context, state) => const SearchScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.estimator,
                builder: (context, state) => EstimatorScreen(
                  initialDestinationId: state.uri.queryParameters['dest'],
                ),
                routes: [
                  GoRoute(
                    path: 'result',
                    builder: (context, state) => EstimateResultScreen(
                      plan: state.extra as TripPlan?,
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.profile,
                builder: (context, state) => const ProfileScreen(),
                routes: [
                  GoRoute(
                    path: 'my-reviews',
                    builder: (context, state) => const MyReviewsScreen(),
                  ),
                  GoRoute(
                    path: 'coins',
                    builder: (context, state) => const CoinHistoryScreen(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/destination/:id',
        builder: (context, state) => DestinationDetailScreen(
          destinationId: state.pathParameters['id']!,
        ),
        routes: [
          GoRoute(
            path: 'service/:serviceId',
            builder: (context, state) => ServiceDetailScreen(
              destinationId: state.pathParameters['id']!,
              serviceId: state.pathParameters['serviceId']!,
            ),
          ),
          GoRoute(
            path: 'media',
            builder: (context, state) => MediaGalleryScreen(
              destinationId: state.pathParameters['id']!,
            ),
            routes: [
              GoRoute(
                path: 'photo/:index',
                builder: (context, state) => PhotoViewerScreen(
                  destinationId: state.pathParameters['id']!,
                  initialIndex:
                      int.tryParse(state.pathParameters['index']!) ?? 0,
                ),
              ),
              GoRoute(
                path: 'video',
                builder: (context, state) => VideoPlayerScreen(
                  media: state.extra as MediaItem?,
                ),
              ),
            ],
          ),
          GoRoute(
            path: 'reviews',
            builder: (context, state) => ReviewsScreen(
              destinationId: state.pathParameters['id']!,
            ),
            routes: [
              GoRoute(
                path: 'write',
                builder: (context, state) => WriteReviewScreen(
                  destinationId: state.pathParameters['id']!,
                ),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
