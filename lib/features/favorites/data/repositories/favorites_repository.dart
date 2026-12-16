import '../datasources/favorites_remote_data_source.dart';
import '../models/favorite_model.dart';

class FavoritesRepository {
  final FavoritesRemoteDataSource remoteDataSource;

  FavoritesRepository({required this.remoteDataSource});

  Future<List<FavoriteModel>> getFavorites({
    int page = 1,
    int pageSize = 20,
  }) async {
    final response = await remoteDataSource.getFavorites(
      page: page,
      pageSize: pageSize,
    );

    return response.items;
  }

  Future<void> addFavorite(String propertyId) async {
    await remoteDataSource.addFavorite(propertyId);
  }

  Future<void> removeFavorite(String propertyId) async {
    await remoteDataSource.removeFavorite(propertyId);
  }
}
