import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

enum BasicInfoStatus {
  initial,
  loading,
  success,
  error,
}

class BasicInfoState {
  const BasicInfoState({
    this.status = BasicInfoStatus.initial,
    this.propertyTypes = const [],
    this.errorMessage,
    this.title = '',
    this.propertyType,
    this.purpose,
    this.rentPeriod,
  });

  final BasicInfoStatus status;
  final List<FilterOptionModel> propertyTypes;
  final String? errorMessage;

  final String title;
  final FilterOptionModel? propertyType;
  final PropertyPurpose? purpose;
  final String? rentPeriod;

  BasicInfoState copyWith({
    BasicInfoStatus? status,
    List<FilterOptionModel>? propertyTypes,
    String? errorMessage,
    bool clearError = false,
    String? title,
    FilterOptionModel? propertyType,
    PropertyPurpose? purpose,
    String? rentPeriod,
    bool clearRentPeriod = false,
  }) {
    return BasicInfoState(
      status: status ?? this.status,
      propertyTypes: propertyTypes ?? this.propertyTypes,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      title: title ?? this.title,
      propertyType: propertyType ?? this.propertyType,
      purpose: purpose ?? this.purpose,
      rentPeriod: clearRentPeriod ? null : rentPeriod ?? this.rentPeriod,
    );
  }
}