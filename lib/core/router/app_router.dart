import 'package:eventix/core/router/app_routes.dart';
import 'package:eventix/presentation/widgets/shared/home_shell.dart';
import 'package:eventix/presentation/providers/auth/auth_notifier.dart';
import 'package:eventix/presentation/providers/auth/auth_view_state.dart';
import 'package:eventix/presentation/screens/auth/login_screen.dart';
import 'package:eventix/presentation/screens/auth/register_screen.dart';
import 'package:eventix/presentation/screens/events/event_detail_screen.dart';
import 'package:eventix/presentation/screens/events/events_screen.dart';
import 'package:eventix/presentation/screens/profile/profile_screen.dart';
import 'package:eventix/presentation/screens/reservations/my_reservations_screen.dart';
import 'package:eventix/presentation/screens/reservations/reservation_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  AppRouter._();

  static final Provider<GoRouter> provider = Provider<GoRouter>((Ref ref) {
    final ValueNotifier<int> refresh = ValueNotifier<int>(0);
    ref.listen<AuthViewState>(AuthNotifier.provider, (
      AuthViewState? previous,
      AuthViewState next,
    ) {
      if (previous?.user?.id != next.user?.id) {
        refresh.value++;
      }
    });

    final GoRouter router = GoRouter(
      initialLocation: AppRoutes.events,
      refreshListenable: refresh,
      redirect: (BuildContext context, GoRouterState state) {
        final bool isLoggedIn = ref.read(AuthNotifier.provider).isAuthenticated;
        final String location = state.matchedLocation;
        final bool isAuthRoute =
            location == AppRoutes.login || location == AppRoutes.register;
        if (!isLoggedIn && !isAuthRoute) {
          return AppRoutes.login;
        }
        if (isLoggedIn && isAuthRoute) {
          return AppRoutes.events;
        }
        return null;
      },
      routes: <RouteBase>[
        GoRoute(
          path: AppRoutes.login,
          builder: (BuildContext context, GoRouterState state) =>
              const LoginScreen(),
        ),
        GoRoute(
          path: AppRoutes.register,
          builder: (BuildContext context, GoRouterState state) =>
              const RegisterScreen(),
        ),
        StatefulShellRoute.indexedStack(
          builder:
              (
                BuildContext context,
                GoRouterState state,
                StatefulNavigationShell shell,
              ) => HomeShell(navigationShell: shell),
          branches: <StatefulShellBranch>[
            StatefulShellBranch(
              routes: <RouteBase>[
                GoRoute(
                  path: AppRoutes.events,
                  builder: (BuildContext context, GoRouterState state) =>
                      const EventsScreen(),
                  routes: <RouteBase>[
                    GoRoute(
                      path: ':id',
                      builder: (BuildContext context, GoRouterState state) =>
                          EventDetailScreen(
                            eventId: state.pathParameters['id'] ?? '',
                          ),
                    ),
                  ],
                ),
              ],
            ),
            StatefulShellBranch(
              routes: <RouteBase>[
                GoRoute(
                  path: AppRoutes.reservations,
                  builder: (BuildContext context, GoRouterState state) =>
                      const MyReservationsScreen(),
                  routes: <RouteBase>[
                    GoRoute(
                      path: ':id',
                      builder: (BuildContext context, GoRouterState state) =>
                          ReservationDetailScreen(
                            reservationId: state.pathParameters['id'] ?? '',
                          ),
                    ),
                  ],
                ),
              ],
            ),
            StatefulShellBranch(
              routes: <RouteBase>[
                GoRoute(
                  path: AppRoutes.profile,
                  builder: (BuildContext context, GoRouterState state) =>
                      const ProfileScreen(),
                ),
              ],
            ),
          ],
        ),
      ],
    );

    ref.onDispose(() {
      router.dispose();
      refresh.dispose();
    });
    return router;
  });
}
