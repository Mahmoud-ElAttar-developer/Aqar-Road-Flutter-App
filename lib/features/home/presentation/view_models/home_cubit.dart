import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/error_handler.dart';
import '../../data/models/property_card_model.dart';
import '../../data/models/property_category_model.dart';
import '../../data/repositories/home_repository.dart';
import 'home_state.dart';

/// Manages Home screen properties and property-type category filtering.
class HomeCubit extends Cubit<HomeState> {
  final HomeRepository homeRepository;

  HomeCubit({required this.homeRepository}) : super(const HomeState());

  Future<void> loadProperties({bool refresh = false}) async {
    if (state.isLoading) return;

    emit(
      state.copyWith(
        status: HomeStatus.loading,
        clearErrorMessage: true,
      ),
    );

    try {
      final response = await homeRepository.getProperties();
      if (isClosed) return;

      final items = response.items;
      final categories = _buildCategories(items);

      final hasSelectedCategory = categories.any(
        (category) => category.id == state.selectedCategoryId,
      );
      final activeCategoryId = hasSelectedCategory
          ? state.selectedCategoryId
          : PropertyCategoryModel.allId;

      emit(
        state.copyWith(
          status: HomeStatus.success,
          allProperties: items,
          categories: categories,
          selectedCategoryId: activeCategoryId,
          filteredProperties: _filterProperties(items, activeCategoryId),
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

  void selectCategory(String categoryId) {
    if (categoryId == state.selectedCategoryId) return;

    emit(
      state.copyWith(
        selectedCategoryId: categoryId,
        filteredProperties: _filterProperties(state.allProperties, categoryId),
      ),
    );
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

    final typeCategories = countsByKey.entries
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
        (property) => property.propertyType.trim().toLowerCase() == normalizedTarget,
      ),
    );
  }
}
