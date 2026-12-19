import '../../../../core/network/dio_client.dart';

import '../models/favorites_response_model.dart';

class FavoritesRemoteDataSource {
  final DioClient dioClient;

  FavoritesRemoteDataSource({required this.dioClient});

  Future<FavoritesResponseModel> getFavorites({
    int page = 1,
    int pageSize = 20,
  }) async {
    final response = await dioClient.get(
      '/api/Favorites',
      queryParameters: {'page': page, 'pageSize': pageSize},
    );

    return FavoritesResponseModel.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );
  }

  Future<void> addFavorite(String propertyId) async {
    await dioClient.post('/api/Favorites/$propertyId');
  }

  Future<void> removeFavorite(String propertyId) async {
    await dioClient.delete('/api/Favorites/$propertyId');
  }
}
