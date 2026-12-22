class SearchFiltersModel {
  final String? query;
  final String? propertyTypeId;
  final String? budgetId;
  final String? cityId;
  final String? projectStatusId;
  final String? developerId;
  final String? priceRangeId;

  const SearchFiltersModel({
    this.query,
    this.propertyTypeId,
    this.budgetId,
    this.cityId,
    this.projectStatusId,
    this.developerId,
    this.priceRangeId,
  });

  factory SearchFiltersModel.fromJson(Map<String, dynamic> json) {
    return SearchFiltersModel(
      query: json['query'],
      propertyTypeId: json['property_type_id']?.toString(),
      budgetId: json['budget_id']?.toString(),
      cityId: json['city_id']?.toString(),
      projectStatusId: json['project_status_id']?.toString(),
      developerId: json['developer_id']?.toString(),
      priceRangeId: json['price_range_id']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    if (query != null) 'query': query,
    if (propertyTypeId != null) 'property_type_id': propertyTypeId,
    if (budgetId != null) 'budget_id': budgetId,
    if (cityId != null) 'city_id': cityId,
    if (projectStatusId != null) 'project_status_id': projectStatusId,
    if (developerId != null) 'developer_id': developerId,
    if (priceRangeId != null) 'price_range_id': priceRangeId,
  };
}
