class FavoriteModel {
  final String id;
  final String title;
  final String purpose;
  final String status;
  final String propertyType;
  final double price;
  final String currency;
  final double areaSqm;
  final int? bedrooms;
  final int? bathrooms;
  final String? primaryImage;
  final String city;
  final String state;
  final DateTime? publishedAt;
  final DateTime savedAt;

  const FavoriteModel({
    required this.id,
    required this.title,
    required this.purpose,
    required this.status,
    required this.propertyType,
    required this.price,
    required this.currency,
    required this.areaSqm,
    this.bedrooms,
    this.bathrooms,
    this.primaryImage,
    required this.city,
    required this.state,
    this.publishedAt,
    required this.savedAt,
  });

  String get location =>
      [city, state].where((value) => value.trim().isNotEmpty).join(', ');

  List<String> get images =>
      primaryImage == null || primaryImage!.isEmpty ? [] : [primaryImage!];

  factory FavoriteModel.fromJson(Map<String, dynamic> json) {
    return FavoriteModel(
      id: json['propertyId'].toString(),
      title: json['title']?.toString() ?? '',
      purpose: json['purpose']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      propertyType: json['propertyType']?.toString() ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0,
      currency: json['currency']?.toString() ?? '',
      areaSqm: (json['areaSize'] as num?)?.toDouble() ?? 0,
      bedrooms: (json['bedroomsCount'] as num?)?.toInt(),
      bathrooms: (json['bathroomsCount'] as num?)?.toInt(),
      primaryImage: json['primaryImage']?.toString(),
      city: json['city']?.toString() ?? '',
      state: json['state']?.toString() ?? '',
      publishedAt: json['publishedAtUtc'] == null
          ? null
          : DateTime.tryParse(json['publishedAtUtc'].toString()),
      savedAt: DateTime.parse(json['favoritedAtUtc'].toString()),
    );
  }

  Map<String, dynamic> toJson() => {
    'propertyId': id,
    'title': title,
    'purpose': purpose,
    'status': status,
    'propertyType': propertyType,
    'price': price,
    'currency': currency,
    'areaSize': areaSqm,
    'bedroomsCount': bedrooms,
    'bathroomsCount': bathrooms,
    'primaryImage': primaryImage,
    'city': city,
    'state': state,
    'publishedAtUtc': publishedAt?.toIso8601String(),
    'favoritedAtUtc': savedAt.toIso8601String(),
  };
}
