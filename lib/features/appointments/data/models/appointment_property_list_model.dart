class AppointmentPropertyListModel {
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

  const AppointmentPropertyListModel({
    required this.id,
    required this.title,
    required this.purpose,
    required this.status,
    required this.propertyType,
    required this.price,
    required this.currency,
    required this.areaSize,
    required this.areaUnit,
    this.rentPeriod,
    required this.bedroomsCount,
    required this.bathroomsCount,
    this.primaryImage,
    required this.city,
    required this.state,
    this.publishedAtUtc,
    required this.isFavorited,
  });

  factory AppointmentPropertyListModel.fromJson(Map<String, dynamic> json) {
    return AppointmentPropertyListModel(
      id: json['id'] as String,
      title: json['title'] as String,
      purpose: json['purpose'] as String,
      status: json['status'] as String,
      propertyType: json['propertyType'] as String,
      price: (json['price'] as num).toDouble(),
      currency: json['currency'] as String,
      areaSize: (json['areaSize'] as num).toDouble(),
      areaUnit: json['areaUnit'] as String,
      rentPeriod: json['rentPeriod'] as String?,
      bedroomsCount: json['bedroomsCount'] as int,
      bathroomsCount: json['bathroomsCount'] as int,
      primaryImage: json['primaryImage'] as String?,
      city: json['city'] as String,
      state: json['state'] as String,
      publishedAtUtc: json['publishedAtUtc'] != null
          ? DateTime.parse(json['publishedAtUtc'] as String)
          : null,
      isFavorited: json['isFavorited'] as bool,
    );
  }
}
