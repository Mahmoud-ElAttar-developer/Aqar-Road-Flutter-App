import 'filter_option_model.dart';

class FilterOptionsResponseModel {
  final List<FilterOptionModel> propertyTypes;
  final List<FilterOptionModel> budgets;
  final List<FilterOptionModel> cities;
  final List<FilterOptionModel> projectStatuses;
  final List<FilterOptionModel> developers;
  final List<FilterOptionModel> priceRanges;

  const FilterOptionsResponseModel({
    required this.propertyTypes,
    required this.budgets,
    required this.cities,
    required this.projectStatuses,
    required this.developers,
    required this.priceRanges,
  });

  factory FilterOptionsResponseModel.fromJson(Map<String, dynamic> json) {
    List<FilterOptionModel> parse(String key) => (json[key] as List)
        .map((e) => FilterOptionModel.fromJson(e))
        .toList();

    return FilterOptionsResponseModel(
      propertyTypes: parse('property_types'),
      budgets: parse('budgets'),
      cities: parse('cities'),
      projectStatuses: parse('project_statuses'),
      developers: parse('developers'),
      priceRanges: parse('price_ranges'),
    );
  }

  Map<String, dynamic> toJson() => {
    'property_types': propertyTypes.map((e) => e.toJson()).toList(),
    'budgets': budgets.map((e) => e.toJson()).toList(),
    'cities': cities.map((e) => e.toJson()).toList(),
    'project_statuses': projectStatuses.map((e) => e.toJson()).toList(),
    'developers': developers.map((e) => e.toJson()).toList(),
    'price_ranges': priceRanges.map((e) => e.toJson()).toList(),
  };
}