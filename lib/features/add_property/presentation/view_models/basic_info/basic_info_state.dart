import 'package:real_estate_app/features/add_property/presentation/view_models/add_property_mock_data.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class BasicInfoState {
  BasicInfoState({
    List<FilterOptionModel>? propertyTypes,
    this.title = '',
    this.propertyType,
    this.purpose,
    this.rentPeriod,
  }) : propertyTypes =
           propertyTypes ?? AddPropertyMockData.options.propertyTypes;
  final List<FilterOptionModel> propertyTypes;
  final String title;
  final FilterOptionModel? propertyType;
  final PropertyPurpose? purpose;
  final String? rentPeriod;

  BasicInfoState copyWith({
    List<FilterOptionModel>? propertyTypes,
    String? title,
    FilterOptionModel? propertyType,
    PropertyPurpose? purpose,
    String? rentPeriod,
    bool clearRentPeriod = false,
  }) {
    return BasicInfoState(
      propertyTypes: propertyTypes ?? this.propertyTypes,
      title: title ?? this.title,
      propertyType: propertyType ?? this.propertyType,
      purpose: purpose ?? this.purpose,
      rentPeriod: clearRentPeriod ? null : rentPeriod ?? this.rentPeriod,
    );
  }
}
