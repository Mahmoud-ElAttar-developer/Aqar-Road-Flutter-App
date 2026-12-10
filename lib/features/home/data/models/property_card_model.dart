class PropertyCardModel {
  final String id;
  final String title;
  final String city;
  final String district;
  final double price;
  final String currency;
  final double areaSqm;
  final int bedrooms;
  final int bathrooms;
  final String imageUrl;
  final bool isFavorite;

  const PropertyCardModel({
    required this.id,
    required this.title,
    required this.city,
    required this.district,
    required this.price,
    required this.currency,
    required this.areaSqm,
    required this.bedrooms,
    required this.bathrooms,
    required this.imageUrl,
    required this.isFavorite,
  });

  factory PropertyCardModel.fromJson(Map<String, dynamic> json) {
    return PropertyCardModel(
      id: json['id'].toString(),
      title: json['title'],
      city: json['city'],
      district: json['district'],
      price: (json['price'] as num).toDouble(),
      currency: json['currency'],
      areaSqm: (json['area_sqm'] as num).toDouble(),
      bedrooms: json['bedrooms'],
      bathrooms: json['bathrooms'],
      imageUrl: json['image_url'],
      isFavorite: json['is_favorite'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'city': city,
    'district': district,
    'price': price,
    'currency': currency,
    'area_sqm': areaSqm,
    'bedrooms': bedrooms,
    'bathrooms': bathrooms,
    'image_url': imageUrl,
    'is_favorite': isFavorite,
  };
}
