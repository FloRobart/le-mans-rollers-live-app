import 'package:le_mans_rollers_live_app/data/repositories/favorites/favorite_repository_impl.dart';
import 'package:le_mans_rollers_live_app/data/repositories/favorites/favorite_repository_remote.dart';
import 'package:le_mans_rollers_live_app/data/services/api/favorites/favorite_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [FavoriteRepository].
final favoriteRepositoryProvider = Provider<FavoriteRepository>((ref) {
  final remote = FavoriteRepositoryRemote(
    favoriteApiClient: ref.read(favoriteApiClientProvider),
  );

  return FavoriteRepositoryImpl(remote: remote);
});

/// Repository interface for the favorite teams stored in the account of the signed in user.
abstract class FavoriteRepository {
  /// Gets the dossards of the favorite teams.
  Future<Set<String>> getFavorites();

  Future<void> addFavorite(String dossard);

  Future<void> removeFavorite(String dossard);
}
