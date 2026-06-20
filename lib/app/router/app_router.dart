import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/domain/models/user.dart';
import '../../features/auth/presentation/providers/auth_controller.dart';
import '../../features/auth/presentation/screens/email_verification_screen.dart';
import '../../features/auth/presentation/screens/gender_selection_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/password_reset_screen.dart';
import '../../features/auth/presentation/screens/profile_picture_screen.dart';
import '../../features/auth/presentation/screens/profile_setup_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/booking/domain/booking_draft.dart';
import '../../features/booking/presentation/screens/booking_confirmed_screen.dart';
import '../../features/booking/presentation/screens/choose_date_screen.dart';
import '../../features/booking/presentation/screens/confirm_booking_screen.dart';
import '../../features/booking/presentation/screens/make_payment_screen.dart';
import '../../features/booking/presentation/screens/review_reservation_screen.dart';
import '../../features/chat/domain/chat_models.dart';
import '../../features/chat/presentation/screens/chat_conversation_screen.dart';
import '../../features/chat/presentation/screens/chat_list_screen.dart';
import '../../features/cost_estimator/domain/models/trip_plan.dart';
import '../../features/cost_estimator/presentation/screens/estimate_result_screen.dart';
import '../../features/cost_estimator/presentation/screens/estimator_screen.dart';
import '../../features/destinations/domain/models/media_item.dart';
import '../../features/destinations/presentation/screens/destination_detail_screen.dart';
import '../../features/destinations/presentation/screens/home_screen.dart';
import '../../features/destinations/presentation/screens/place_booking_screen.dart';
import '../../features/destinations/presentation/screens/search_screen.dart';
import '../../features/destinations/presentation/screens/service_detail_screen.dart';
import '../../features/media/presentation/screens/media_gallery_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/media/presentation/screens/photo_viewer_screen.dart';
import '../../features/media/presentation/screens/video_player_screen.dart';
import '../../features/more/presentation/screens/coming_soon_screen.dart';
import '../../features/profile/presentation/screens/coin_history_screen.dart';
import '../../features/profile/presentation/screens/my_reviews_screen.dart';
import '../../features/preferences/presentation/screens/filter_screen.dart';
import '../../features/preferences/presentation/screens/select_activities_screen.dart';
import '../../features/preferences/presentation/screens/select_language_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/schedule/domain/schedule_item.dart';
import '../../features/schedule/presentation/screens/add_schedule_screen.dart';
import '../../features/schedule/presentation/screens/schedule_screen.dart';
import '../../features/schedule/presentation/screens/service_picker_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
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
        path: RoutePaths.onboarding,
        builder: (context, state) => const OnboardingScreen(),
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
      GoRoute(
        path: RoutePaths.passwordReset,
        builder: (context, state) => const PasswordResetScreen(),
      ),
      GoRoute(
        path: RoutePaths.emailVerification,
        builder: (context, state) => const EmailVerificationScreen(),
      ),
      GoRoute(
        path: RoutePaths.profilePicture,
        builder: (context, state) => const ProfilePictureScreen(),
      ),
      GoRoute(
        path: RoutePaths.profileSetup,
        builder: (context, state) => const ProfileSetupScreen(),
      ),
      GoRoute(
        path: RoutePaths.genderSelection,
        builder: (context, state) => const GenderSelectionScreen(),
      ),
      // Luồng đặt chỗ
      GoRoute(
        path: '/booking/confirm',
        builder: (context, state) => ConfirmBookingScreen(
          destinationId: state.uri.queryParameters['dest']!,
        ),
      ),
      GoRoute(
        path: RoutePaths.makePayment,
        builder: (context, state) =>
            MakePaymentScreen(draft: state.extra as BookingDraft),
      ),
      GoRoute(
        path: RoutePaths.reviewReservation,
        builder: (context, state) =>
            ReviewReservationScreen(draft: state.extra as BookingDraft),
      ),
      GoRoute(
        path: RoutePaths.bookingConfirmed,
        builder: (context, state) => const BookingConfirmedScreen(),
      ),
      GoRoute(
        path: RoutePaths.chooseDate,
        builder: (context, state) =>
            ChooseDateScreen(initial: state.extra as DateSelection?),
      ),
      GoRoute(
        path: RoutePaths.chatConversation,
        builder: (context, state) =>
            ChatConversationScreen(conversation: state.extra as ChatConversation),
      ),
      GoRoute(
        path: RoutePaths.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: RoutePaths.filter,
        builder: (context, state) => const FilterScreen(),
      ),
      GoRoute(
        path: RoutePaths.activities,
        builder: (context, state) => const SelectActivitiesScreen(),
      ),
      GoRoute(
        path: RoutePaths.language,
        builder: (context, state) => const SelectLanguageScreen(),
      ),
      GoRoute(
        path: RoutePaths.scheduleAdd,
        builder: (context, state) {
          final extra = state.extra;
          return AddScheduleScreen(
            existing: extra is ScheduleItem ? extra : null,
            initialDate: extra is DateTime ? extra : null,
          );
        },
      ),
      GoRoute(
        path: RoutePaths.servicePicker,
        builder: (context, state) => const ServicePickerScreen(),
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
                path: RoutePaths.chat,
                builder: (context, state) => const ChatListScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.schedule,
                builder: (context, state) => const ScheduleScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.saved,
                builder: (context, state) => const ComingSoonScreen(
                  title: 'Saved',
                  icon: Icons.favorite_border_rounded,
                  message: 'Các điểm đến đã lưu sẽ hiển thị tại đây.',
                ),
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
      // Search & Estimator — ngoài shell, mở chồng lên (có nút back).
      GoRoute(
        path: RoutePaths.search,
        builder: (context, state) => const SearchScreen(),
      ),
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
      GoRoute(
        path: '/destination/:id',
        builder: (context, state) => DestinationDetailScreen(
          destinationId: state.pathParameters['id']!,
        ),
        routes: [
          GoRoute(
            path: 'booking',
            builder: (context, state) => PlaceBookingScreen(
              destinationId: state.pathParameters['id']!,
            ),
          ),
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
