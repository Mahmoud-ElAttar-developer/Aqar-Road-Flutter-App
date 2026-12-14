import '../datasources/favorites_local_data_source.dart';
import '../models/favorite_model.dart';

class FavoritesRepository {
  final FavoritesLocalDataSource localDataSource;

  FavoritesRepository({required this.localDataSource});

  Future<List<FavoriteModel>> getFavorites() async {
    return await localDataSource.getFavorites();
  }

  Future<void> addFavorite(FavoriteModel favorite) async {
    await localDataSource.addFavorite(favorite);
  }

  Future<void> removeFavorite(String propertyId) async {
    await localDataSource.removeFavorite(propertyId);
  }

  Future<bool> isFavorite(String propertyId) async {
    return await localDataSource.isFavorite(propertyId);
  }

  Future<void> clearFavorites() async {
    await localDataSource.clearFavorites();
  }
}
