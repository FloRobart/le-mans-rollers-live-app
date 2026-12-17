import 'package:le_mans_rollers_live_app/data/repositories/favorites/favorite_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [FavoritesUseCase].
final favoritesUseCaseProvider = Provider<FavoritesUseCase>((ref) {
  return FavoritesUseCase(
    favoriteRepository: ref.read(favoriteRepositoryProvider),
  );
});

/// Use case for the favorite teams stored in the account of the signed in user.
class FavoritesUseCase {
  const FavoritesUseCase({required this.favoriteRepository});

  final FavoriteRepository favoriteRepository;

  /// Gets the dossards of the favorite teams of the account.
  Future<Set<String>> getFavorites() {
    return favoriteRepository.getFavorites();
  }

  /// Saves the favorites chosen before signing in, then gets every favorite of the account.
  Future<Set<String>> mergeFavorites(Set<String> chosenBeforeSignIn) async {
    final accountFavorites = await favoriteRepository.getFavorites();

    for (final dossard in chosenBeforeSignIn.difference(accountFavorites)) {
      await favoriteRepository.addFavorite(dossard);
    }

    return {...accountFavorites, ...chosenBeforeSignIn};
  }

  Future<void> addFavorite(String dossard) {
    return favoriteRepository.addFavorite(dossard);
  }

  Future<void> removeFavorite(String dossard) {
    return favoriteRepository.removeFavorite(dossard);
  }
}
