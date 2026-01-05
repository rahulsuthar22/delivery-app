import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/home/presentation/pages/main_scaffold.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/otp_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/earnings/presentation/pages/pocket_page.dart';
import '../../features/gigs/presentation/pages/gigs_page.dart';
import '../../features/offers/presentation/pages/offers_page.dart';
import '../../features/bazaar/presentation/pages/bazaar_page.dart';
import '../../features/support/presentation/pages/help_center_page.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import 'go_router_refresh_stream.dart';

class AppRouter {
  static final GlobalKey<NavigatorState> _rootNavigatorKey =
      GlobalKey<NavigatorState>();
  static final GlobalKey<NavigatorState> _sectionANavigatorKey =
      GlobalKey<NavigatorState>();

  static GoRouter createRouter(AuthBloc authBloc) {
    return GoRouter(
      navigatorKey: _rootNavigatorKey,
      initialLocation: '/feed',
      refreshListenable: GoRouterRefreshStream(authBloc.stream),
      redirect: (context, state) {
        final authState = authBloc.state;
        final isLoggingIn =
            state.matchedLocation == '/login' ||
            state.matchedLocation == '/otp';

        if (authState.status == AuthStatus.authenticated) {
          if (isLoggingIn) return '/feed';
        } else {
          if (!isLoggingIn && authState.status != AuthStatus.initial) {
            return '/login';
          }
        }

        // Handle OTP screen navigation
        if (authState.status == AuthStatus.otpSent &&
            state.matchedLocation != '/otp') {
          return '/otp';
        }

        return null;
      },
      routes: [
        GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
        GoRoute(
          path: '/otp',
          builder: (context, state) {
            final phoneNumber = authBloc.state.phoneNumber ?? '';
            return OtpPage(phoneNumber: phoneNumber);
          },
        ),
        GoRoute(
          path: '/profile',
          builder: (context, state) => const ProfilePage(),
        ),
        GoRoute(
          path: '/help',
          builder: (context, state) => const HelpCenterPage(),
        ),
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) {
            return MainScaffold(navigationShell: navigationShell);
          },
          branches: [
            StatefulShellBranch(
              navigatorKey: _sectionANavigatorKey,
              routes: [
                GoRoute(
                  path: '/feed',
                  builder: (context, state) => const HomePage(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/pocket',
                  builder: (context, state) => const PocketPage(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/gigs',
                  builder: (context, state) => const GigsPage(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/offers',
                  builder: (context, state) => const OffersPage(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/bazaar',
                  builder: (context, state) => const BazaarPage(),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
