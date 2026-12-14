import 'package:real_estate_app/features/add_property/data/models/add_property_options_response_model.dart';
import 'package:real_estate_app/features/add_property/data/models/uploaded_image_model.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

enum AddPropertyStatus { initial, submitting, success, failure }


class AddPropertyState {
  const AddPropertyState({
    // Dropdown / chips options (null until loaded).
    this.options,
    this.districts = const [],
    // Step 1: basic info.
    this.title = '',
    this.propertyType,
    this.purpose,
    // Step 2: details.
    this.city,
    this.district,
    this.areaSqm,
    this.bedrooms,
    this.bathrooms,
    this.floor,
    this.finishing,
    this.description = '',
    // Step 3: media (teammate).
    this.images = const [],
    this.videoUrl = '',
    // Step 4: price and payment (teammate).
    this.price,
    this.isNegotiable = false,
    this.includesMaintenanceAndGarage = false,
    this.paymentOptions = const {},
    // Submit.
    this.status = AddPropertyStatus.initial,
    this.errorMessage,
  });

  // Options.
  final AddPropertyOptionsResponseModel? options;
  final List<FilterOptionModel> districts; // depend on the selected city

  // Step 1.
  final String title;
  final FilterOptionModel? propertyType;
  final PropertyPurpose? purpose;

  // Step 2.
  final FilterOptionModel? city;
  final FilterOptionModel? district;
  final double? areaSqm;
  final int? bedrooms;
  final int? bathrooms;
  final int? floor;
  final FilterOptionModel? finishing;
  final String description;

  // Step 3.
  final List<UploadedImageModel> images;
  final String videoUrl;

  // Step 4.
  final double? price;
  final bool isNegotiable;
  final bool includesMaintenanceAndGarage;
  final Set<FilterOptionModel> paymentOptions;

  // Submit.
  final AddPropertyStatus status;
  final String? errorMessage;

  AddPropertyState copyWith({
    AddPropertyOptionsResponseModel? options,
    List<FilterOptionModel>? districts,
    String? title,
    FilterOptionModel? propertyType,
    PropertyPurpose? purpose,
    FilterOptionModel? city,
    FilterOptionModel? district,
    // Needed because copyWith cannot set a value back to null.
    bool clearDistrict = false,
    double? areaSqm,
    int? bedrooms,
    int? bathrooms,
    int? floor,
    FilterOptionModel? finishing,
    String? description,
    List<UploadedImageModel>? images,
    String? videoUrl,
    double? price,
    bool? isNegotiable,
    bool? includesMaintenanceAndGarage,
    Set<FilterOptionModel>? paymentOptions,
    AddPropertyStatus? status,
    String? errorMessage,
  }) {
    return AddPropertyState(
      options: options ?? this.options,
      districts: districts ?? this.districts,
      title: title ?? this.title,
      propertyType: propertyType ?? this.propertyType,
      purpose: purpose ?? this.purpose,
      city: city ?? this.city,
      district: clearDistrict ? null : district ?? this.district,
      areaSqm: areaSqm ?? this.areaSqm,
      bedrooms: bedrooms ?? this.bedrooms,
      bathrooms: bathrooms ?? this.bathrooms,
      floor: floor ?? this.floor,
      finishing: finishing ?? this.finishing,
      description: description ?? this.description,
      images: images ?? this.images,
      videoUrl: videoUrl ?? this.videoUrl,
      price: price ?? this.price,
      isNegotiable: isNegotiable ?? this.isNegotiable,
      includesMaintenanceAndGarage:
          includesMaintenanceAndGarage ?? this.includesMaintenanceAndGarage,
      paymentOptions: paymentOptions ?? this.paymentOptions,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}