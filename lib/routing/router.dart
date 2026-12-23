import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/data/services/auth/auth_manager.dart';
import 'package:le_mans_rollers_live_app/routing/routes.dart';
import 'package:le_mans_rollers_live_app/ui/auth/code_entry/widgets/code_entry_screen.dart';
import 'package:le_mans_rollers_live_app/ui/auth/login/widgets/login_screen.dart';
import 'package:le_mans_rollers_live_app/ui/coach/widgets/coach_screen.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/app_shell.dart';
import 'package:le_mans_rollers_live_app/ui/favorites/widgets/favorites_screen.dart';
import 'package:le_mans_rollers_live_app/ui/live_edition/widgets/live_edition_screen.dart';
import 'package:le_mans_rollers_live_app/ui/ranking/widgets/ranking_screen.dart';
import 'package:le_mans_rollers_live_app/ui/settings/widgets/settings_screen.dart';
import 'package:le_mans_rollers_live_app/ui/team_detail/widgets/team_detail_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Provides the [GoRouter] of the application.
///
/// Every screen is reachable without an account: signing in is optional.
final routerProvider = Provider<GoRouter>((ref) {
  /* Lets the router check its redirection again when the user signs in, without being rebuilt:
     a new router would lose the screens currently open */
  final authStatusListenable = ValueNotifier<AuthStatus>(
    ref.read(authNotifierProvider),
  );
  ref.listen(
    authNotifierProvider,
    (_, authStatus) => authStatusListenable.value = authStatus,
  );
  ref.onDispose(authStatusListenable.dispose);

  final router = GoRouter(
    initialLocation: AppRoutes.ranking,
    refreshListenable: authStatusListenable,

    /* An unknown address leads to the ranking instead of an error page */
    onException: (context, state, router) => router.go(AppRoutes.ranking),

    redirect: (context, state) {
      final isAuthenticated =
          authStatusListenable.value == AuthStatus.authenticated;
      final isSigningIn = state.matchedLocation.startsWith(AppRoutes.login);

      /* A signed in user has nothing to do on the sign-in screens */
      return isAuthenticated && isSigningIn ? AppRoutes.settings : null;
    },

    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.ranking,
                builder: (context, state) => const RankingScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.favorites,
                builder: (context, state) => const FavoritesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.settings,
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),

      /* The screens below are outside of the tabs: they are displayed full screen above them */
      GoRoute(
        path: AppRoutes.teamPath,
        builder: (context, state) => TeamDetailScreen(
          dossard: state.pathParameters[AppRoutes.dossardParameter]!,
        ),
        routes: [
          GoRoute(
            path: AppRoutes.coachPath,
            builder: (context, state) => CoachScreen(
              dossard: state.pathParameters[AppRoutes.dossardParameter]!,
            ),
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.liveEdition,
        builder: (context, state) => const LiveEditionScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
        routes: [
          GoRoute(
            path: AppRoutes.codeEntryPath,
            builder: (context, state) => const CodeEntryScreen(),
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);

  return router;
});
