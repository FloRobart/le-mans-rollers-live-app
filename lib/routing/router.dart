import 'package:le_mans_roller_live_app/data/services/auth/auth_manager.dart';
import 'package:le_mans_roller_live_app/routing/routes.dart';
import 'package:le_mans_roller_live_app/ui/auth/code_entry/widgets/code_entry_screen.dart';
import 'package:le_mans_roller_live_app/ui/auth/login/widgets/login_screen.dart';
import 'package:le_mans_roller_live_app/ui/teams/widgets/team_screen.dart';
import 'package:le_mans_roller_live_app/ui/profile/widgets/profile_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Fournit une instance asynchrone de [GoRouter] configuré avec les routes de l'application et la logique de redirection basée sur l'état d'authentification.
final routerProvider = Provider<GoRouter>((ref) {
  final authStatus = ref.watch(authNotifierProvider);

  return GoRouter(
    initialLocation: AppRoutes.home,
    debugLogDiagnostics: true,
    onException: (context, state, router) {
      router.go(AppRoutes.home);
    },

    redirect: (context, state) {
      final isAuth = authStatus == AuthStatus.authenticated;
      final isUnknown = authStatus == AuthStatus.unknown;

      final isAuthRoute =
          state.matchedLocation == AppRoutes.login ||
          state.matchedLocation == AppRoutes.codeEntry ||
          state.matchedLocation == AppRoutes.home;

      // Statut inconnu → on attend de savoir si l'utilisateur est connecté ou pas
      if (isUnknown) {
        return null;
      }

      // Non connecté → accès seulement aux routes auth
      if (!isAuth && !isAuthRoute) {
        return AppRoutes.login;
      }

      // Connecté → pas accès login
      if (isAuth && isAuthRoute) {
        return AppRoutes.home;
      }

      return null;
    },

    routes: [
      GoRoute(path: AppRoutes.home, builder: (_, _) => const TeamScreen()),
      GoRoute(path: AppRoutes.login, builder: (_, _) => const LoginScreen()),
      GoRoute(
        path: AppRoutes.codeEntry,
        builder: (_, _) => const CodeEntryScreen(),
      ),
      GoRoute(
        path: AppRoutes.profile,
        builder: (_, _) => const ProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.operations,
        builder: (_, _) => const TeamScreen(),
      ),
    ],
  );
});
