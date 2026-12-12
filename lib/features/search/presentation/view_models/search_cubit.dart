import 'package:flutter_bloc/flutter_bloc.dart';
part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchInitial());

  String searchQuery = '';
  String currentSort = 'الأحدث إضافة';
  Map<String, String?> activeFilters = {
    'propertyType': null,
    'budget': null,
    'city': 'كل المدن',
    'status': 'الكل',
    'developer': 'كل المطورين',
    'priceRange': 'أي سعر',
  };

  // ليستة فاضية تماماً لحين الربط مع الـ API
  List<Map<String, dynamic>> properties = [];

  void updateSearchQuery(String query) {
    searchQuery = query;
    _emitUpdatedState();
  }

  void applyFilters(Map<String, String?> newFilters) {
    activeFilters = newFilters;
    _emitUpdatedState();
  }

  void selectSort(String sortOption) {
    currentSort = sortOption;
    _emitUpdatedState();
  }

  void _emitUpdatedState() {
    emit(SearchFiltersUpdated(
      query: searchQuery,
      currentSort: currentSort,
      activeFilters: activeFilters,
      properties: properties,
    ));
  }
}

