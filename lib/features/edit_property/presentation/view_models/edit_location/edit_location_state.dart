import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class EditLocationState {
  const EditLocationState({
    this.country = '',
    this.governorate,
    this.city,
    this.neighborhood,
    this.address = '',
    this.postalCode = '',
    this.latitude,
    this.longitude,
  });

  final String country;
  final FilterOptionModel? governorate;
  final FilterOptionModel? city;
  final String? neighborhood;
  final String address;
  final String postalCode;
  final double? latitude;
  final double? longitude;

  EditLocationState copyWith({
    String? country,
    FilterOptionModel? governorate,
    bool clearGovernorate = false,
    FilterOptionModel? city,
    bool clearCity = false,
    String? neighborhood,
    String? address,
    String? postalCode,
    double? latitude,
    double? longitude,
  }) {
    return EditLocationState(
      country: country ?? this.country,
      governorate: clearGovernorate ? null : governorate ?? this.governorate,
      city: clearCity ? null : city ?? this.city,
      neighborhood: neighborhood ?? this.neighborhood,
      address: address ?? this.address,
      postalCode: postalCode ?? this.postalCode,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }
}
