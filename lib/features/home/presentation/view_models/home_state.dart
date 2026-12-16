import '../../data/models/property_card_model.dart';
import '../../data/models/property_category_model.dart';

enum HomeStatus { initial, loading, success, failure }

class HomeState {
  final HomeStatus status;
  final List<PropertyCardModel> allProperties;
  final List<PropertyCardModel> filteredProperties;
  final List<PropertyCategoryModel> categories;
  final String selectedCategoryId;
  final String? errorMessage;

  const HomeState({
    this.status = HomeStatus.initial,
    this.allProperties = const [],
    this.filteredProperties = const [],
    this.categories = const [],
    this.selectedCategoryId = PropertyCategoryModel.allId,
    this.errorMessage,
  });

  bool get isLoading => status == HomeStatus.loading;

  PropertyCategoryModel? get selectedCategory {
    for (final category in categories) {
      if (category.id == selectedCategoryId) {
        return category;
      }
    }
    return null;
  }

  HomeState copyWith({
    HomeStatus? status,
    List<PropertyCardModel>? allProperties,
    List<PropertyCardModel>? filteredProperties,
    List<PropertyCategoryModel>? categories,
    String? selectedCategoryId,
    String? errorMessage,
    bool clearErrorMessage = false,
  }) {
    return HomeState(
      status: status ?? this.status,
      allProperties: allProperties ?? this.allProperties,
      filteredProperties: filteredProperties ?? this.filteredProperties,
      categories: categories ?? this.categories,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      errorMessage: clearErrorMessage
          ? null
          : (errorMessage ?? this.errorMessage),
    );
  }
}
