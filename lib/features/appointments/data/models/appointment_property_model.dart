import 'package:real_estate_app/features/appointments/data/models/property_classification_model.dart';
import 'package:real_estate_app/features/appointments/data/models/property_listing_model.dart';
import 'package:real_estate_app/features/appointments/data/models/property_location_model.dart';
import 'package:real_estate_app/features/appointments/data/models/property_media_model.dart';
import 'package:real_estate_app/features/appointments/data/models/property_pricing_model.dart';

class AppointmentPropertyModel {
  final String id;
  final String title;
  final String description;
  final PropertyClassificationModel classification;
  final PropertyPricingModel pricing;
  final double areaSize;
  final String areaUnit;
  final int bedroomsCount;
  final int bathroomsCount;
  final PropertyLocationModel location;
  final PropertyListingModel listing;
  final List<PropertyMediaModel> media;
  final bool isFavorited;

  const AppointmentPropertyModel({
    required this.id,
    required this.title,
    required this.description,
    required this.classification,
    required this.pricing,
    required this.areaSize,
    required this.areaUnit,
    required this.bedroomsCount,
    required this.bathroomsCount,
    required this.location,
    required this.listing,
    required this.media,
    required this.isFavorited,
  });

  factory AppointmentPropertyModel.fromJson(Map<String, dynamic> json) {
    return AppointmentPropertyModel(
      id: json['id'].toString(),
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      classification: PropertyClassificationModel.fromJson(
        json['classification'] ?? {},
      ),
      pricing: PropertyPricingModel.fromJson(json['pricing'] ?? {}),
      areaSize: (json['areaSize'] as num?)?.toDouble() ?? 0,
      areaUnit: json['areaUnit'] ?? '',
      bedroomsCount: json['bedroomsCount'] ?? 0,
      bathroomsCount: json['bathroomsCount'] ?? 0,
      location: PropertyLocationModel.fromJson(json['location'] ?? {}),
      listing: PropertyListingModel.fromJson(json['listing'] ?? {}),
      media: (json['media'] as List? ?? [])
          .map((e) => PropertyMediaModel.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      isFavorited: json['isFavorited'] ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'classification': classification.toJson(),
    'pricing': pricing.toJson(),
    'areaSize': areaSize,
    'areaUnit': areaUnit,
    'bedroomsCount': bedroomsCount,
    'bathroomsCount': bathroomsCount,
    'location': location.toJson(),
    'listing': listing.toJson(),
    'media': media.map((e) => e.toJson()).toList(),
    'isFavorited': isFavorited,
  };
}
