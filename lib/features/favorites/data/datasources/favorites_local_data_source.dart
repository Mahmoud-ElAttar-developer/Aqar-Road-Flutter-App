import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/favorite_model.dart';

class FavoritesLocalDataSource {
  final SharedPreferences sharedPreferences;

  FavoritesLocalDataSource({required this.sharedPreferences});

  static const String _favoritesKey = 'saved_favorites';

  Future<List<FavoriteModel>> getFavorites() async {
    final favoritesJson = sharedPreferences.getString(_favoritesKey);

    if (favoritesJson == null || favoritesJson.isEmpty) {
      return [];
    }

    try {
      final List<dynamic> decodedData = jsonDecode(favoritesJson);

      return decodedData
          .map(
            (item) => FavoriteModel.fromJson(Map<String, dynamic>.from(item)),
          )
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveFavorites(List<FavoriteModel> favorites) async {
    final encodedData = jsonEncode(
      favorites.map((favorite) => favorite.toJson()).toList(),
    );

    await sharedPreferences.setString(_favoritesKey, encodedData);
  }

  Future<void> addFavorite(FavoriteModel favorite) async {
    final favorites = await getFavorites();

    final alreadyExists = favorites.any((item) => item.id == favorite.id);

    if (alreadyExists) return;

    await saveFavorites([...favorites, favorite]);
  }

  Future<void> removeFavorite(String propertyId) async {
    final favorites = await getFavorites();

    favorites.removeWhere((favorite) => favorite.id == propertyId);

    await saveFavorites(favorites);
  }

  Future<bool> isFavorite(String propertyId) async {
    final favorites = await getFavorites();

    return favorites.any((favorite) => favorite.id == propertyId);
  }

  Future<void> clearFavorites() async {
    await sharedPreferences.remove(_favoritesKey);
  }
}
