import '../../../property/data/models/property_purpose.dart';
import 'uploaded_image_model.dart';

class AddPropertyRequestModel {
  final String title;
  final String propertyTypeId;
  final PropertyPurpose purpose;

  final String cityId;
  final String districtId;
  final int? floor;
  final double areaSqm;
  final int bedrooms;
  final int bathrooms;
  final int garages;
  final String? finishingId;
  final String description;

  final List<UploadedImageModel> images;
  final String? videoUrl;

  final double price;
  final String currency;
  final bool isNegotiable;
  final bool includesMaintenanceAndGarage;
  final List<String> paymentOptionIds;

  const AddPropertyRequestModel({
    required this.title,
    required this.propertyTypeId,
    required this.purpose,
    required this.cityId,
    required this.districtId,
    this.floor,
    required this.areaSqm,
    required this.bedrooms,
    required this.bathrooms,
    this.garages = 0,
    this.finishingId,
    required this.description,
    required this.images,
    this.videoUrl,
    required this.price,
    this.currency = 'EGP',
    this.isNegotiable = false,
    this.includesMaintenanceAndGarage = false,
    this.paymentOptionIds = const [],
  });

  factory AddPropertyRequestModel.fromJson(Map<String, dynamic> json) {
    return AddPropertyRequestModel(
      title: json['title'],
      propertyTypeId: json['property_type_id'].toString(),
      purpose: PropertyPurpose.fromJson(json['purpose']),
      cityId: json['city_id'].toString(),
      districtId: json['district_id'].toString(),
      floor: json['floor'],
      areaSqm: (json['area_sqm'] as num).toDouble(),
      bedrooms: json['bedrooms'],
      bathrooms: json['bathrooms'],
      garages: json['garages'],
      finishingId: json['finishing_id']?.toString(),
      description: json['description'],
      images: (json['images'] as List)
          .map((e) => UploadedImageModel.fromJson(e))
          .toList(),
      videoUrl: json['video_url'],
      price: (json['price'] as num).toDouble(),
      currency: json['currency'],
      isNegotiable: json['is_negotiable'],
      includesMaintenanceAndGarage: json['includes_maintenance_and_garage'],
      paymentOptionIds: (json['payment_option_ids'] as List)
          .map((e) => e.toString())
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'title': title,
    'property_type_id': propertyTypeId,
    'purpose': purpose.toJson(),
    'city_id': cityId,
    'district_id': districtId,
    if (floor != null) 'floor': floor,
    'area_sqm': areaSqm,
    'bedrooms': bedrooms,
    'bathrooms': bathrooms,
    'garages': garages,
    if (finishingId != null) 'finishing_id': finishingId,
    'description': description,
    'image_ids': images.map((e) => e.id).toList(),
    if (videoUrl != null) 'video_url': videoUrl,
    'price': price,
    'currency': currency,
    'is_negotiable': isNegotiable,
    'includes_maintenance_and_garage': includesMaintenanceAndGarage,
    'payment_option_ids': paymentOptionIds,
  };
}
