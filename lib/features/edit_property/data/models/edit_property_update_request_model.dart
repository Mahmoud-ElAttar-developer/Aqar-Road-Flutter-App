import 'package:real_estate_app/features/property/data/models/property_purpose.dart';

class EditPropertyUpdateRequestModel {
  const EditPropertyUpdateRequestModel({
    required this.title,
    required this.description,
    required this.propertyTypeId,
    required this.purpose,
    required this.price,
    required this.currency,
    required this.rentPeriod,
    required this.areaSize,
    required this.areaUnit,
    required this.bedroomsCount,
    required this.bathroomsCount,
    required this.address,
    required this.city,
    required this.state,
    required this.country,
    required this.postalCode,
    required this.latitude,
    required this.longitude,
  });

  final String title;
  final String description;
  final String propertyTypeId;
  final PropertyPurpose purpose;
  final double price;
  final String currency;
  final String? rentPeriod;
  final double areaSize;
  final String areaUnit;
  final int? bedroomsCount;
  final int? bathroomsCount;
  final String address;
  final String city;
  final String state;
  final String country;
  final String postalCode;
  final double? latitude;
  final double? longitude;

  String get purposeValue {
    final value = purpose.name;
    return value[0].toUpperCase() + value.substring(1).toLowerCase();
  }

  Map<String, dynamic> toJson() => {
    'title': title,
    'description': description,
    'propertyTypeId': propertyTypeId,
    'purpose': purposeValue,
    'price': price,
    'currency': currency,
    'rentPeriod': rentPeriod,
    'areaSize': areaSize,
    'areaUnit': areaUnit,
    'bedroomsCount': bedroomsCount,
    'bathroomsCount': bathroomsCount,
    'address': address,
    'city': city,
    'state': state,
    'country': country,
    'postalCode': postalCode,
    'latitude': latitude,
    'longitude': longitude,
  };
}
