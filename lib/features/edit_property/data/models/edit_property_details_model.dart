import 'package:real_estate_app/features/property/data/models/property_purpose.dart';

class EditPropertyDetailsModel {
  const EditPropertyDetailsModel({
    this.title,
    this.description,
    this.propertyTypeId,
    this.propertyTypeName,
    this.purpose,
    this.price,
    this.currency,
    this.rentPeriod,
    this.areaSize,
    this.areaUnit,
    this.bedroomsCount,
    this.bathroomsCount,
    this.address,
    this.city,
    this.state,
    this.country,
    this.postalCode,
    this.latitude,
    this.longitude,
    this.status,
    this.imageUrl,
  });

  final String? title;
  final String? description;
  final String? propertyTypeId;
  final String? propertyTypeName;
  final PropertyPurpose? purpose;
  final double? price;
  final String? currency;
  final String? rentPeriod;
  final double? areaSize;
  final String? areaUnit;
  final int? bedroomsCount;
  final int? bathroomsCount;
  final String? address;
  final String? city;
  final String? state;
  final String? country;
  final String? postalCode;
  final double? latitude;
  final double? longitude;
  final String? status;
  final String? imageUrl;

  factory EditPropertyDetailsModel.fromJson(Map<String, dynamic> json) {
    final classification = _map(json['classification']);
    final pricing = _map(json['pricing']);
    final location = _map(json['location']);
    final listing = _map(json['listing']);
    final media = json['media'];
    String? imageUrl;
    if (media is List) {
      for (final item in media) {
        final mediaItem = _map(item);
        final url = _text(mediaItem['url']);
        final isVideo = _text(mediaItem['type'])
            ?.toLowerCase()
            .contains('video');
        if (url != null && isVideo != true) {
          imageUrl = url;
          if (mediaItem['isPrimary'] == true) break;
        }
      }
    }

    return EditPropertyDetailsModel(
      title: _text(json['title']),
      description: _text(json['description']),
      propertyTypeId: _text(
        classification['propertyTypeId'] ?? json['propertyTypeId'],
      ),
      propertyTypeName: _text(classification['propertyTypeName']),
      purpose: _purpose(classification['purpose'] ?? json['purpose']),
      price: _double(pricing['price']),
      currency: _text(pricing['currency']),
      rentPeriod: _text(pricing['rentPeriod']),
      areaSize: _double(json['areaSize']),
      areaUnit: _text(json['areaUnit']),
      bedroomsCount: _integer(json['bedroomsCount']),
      bathroomsCount: _integer(json['bathroomsCount']),
      address: _text(location['address']),
      city: _text(location['city']),
      state: _text(location['state']),
      country: _text(location['country']),
      postalCode: _text(location['postalCode']),
      latitude: _double(location['latitude']),
      longitude: _double(location['longitude']),
      status: _text(listing['publicationState'] ?? json['status']),
      imageUrl: imageUrl ?? _text(json['primaryImage']),
    );
  }

  static Map<String, dynamic> _map(Object? value) =>
      value is Map ? Map<String, dynamic>.from(value) : const {};

  static String? _text(Object? value) {
    if (value is! String || value.trim().isEmpty) return null;
    return value.trim();
  }

  static double? _double(Object? value) =>
      value is num ? value.toDouble() : null;

  static int? _integer(Object? value) => value is num ? value.toInt() : null;

  static PropertyPurpose? _purpose(Object? value) {
    if (value is! String) return null;
    return switch (value.trim().toLowerCase()) {
      'sale' => PropertyPurpose.sale,
      'rent' => PropertyPurpose.rent,
      'shared' => PropertyPurpose.shared,
      _ => null,
    };
  }
}
