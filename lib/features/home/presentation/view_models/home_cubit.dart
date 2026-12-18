import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/error_handler.dart';
import '../../data/models/property_card_model.dart';
import '../../data/models/property_category_model.dart';
import '../../data/repositories/home_repository.dart';
import 'home_state.dart';

/// Manages Home screen properties, pagination, and category filtering.
class HomeCubit extends Cubit<HomeState> {
  final HomeRepository homeRepository;

  static const int _pageSize = 50;
  static const int _visibleBatchSize = 4;

  HomeCubit({required this.homeRepository}) : super(const HomeState());

  Future<void> loadProperties({bool refresh = false}) async {
    if (state.isLoading || state.isLoadingMore) return;

    if (!refresh && state.allProperties.isNotEmpty) return;

    emit(
      state.copyWith(
        status: HomeStatus.loading,
        currentPage: 0,
        totalPages: 1,
        clearErrorMessage: true,
      ),
    );

    try {
      final response = await homeRepository.getProperties(
        page: 1,
        pageSize: _pageSize,
      );

      if (isClosed) return;

      final items = response.items;
      final categories = _buildCategories(items);

      final hasSelectedCategory = categories.any(
        (category) => category.id == state.selectedCategoryId,
      );

      final activeCategoryId = hasSelectedCategory
          ? state.selectedCategoryId
          : PropertyCategoryModel.allId;

      final filtered = _filterProperties(items, activeCategoryId);

      emit(
        state.copyWith(
          status: HomeStatus.success,
          allProperties: items,
          categories: categories,
          selectedCategoryId: activeCategoryId,
          filteredProperties: filtered,
          currentPage: response.page,
          totalPages: response.totalPages,
          visiblePropertiesCount: _initialVisibleCount(filtered),
          clearErrorMessage: true,
        ),
      );
    } catch (error) {
      if (isClosed) return;

      final failure = ErrorHandler.handle(error);

      emit(
        state.copyWith(
          status: HomeStatus.failure,
          errorMessage: failure.message,
        ),
      );
    }
  }

  Future<void> loadMoreProperties() async {
    if (state.isLoading || state.isLoadingMore) return;

    if (state.hasMoreVisibleProperties) {
      final nextVisibleCount =
          (state.visiblePropertiesCount + _visibleBatchSize).clamp(
            0,
            state.filteredProperties.length,
          );

      emit(state.copyWith(visiblePropertiesCount: nextVisibleCount));

      return;
    }

    if (!state.hasMorePages) return;

    emit(state.copyWith(isLoadingMore: true));

    try {
      final nextPage = state.currentPage + 1;

      final response = await homeRepository.getProperties(
        page: nextPage,
        pageSize: _pageSize,
      );

      if (isClosed) return;

      final updatedProperties = [...state.allProperties, ...response.items];

      final categories = _buildCategories(updatedProperties);
      final filtered = _filterProperties(
        updatedProperties,
        state.selectedCategoryId,
      );

      final nextVisibleCount =
          (state.visiblePropertiesCount + _visibleBatchSize).clamp(
            0,
            filtered.length,
          );

      emit(
        state.copyWith(
          status: HomeStatus.success,
          allProperties: updatedProperties,
          categories: categories,
          filteredProperties: filtered,
          currentPage: response.page,
          totalPages: response.totalPages,
          visiblePropertiesCount: nextVisibleCount,
          isLoadingMore: false,
          clearErrorMessage: true,
        ),
      );
    } catch (error) {
      if (isClosed) return;

      final failure = ErrorHandler.handle(error);

      emit(state.copyWith(isLoadingMore: false, errorMessage: failure.message));
    }
  }

  void selectCategory(String categoryId) {
    if (categoryId == state.selectedCategoryId) return;

    final filtered = _filterProperties(state.allProperties, categoryId);

    emit(
      state.copyWith(
        selectedCategoryId: categoryId,
        filteredProperties: filtered,
        visiblePropertiesCount: _initialVisibleCount(filtered),
      ),
    );
  }

  int _initialVisibleCount(List<PropertyCardModel> properties) {
    return properties.length.clamp(0, _visibleBatchSize);
  }

  List<PropertyCategoryModel> _buildCategories(
    List<PropertyCardModel> properties,
  ) {
    final countsByKey = <String, int>{};
    final rawTypeByKey = <String, String>{};

    for (final property in properties) {
      final rawType = property.propertyType.trim();
      if (rawType.isEmpty) continue;

      final key = rawType.toLowerCase();

      countsByKey[key] = (countsByKey[key] ?? 0) + 1;
      rawTypeByKey.putIfAbsent(key, () => rawType);
    }

    final typeCategories =
        countsByKey.entries
            .map(
              (entry) => PropertyCategoryModel(
                id: entry.key,
                rawType: rawTypeByKey[entry.key]!,
                count: entry.value,
              ),
            )
            .toList()
          ..sort((a, b) {
            final countCompare = b.count.compareTo(a.count);

            if (countCompare != 0) return countCompare;

            return a.rawType.compareTo(b.rawType);
          });

    return [
      PropertyCategoryModel(
        id: PropertyCategoryModel.allId,
        rawType: PropertyCategoryModel.allId,
        count: properties.length,
      ),
      ...typeCategories,
    ];
  }

  List<PropertyCardModel> _filterProperties(
    List<PropertyCardModel> properties,
    String categoryId,
  ) {
    if (categoryId == PropertyCategoryModel.allId) {
      return List<PropertyCardModel>.unmodifiable(properties);
    }

    final normalizedTarget = categoryId.trim().toLowerCase();

    return List<PropertyCardModel>.unmodifiable(
      properties.where(
        (property) =>
            property.propertyType.trim().toLowerCase() == normalizedTarget,
      ),
    );
  }
}
