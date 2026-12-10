class FavoriteModel {
  final String id;
  final String title;
  final String location;
  final double price;
  final String currency;
  final double areaSqm;
  final int bedrooms;
  final int bathrooms;
  final List<String> images;
  final bool isVerified;
  final DateTime savedAt;

  const FavoriteModel({
    required this.id,
    required this.title,
    required this.location,
    required this.price,
    required this.currency,
    required this.areaSqm,
    required this.bedrooms,
    required this.bathrooms,
    required this.images,
    required this.isVerified,
    required this.savedAt,
  });

  factory FavoriteModel.fromJson(Map<String, dynamic> json) {
    return FavoriteModel(
      id: json['id'].toString(),
      title: json['title'],
      location: json['location'],
      price: (json['price'] as num).toDouble(),
      currency: json['currency'],
      areaSqm: (json['area_sqm'] as num).toDouble(),
      bedrooms: json['bedrooms'],
      bathrooms: json['bathrooms'],
      images: (json['images'] as List).map((e) => e.toString()).toList(),
      isVerified: json['is_verified'],
      savedAt: DateTime.parse(json['saved_at']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'location': location,
    'price': price,
    'currency': currency,
    'area_sqm': areaSqm,
    'bedrooms': bedrooms,
    'bathrooms': bathrooms,
    'images': images,
    'is_verified': isVerified,
    'saved_at': savedAt.toIso8601String(),
  };
}