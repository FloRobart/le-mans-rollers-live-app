import 'package:le_mans_rollers_live_app/data/services/api/favorites/favorite_api_client.dart';

/// Reads and writes the favorite teams through the remote API.
class FavoriteRepositoryRemote {
  const FavoriteRepositoryRemote({required this.favoriteApiClient});

  final FavoriteApiClient favoriteApiClient;

  Future<List<String>> getFavorites() {
    return favoriteApiClient.getFavorites();
  }

  Future<void> addFavorite(String dossard) {
    return favoriteApiClient.addFavorite(dossard);
  }

  Future<void> removeFavorite(String dossard) {
    return favoriteApiClient.removeFavorite(dossard);
  }
}
