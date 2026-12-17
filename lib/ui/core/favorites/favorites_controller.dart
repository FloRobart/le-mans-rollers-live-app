import 'package:flutter/foundation.dart';
import 'package:le_mans_rollers_live_app/data/services/auth/auth_manager.dart';
import 'package:le_mans_rollers_live_app/domain/use_cases/favorites/favorites_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the dossards of the favorite teams of the user.
final favoritesControllerProvider =
    NotifierProvider<FavoritesController, Set<String>>(FavoritesController.new);

/// Holds the favorite teams of the user.
///
/// Without an account the favorites only live as long as the application stays open.
/// Signing in saves them in the account, favorites chosen before signing in included.
class FavoritesController extends Notifier<Set<String>> {
  @override
  Set<String> build() {
    ref.listen(authNotifierProvider, (_, authStatus) {
      if (authStatus == AuthStatus.authenticated) {
        _synchronizeWithAccount();
      }
    }, fireImmediately: true);

    return const {};
  }

  /// Adds the team to the favorites, or removes it when it already is one.
  ///
  /// The change is displayed at once and cancelled if the account cannot be updated.
  /// Returns false when the change had to be cancelled.
  Future<bool> toggle(String dossard) async {
    final previousFavorites = state;
    final wasFavorite = previousFavorites.contains(dossard);

    state = wasFavorite
        ? previousFavorites.difference({dossard})
        : {...previousFavorites, dossard};

    if (!ref.read(authNotifierProvider.notifier).isAuthenticated) {
      return true;
    }

    try {
      final useCase = ref.read(favoritesUseCaseProvider);
      await (wasFavorite
          ? useCase.removeFavorite(dossard)
          : useCase.addFavorite(dossard));

      return true;
    } catch (error) {
      debugPrint('FavoritesController: unable to save the favorite: $error');
      state = previousFavorites;

      return false;
    }
  }

  /// Merges the favorites of the account with the ones chosen before signing in.
  Future<void> _synchronizeWithAccount() async {
    try {
      final mergedFavorites = await ref
          .read(favoritesUseCaseProvider)
          .mergeFavorites(state);

      /* Favorites toggled while the account was being read are kept */
      state = {...mergedFavorites, ...state};
    } catch (error) {
      debugPrint(
        'FavoritesController: unable to read the favorites of the account: $error',
      );
    }
  }
}
