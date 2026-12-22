class FavoriteCategoryModel {
  final String id;
  final String name;
  final int count;

  const FavoriteCategoryModel({
    required this.id,
    required this.name,
    required this.count,
  });

  factory FavoriteCategoryModel.fromJson(Map<String, dynamic> json) {
    return FavoriteCategoryModel(
      id: json['id'].toString(),
      name: json['name'],
      count: json['count'],
    );
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'count': count};
}
