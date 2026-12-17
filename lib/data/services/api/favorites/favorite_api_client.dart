import 'package:le_mans_rollers_live_app/config/app_config.dart';
import 'package:le_mans_rollers_live_app/data/services/api/api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [FavoriteApiClient].
final favoriteApiClientProvider = Provider<FavoriteApiClient>((ref) {
  return FavoriteApiClient(apiClient: ref.read(apiClientProvider));
});

/// Favorites specific API wrapper using the shared [ApiClient] transport.
///
/// Every request needs a signed in user: favorites are stored in the account.
class FavoriteApiClient {
  const FavoriteApiClient({required this.apiClient});

  final ApiClient apiClient;

  static final String _baseUrl = '${AppConfig.dataUrl}/favorites';

  /// Gets the dossards of the favorite teams of the user.
  Future<List<String>> getFavorites() async {
    final response = await apiClient.request(HttpMethod.get, _baseUrl);
    final dossards =
        (response.data as Map<String, dynamic>)['dossards'] as List<dynamic>;

    return dossards.cast<String>();
  }

  /// Adds a team to the favorites of the user.
  Future<void> addFavorite(String dossard) async {
    await apiClient.request(HttpMethod.put, _favoriteUrl(dossard));
  }

  /// Removes a team from the favorites of the user.
  Future<void> removeFavorite(String dossard) async {
    await apiClient.request(HttpMethod.delete, _favoriteUrl(dossard));
  }

  String _favoriteUrl(String dossard) =>
      '$_baseUrl/${Uri.encodeComponent(dossard)}';
}
