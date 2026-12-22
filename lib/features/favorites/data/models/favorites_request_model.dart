class FavoritesRequestModel {
  final String? query;
  final String? categoryId;
  final int page;
  final int limit;

  const FavoritesRequestModel({
    this.query,
    this.categoryId,
    this.page = 1,
    this.limit = 20,
  });

  Map<String, dynamic> toJson() => {
    if (query != null) 'query': query,
    if (categoryId != null) 'category_id': categoryId,
    'page': page,
    'limit': limit,
  };
}
