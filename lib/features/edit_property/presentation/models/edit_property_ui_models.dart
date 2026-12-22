import 'package:real_estate_app/features/home/data/models/property_card_model.dart';
import 'package:real_estate_app/features/edit_property/data/models/edit_property_details_model.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class EditPropertySupportedFields {
  const EditPropertySupportedFields({
    this.description = '',
    this.propertyType,
    this.purpose,
    this.rentPeriod,
    this.price,
    this.currency = '',
    this.areaSize,
    this.areaUnit = '',
    this.bedroomsCount,
    this.bathroomsCount,
    this.country = '',
    this.governorate,
    this.city,
    this.address = '',
    this.postalCode = '',
    this.latitude,
    this.longitude,
  });

  final String description;
  final FilterOptionModel? propertyType;
  final PropertyPurpose? purpose;
  final String? rentPeriod;
  final double? price;
  final String currency;
  final double? areaSize;
  final String areaUnit;
  final int? bedroomsCount;
  final int? bathroomsCount;
  final String country;
  final FilterOptionModel? governorate;
  final FilterOptionModel? city;
  final String address;
  final String postalCode;
  final double? latitude;
  final double? longitude;
}

class EditPropertyLocalOnlyFields {
  const EditPropertyLocalOnlyFields({
    this.floor,
    this.finishing,
    this.isNegotiable = false,
    this.paymentOptions = const {},
    this.videoLink = '',
  });

  // Not supported by the backend yet, do not include in API payload.
  final int? floor;
  final FilterOptionModel? finishing;
  final bool isNegotiable;
  final Set<FilterOptionModel> paymentOptions;
  final String videoLink;
}

class EditPropertyBackendConfirmationFields {
  const EditPropertyBackendConfirmationFields({this.neighborhood});

  final String? neighborhood;
}

class EditPropertyInitialData {
  const EditPropertyInitialData({
    required this.propertyId,
    required this.title,
    required this.propertyType,
    required this.purpose,
    required this.status,
    required this.imageUrl,
    required this.isDemoData,
    this.supportedFields = const EditPropertySupportedFields(),
    this.localOnlyFields = const EditPropertyLocalOnlyFields(),
    this.backendConfirmationFields =
        const EditPropertyBackendConfirmationFields(),
  });

  final String propertyId;
  final String title;
  final String propertyType;
  final String purpose;
  final String status;
  final String imageUrl;
  final bool isDemoData;
  final EditPropertySupportedFields supportedFields;
  final EditPropertyLocalOnlyFields localOnlyFields;
  final EditPropertyBackendConfirmationFields backendConfirmationFields;

  factory EditPropertyInitialData.fromPropertyCard(PropertyCardModel property) {
    return EditPropertyInitialData(
      propertyId: property.id,
      title: property.title,
      propertyType: property.propertyType,
      purpose: property.purpose,
      status: property.status,
      imageUrl: property.imageUrl,
      isDemoData: true,
      supportedFields: EditPropertySupportedFields(
        propertyType: FilterOptionModel(
          id: 'demo-property-type',
          name: property.propertyType,
        ),
        purpose: _purpose(property.purpose),
        rentPeriod: property.rentPeriod,
        price: property.price,
        currency: property.currency,
        areaSize: property.areaSize,
        areaUnit: property.areaUnit,
        bedroomsCount: property.bedroomsCount,
        bathroomsCount: property.bathroomsCount,
        country: '',
        city: property.city.trim().isEmpty
            ? null
            : FilterOptionModel(id: property.city, name: property.city),
      ),
    );
  }

  factory EditPropertyInitialData.fromDetails({
    required String propertyId,
    required EditPropertyDetailsModel details,
    required List<FilterOptionModel> propertyTypeOptions,
  }) {
    FilterOptionModel? matchedType;
    final serverTypeId = details.propertyTypeId;
    if (serverTypeId != null) {
      for (final option in propertyTypeOptions) {
        if (option.id == serverTypeId) {
          matchedType = option;
          break;
        }
      }
    }

    final governorate = _locationOption(details.state);
    final city = _locationOption(details.city);
    return EditPropertyInitialData(
      propertyId: propertyId,
      title: details.title ?? '',
      propertyType: details.propertyTypeName ?? '',
      purpose: details.purpose?.value ?? '',
      status: details.status ?? '',
      imageUrl: details.imageUrl ?? '',
      isDemoData: false,
      supportedFields: EditPropertySupportedFields(
        description: details.description ?? '',
        propertyType: matchedType,
        purpose: details.purpose,
        rentPeriod: details.rentPeriod,
        price: details.price,
        currency: details.currency ?? '',
        areaSize: details.areaSize,
        areaUnit: details.areaUnit ?? '',
        bedroomsCount: details.bedroomsCount,
        bathroomsCount: details.bathroomsCount,
        country: details.country ?? '',
        governorate: governorate,
        city: city,
        address: details.address ?? '',
        postalCode: details.postalCode ?? '',
        latitude: details.latitude,
        longitude: details.longitude,
      ),
    );
  }

  static FilterOptionModel? _locationOption(String? value) {
    if (value == null || value.isEmpty) return null;
    return FilterOptionModel(id: value, name: value);
  }

  static PropertyPurpose? _purpose(String value) =>
      switch (value.trim().toLowerCase()) {
        'sale' => PropertyPurpose.sale,
        'rent' => PropertyPurpose.rent,
        'shared' => PropertyPurpose.shared,
        _ => null,
      };
}
