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

  // Pagination
  final int currentPage;
  final int totalPages;
  final bool isLoadingMore;

  // Number of properties currently visible in the horizontal list.
  final int visiblePropertiesCount;

  const HomeState({
    this.status = HomeStatus.initial,
    this.allProperties = const [],
    this.filteredProperties = const [],
    this.categories = const [],
    this.selectedCategoryId = PropertyCategoryModel.allId,
    this.errorMessage,
    this.currentPage = 0,
    this.totalPages = 1,
    this.isLoadingMore = false,
    this.visiblePropertiesCount = 4,
  });

  bool get isLoading => status == HomeStatus.loading;

  bool get hasMorePages => currentPage < totalPages;

  bool get hasMoreVisibleProperties =>
      visiblePropertiesCount < filteredProperties.length;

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
    int? currentPage,
    int? totalPages,
    bool? isLoadingMore,
    int? visiblePropertiesCount,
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
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      visiblePropertiesCount:
          visiblePropertiesCount ?? this.visiblePropertiesCount,
    );
  }
}
