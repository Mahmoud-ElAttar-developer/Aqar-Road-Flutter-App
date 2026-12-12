import '../../../search/data/models/filter_option_model.dart';
import 'image_upload_rules_model.dart';

class AddPropertyOptionsResponseModel {
  final List<FilterOptionModel> propertyTypes;
  final List<FilterOptionModel> cities;
  final List<FilterOptionModel> finishingTypes;
  final List<FilterOptionModel> paymentOptions;
  final ImageUploadRulesModel imageRules;

  const AddPropertyOptionsResponseModel({
    required this.propertyTypes,
    required this.cities,
    required this.finishingTypes,
    required this.paymentOptions,
    required this.imageRules,
  });

  factory AddPropertyOptionsResponseModel.fromJson(Map<String, dynamic> json) {
    List<FilterOptionModel> parse(String key) => (json[key] as List)
        .map((e) => FilterOptionModel.fromJson(e))
        .toList();

    return AddPropertyOptionsResponseModel(
      propertyTypes: parse('property_types'),
      cities: parse('cities'),
      finishingTypes: parse('finishing_types'),
      paymentOptions: parse('payment_options'),
      imageRules: ImageUploadRulesModel.fromJson(json['image_rules']),
    );
  }

  Map<String, dynamic> toJson() => {
    'property_types': propertyTypes.map((e) => e.toJson()).toList(),
    'cities': cities.map((e) => e.toJson()).toList(),
    'finishing_types': finishingTypes.map((e) => e.toJson()).toList(),
    'payment_options': paymentOptions.map((e) => e.toJson()).toList(),
    'image_rules': imageRules.toJson(),
  };
}
