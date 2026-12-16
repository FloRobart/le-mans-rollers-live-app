import 'package:le_mans_rollers_live_app/data/repositories/favorites/favorite_repository.dart';
import 'package:le_mans_rollers_live_app/data/repositories/favorites/favorite_repository_remote.dart';

class FavoriteRepositoryImpl implements FavoriteRepository {
  const FavoriteRepositoryImpl({required this.remote});

  final FavoriteRepositoryRemote remote;

  @override
  Future<Set<String>> getFavorites() async {
    final dossards = await remote.getFavorites();

    return dossards.toSet();
  }

  @override
  Future<void> addFavorite(String dossard) {
    return remote.addFavorite(dossard);
  }

  @override
  Future<void> removeFavorite(String dossard) {
    return remote.removeFavorite(dossard);
  }
}
