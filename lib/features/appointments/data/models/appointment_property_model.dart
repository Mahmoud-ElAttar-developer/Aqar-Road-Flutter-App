class AppointmentPropertyModel {
  final String id;
  final String title;
  final double? rating;
  final double price;
  final String currency;
  final List<String> images;
  final String description;
  final double areaSqm;
  final int garages;
  final int bathrooms;
  final int bedrooms;
  final String address;
  final double? latitude;
  final double? longitude;

  const AppointmentPropertyModel({
    required this.id,
    required this.title,
    required this.rating,
    required this.price,
    required this.currency,
    required this.images,
    required this.description,
    required this.areaSqm,
    required this.garages,
    required this.bathrooms,
    required this.bedrooms,
    required this.address,
    required this.latitude,
    required this.longitude,
  });

  factory AppointmentPropertyModel.fromJson(Map<String, dynamic> json) {
    return AppointmentPropertyModel(
      id: json['id'].toString(),
      title: json['title'],
      rating: (json['rating'] as num?)?.toDouble(),
      price: (json['price'] as num).toDouble(),
      currency: json['currency'],
      images: (json['images'] as List).map((e) => e.toString()).toList(),
      description: json['description'],
      areaSqm: (json['area_sqm'] as num).toDouble(),
      garages: json['garages'],
      bathrooms: json['bathrooms'],
      bedrooms: json['bedrooms'],
      address: json['address'],
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'rating': rating,
    'price': price,
    'currency': currency,
    'images': images,
    'description': description,
    'area_sqm': areaSqm,
    'garages': garages,
    'bathrooms': bathrooms,
    'bedrooms': bedrooms,
    'address': address,
    'latitude': latitude,
    'longitude': longitude,
  };
}
