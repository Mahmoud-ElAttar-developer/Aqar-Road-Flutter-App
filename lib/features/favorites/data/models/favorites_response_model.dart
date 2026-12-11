import 'favorite_category_model.dart';
import 'favorite_model.dart';

class FavoritesResponseModel {
  final List<FavoriteCategoryModel> categories;
  final List<FavoriteModel> favorites;
  final int page;
  final int limit;
  final int total;

  const FavoritesResponseModel({
    required this.categories,
    required this.favorites,
    required this.page,
    required this.limit,
    required this.total,
  });

  factory FavoritesResponseModel.fromJson(Map<String, dynamic> json) {
    return FavoritesResponseModel(
      categories: (json['categories'] as List)
          .map((e) => FavoriteCategoryModel.fromJson(e))
          .toList(),
      favorites: (json['favorites'] as List)
          .map((e) => FavoriteModel.fromJson(e))
          .toList(),
      page: json['page'],
      limit: json['limit'],
      total: json['total'],
    );
  }

  Map<String, dynamic> toJson() => {
    'categories': categories.map((e) => e.toJson()).toList(),
    'favorites': favorites.map((e) => e.toJson()).toList(),
    'page': page,
    'limit': limit,
    'total': total,
  };
}