import 'package:real_estate_app/features/add_property/data/models/property_media_model.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';

class EditPropertyDetailsModel {
  const EditPropertyDetailsModel({
    this.id,
    this.sellerId,
    this.title,
    this.description,
    this.propertyTypeId,
    this.propertyTypeName,
    this.isResidential,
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
    this.publicationState,
    this.imageUrl,
    this.media = const [],
  });

  final String? id;
  final String? sellerId;
  final String? title;
  final String? description;
  final String? propertyTypeId;
  final String? propertyTypeName;
  final bool? isResidential;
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
  final String? publicationState;
  final String? imageUrl;
  final List<PropertyMediaModel> media;

  factory EditPropertyDetailsModel.fromJson(Map<String, dynamic> json) {
    final classification = _map(json['classification']);
    final pricing = _map(json['pricing']);
    final location = _map(json['location']);
    final listing = _map(json['listing']);
    final (:media, :fallbackUrl) = _parseMedia(json['media']);
    final rawPublicationState = _text(
      listing['publicationState'] ?? json['publicationState'],
    );

    return EditPropertyDetailsModel(
      id: _text(json['id']),
      sellerId: _text(json['sellerId']),
      title: _text(json['title']),
      description: _text(json['description']),
      propertyTypeId: _text(
        classification['propertyTypeId'] ?? json['propertyTypeId'],
      ),
      propertyTypeName: _text(classification['propertyTypeName']),
      isResidential: classification['isResidential'] is bool
          ? classification['isResidential'] as bool
          : null,
      purpose: _purpose(classification['purpose'] ?? json['purpose']),
      price: _double(pricing['price'] ?? json['price']),
      currency: _text(pricing['currency'] ?? json['currency']),
      rentPeriod: _text(pricing['rentPeriod'] ?? json['rentPeriod']),
      areaSize: _double(json['areaSize']),
      areaUnit: _text(json['areaUnit']),
      bedroomsCount: _integer(json['bedroomsCount']),
      bathroomsCount: _integer(json['bathroomsCount']),
      address: _text(location['address'] ?? json['address']),
      city: _text(location['city'] ?? json['city']),
      state: _text(location['state'] ?? json['state']),
      country: _text(location['country'] ?? json['country']),
      postalCode: _text(location['postalCode'] ?? json['postalCode']),
      latitude: _double(location['latitude'] ?? json['latitude']),
      longitude: _double(location['longitude'] ?? json['longitude']),
      status: _text(
        rawPublicationState ?? listing['status'] ?? json['status'],
      ),
      publicationState: rawPublicationState,
      imageUrl: media.isNotEmpty
          ? media.first.url
          : fallbackUrl ?? _text(json['primaryImage']),
      media: List<PropertyMediaModel>.unmodifiable(media),
    );
  }

  static ({List<PropertyMediaModel> media, String? fallbackUrl}) _parseMedia(
    Object? rawMedia,
  ) {
    if (rawMedia is! List) return (media: const [], fallbackUrl: null);

    final items = <PropertyMediaModel>[];
    String? fallbackUrl;

    for (final entry in rawMedia) {
      if (entry is! Map) continue;
      final map = Map<String, dynamic>.from(entry);
      if (_text(map['type'])?.toLowerCase().contains('video') == true) continue;

      final id = _text(map['id']);
      final url = _text(map['url']);
      if (url != null && (fallbackUrl == null || map['isPrimary'] == true)) {
        fallbackUrl = url;
      }
      if (id != null && url != null) {
        items.add(PropertyMediaModel.fromJson(map));
      }
    }

    items.sort((a, b) {
      final primaryDiff = (a.isPrimary ? 0 : 1).compareTo(b.isPrimary ? 0 : 1);
      return primaryDiff != 0 ? primaryDiff : a.sortOrder.compareTo(b.sortOrder);
    });

    return (media: items, fallbackUrl: fallbackUrl);
  }

  static Map<String, dynamic> _map(Object? value) =>
      value is Map ? Map<String, dynamic>.from(value) : const {};

  static String? _text(Object? value) =>
      value is String && value.trim().isNotEmpty ? value.trim() : null;

  static double? _double(Object? value) =>
      value is num ? value.toDouble() : null;

  static int? _integer(Object? value) => value is num ? value.toInt() : null;

  static PropertyPurpose? _purpose(Object? value) {
    final text = _text(value);
    if (text == null) return null;
    final parsed = PropertyPurpose.fromJson(text.toLowerCase());
    return parsed == PropertyPurpose.unknown ? null : parsed;
  }
}
