import '../../../../home/data/models/property_category_model.dart';

enum PropertyTypesStatus { initial, loading, success, failure, authRequired }

class PropertyTypesState {
  const PropertyTypesState({
    this.status = PropertyTypesStatus.initial,
    this.items = const [],
  });

  final PropertyTypesStatus status;
  final List<PropertyCategoryModel> items;
}
