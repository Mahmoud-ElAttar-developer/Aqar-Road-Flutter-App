import 'package:real_estate_app/features/add_property/data/models/add_property_request_model.dart';

class EditPropertyUpdateRequestModel extends AddPropertyRequestModel {
  const EditPropertyUpdateRequestModel({
    required super.title,
    required super.description,
    required super.propertyTypeId,
    required super.purpose,
    required super.price,
    required super.currency,
    required super.rentPeriod,
    required super.areaSize,
    required super.areaUnit,
    required super.bedroomsCount,
    required super.bathroomsCount,
    required super.address,
    required super.city,
    required super.state,
    required super.country,
    required super.postalCode,
    required super.latitude,
    required super.longitude,
  });
}
