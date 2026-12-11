import '../../../search/data/models/filter_option_model.dart';
import 'property_owner_model.dart';
import 'property_purpose.dart';

class PropertyDetailsModel {
  final String id;
  final String title;
  final double price;
  final String currency;

  final double? rating;

  final List<String> images;
  final String description;
  final double areaSqm;
  final int bedrooms;
  final int bathrooms;
  final int garages;
  final int? floor;
  final FilterOptionModel propertyType;
  final PropertyPurpose purpose;

  final String? finishing;

  final String address;

  final double? latitude;
  final double? longitude;

  final bool isNegotiable;

  final bool includesMaintenanceAndGarage;
  final bool isVerified;
  final bool isFavorite;

  final String? shareUrl;
  final PropertyOwnerModel owner;

  const PropertyDetailsModel({
    required this.id,
    required this.title,
    required this.price,
    required this.currency,
    required this.rating,
    required this.images,
    required this.description,
    required this.areaSqm,
    required this.bedrooms,
    required this.bathrooms,
    required this.garages,
    required this.floor,
    required this.propertyType,
    required this.purpose,
    required this.finishing,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.isNegotiable,
    required this.includesMaintenanceAndGarage,
    required this.isVerified,
    required this.isFavorite,
    required this.shareUrl,
    required this.owner,
  });

  factory PropertyDetailsModel.fromJson(Map<String, dynamic> json) {
    return PropertyDetailsModel(
      id: json['id'].toString(),
      title: json['title'],
      price: (json['price'] as num).toDouble(),
      currency: json['currency'],
      rating: (json['rating'] as num?)?.toDouble(),
      images: (json['images'] as List).map((e) => e.toString()).toList(),
      description: json['description'],
      areaSqm: (json['area_sqm'] as num).toDouble(),
      bedrooms: json['bedrooms'],
      bathrooms: json['bathrooms'],
      garages: json['garages'],
      floor: json['floor'],
      propertyType: FilterOptionModel.fromJson(json['property_type']),
      purpose: PropertyPurpose.fromJson(json['purpose']),
      finishing: json['finishing'],
      address: json['address'],
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      isNegotiable: json['is_negotiable'],
      includesMaintenanceAndGarage: json['includes_maintenance_and_garage'],
      isVerified: json['is_verified'],
      isFavorite: json['is_favorite'],
      shareUrl: json['share_url'],
      owner: PropertyOwnerModel.fromJson(json['owner']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'price': price,
    'currency': currency,
    'rating': rating,
    'images': images,
    'description': description,
    'area_sqm': areaSqm,
    'bedrooms': bedrooms,
    'bathrooms': bathrooms,
    'garages': garages,
    'floor': floor,
    'property_type': propertyType.toJson(),
    'purpose': purpose.toJson(),
    'finishing': finishing,
    'address': address,
    'latitude': latitude,
    'longitude': longitude,
    'is_negotiable': isNegotiable,
    'includes_maintenance_and_garage': includesMaintenanceAndGarage,
    'is_verified': isVerified,
    'is_favorite': isFavorite,
    'share_url': shareUrl,
    'owner': owner.toJson(),
  };
}
