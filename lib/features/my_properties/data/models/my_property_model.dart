import '../../../property/data/models/listing_status.dart';
import '../../../property/data/models/property_purpose.dart';

class MyPropertyModel {
  final String id;
  final String title;
  final String city;
  final String district;
  final double price;
  final String currency;
  final String imageUrl;

  final PropertyPurpose purpose;

  final ListingStatus status;

  final String? rejectionReason;

  const MyPropertyModel({
    required this.id,
    required this.title,
    required this.city,
    required this.district,
    required this.price,
    required this.currency,
    required this.imageUrl,
    required this.purpose,
    required this.status,
    required this.rejectionReason,
  });

  factory MyPropertyModel.fromJson(Map<String, dynamic> json) {
    return MyPropertyModel(
      id: json['id'].toString(),
      title: json['title'],
      city: json['city'],
      district: json['district'],
      price: (json['price'] as num).toDouble(),
      currency: json['currency'],
      imageUrl: json['image_url'],
      purpose: PropertyPurpose.fromJson(json['purpose']),
      status: ListingStatus.fromJson(json['status']),
      rejectionReason: json['rejection_reason'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'city': city,
    'district': district,
    'price': price,
    'currency': currency,
    'image_url': imageUrl,
    'purpose': purpose.toJson(),
    'status': status.toJson(),
    'rejection_reason': rejectionReason,
  };
}
