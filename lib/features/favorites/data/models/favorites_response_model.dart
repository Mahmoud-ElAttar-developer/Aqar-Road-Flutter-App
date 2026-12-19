import 'favorite_model.dart';

class FavoritesResponseModel {
  final List<FavoriteModel> items;
  final int page;
  final int pageSize;
  final int totalCount;
  final int totalPages;

  const FavoritesResponseModel({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.totalCount,
    required this.totalPages,
  });

  factory FavoritesResponseModel.fromJson(Map<String, dynamic> json) {
    return FavoritesResponseModel(
      items: (json['items'] as List<dynamic>? ?? [])
          .map(
            (item) =>
                FavoriteModel.fromJson(Map<String, dynamic>.from(item as Map)),
          )
          .toList(),
      page: (json['page'] as num?)?.toInt() ?? 1,
      pageSize: (json['pageSize'] as num?)?.toInt() ?? 20,
      totalCount: (json['totalCount'] as num?)?.toInt() ?? 0,
      totalPages: (json['totalPages'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    'items': items.map((item) => item.toJson()).toList(),
    'page': page,
    'pageSize': pageSize,
    'totalCount': totalCount,
    'totalPages': totalPages,
  };
}
