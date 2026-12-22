import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class EditBasicInfoState {
  const EditBasicInfoState({
    this.title = '',
    this.description = '',
    this.propertyType,
    this.propertyTypeIsResidential,
    this.purpose,
    this.propertyTypeOptions = const [],
  });

  final String title;
  final String description;
  final FilterOptionModel? propertyType;
  final bool? propertyTypeIsResidential;
  final PropertyPurpose? purpose;
  final List<FilterOptionModel> propertyTypeOptions;

  bool get allowsRooms => propertyTypeIsResidential ?? true;

  EditBasicInfoState copyWith({
    String? title,
    String? description,
    FilterOptionModel? propertyType,
    bool? propertyTypeIsResidential,
    bool clearPropertyTypeIsResidential = false,
    PropertyPurpose? purpose,
    bool clearPurpose = false,
    List<FilterOptionModel>? propertyTypeOptions,
  }) {
    return EditBasicInfoState(
      title: title ?? this.title,
      description: description ?? this.description,
      propertyType: propertyType ?? this.propertyType,
      propertyTypeIsResidential: clearPropertyTypeIsResidential
          ? null
          : propertyTypeIsResidential ?? this.propertyTypeIsResidential,
      purpose: clearPurpose ? null : purpose ?? this.purpose,
      propertyTypeOptions: propertyTypeOptions ?? this.propertyTypeOptions,
    );
  }
}
