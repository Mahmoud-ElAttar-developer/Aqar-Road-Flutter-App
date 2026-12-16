class PropertyCardModel {
  final String id;
  final String title;
  final String purpose;
  final String status;
  final String propertyType;
  final double price;
  final String currency;
  final double areaSize;
  final String areaUnit;
  final String? rentPeriod;
  final int bedroomsCount;
  final int bathroomsCount;
  final String? primaryImage;
  final String city;
  final String state;
  final DateTime? publishedAtUtc;
  final bool isFavorited;

  const PropertyCardModel({
    required this.id,
    required this.title,
    this.purpose = 'Sale',
    this.status = 'Available',
    this.propertyType = 'Apartment',
    required this.price,
    required this.currency,
    required this.areaSize,
    this.areaUnit = 'SquareMeter',
    this.rentPeriod,
    required this.bedroomsCount,
    required this.bathroomsCount,
    this.primaryImage,
    required this.city,
    required this.state,
    this.publishedAtUtc,
    this.isFavorited = false,
  });

  // Backwards-compatible getters for existing callers.
  String get district => state;
  double get areaSqm => areaSize;
  int get bedrooms => bedroomsCount;
  int get bathrooms => bathroomsCount;
  String get imageUrl => primaryImage ?? '';
  bool get isFavorite => isFavorited;

  String get locationLabel {
    final trimmedCity = city.trim();
    final trimmedState = state.trim();
    if (trimmedCity.isEmpty) return trimmedState;
    if (trimmedState.isEmpty ||
        trimmedCity.toLowerCase() == trimmedState.toLowerCase()) {
      return trimmedCity;
    }
    return '$trimmedCity, $trimmedState';
  }

  factory PropertyCardModel.fromJson(Map<String, dynamic> json) {
    final rawImage = json['primaryImage'] ?? json['image_url'];
    final imageString = rawImage is String ? rawImage.trim() : null;
    final rawPublished = json['publishedAtUtc']?.toString();

    return PropertyCardModel(
      id: (json['id'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      purpose: (json['purpose'] ?? 'Sale').toString(),
      status: (json['status'] ?? 'Available').toString(),
      propertyType: (json['propertyType'] ?? json['property_type'] ?? 'Other')
          .toString(),
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      currency: (json['currency'] ?? 'EGP').toString(),
      areaSize:
          (json['areaSize'] as num?)?.toDouble() ??
          (json['area_sqm'] as num?)?.toDouble() ??
          0.0,
      areaUnit: (json['areaUnit'] ?? 'SquareMeter').toString(),
      rentPeriod: json['rentPeriod']?.toString(),
      bedroomsCount:
          (json['bedroomsCount'] as num?)?.toInt() ??
          (json['bedrooms'] as num?)?.toInt() ??
          0,
      bathroomsCount:
          (json['bathroomsCount'] as num?)?.toInt() ??
          (json['bathrooms'] as num?)?.toInt() ??
          0,
      primaryImage: (imageString != null && imageString.isNotEmpty)
          ? imageString
          : null,
      city: (json['city'] ?? '').toString(),
      state: (json['state'] ?? json['district'] ?? '').toString(),
      publishedAtUtc: rawPublished != null
          ? DateTime.tryParse(rawPublished)
          : null,
      isFavorited:
          (json['isFavorited'] as bool?) ??
          (json['is_favorite'] as bool?) ??
          false,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'purpose': purpose,
    'status': status,
    'propertyType': propertyType,
    'price': price,
    'currency': currency,
    'areaSize': areaSize,
    'areaUnit': areaUnit,
    'rentPeriod': rentPeriod,
    'bedroomsCount': bedroomsCount,
    'bathroomsCount': bathroomsCount,
    'primaryImage': primaryImage,
    'city': city,
    'state': state,
    'publishedAtUtc': publishedAtUtc?.toIso8601String(),
    'isFavorited': isFavorited,
  };
}
