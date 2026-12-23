import '../../../../home/data/models/property_card_model.dart';
import '../../../data/models/search_properties_query.dart';

enum SearchStatus { initial, loading, success, loadingMore, failure }

class SearchState {
  const SearchState({
    this.status = SearchStatus.initial,
    this.query = '',
    this.activeFilters = emptySearchFilters,
    this.currentSort = SearchSortOption.newest,
    this.properties = const [],
    this.currentPage = 0,
    this.totalPages = 0,
    this.totalCount = 0,
    this.errorMessage,
  });

  final SearchStatus status;
  final String query;
  final SearchFilters activeFilters;
  final SearchSortOption currentSort;
  final List<PropertyCardModel> properties;
  final int currentPage;
  final int totalPages;
  final int totalCount;
  final String? errorMessage;

  bool get canLoadMore =>
      status == SearchStatus.success &&
      currentPage > 0 &&
      currentPage < totalPages;

  SearchState copyWith({
    SearchStatus? status,
    String? query,
    List<PropertyCardModel>? properties,
    int? currentPage,
    int? totalPages,
    int? totalCount,
    String? errorMessage,
  }) => SearchState(
    status: status ?? this.status,
    query: query ?? this.query,
    activeFilters: activeFilters,
    currentSort: currentSort,
    properties: properties == null
        ? this.properties
        : List.unmodifiable(properties),
    currentPage: currentPage ?? this.currentPage,
    totalPages: totalPages ?? this.totalPages,
    totalCount: totalCount ?? this.totalCount,
    errorMessage: errorMessage,
  );
}
