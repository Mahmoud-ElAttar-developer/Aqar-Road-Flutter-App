part of 'search_cubit.dart';

abstract class SearchState {}

class SearchInitial extends SearchState {}

class SearchFiltersUpdated extends SearchState {
  final String query;
  final String currentSort;
  final Map<String, String?> activeFilters;
  final List<Map<String, dynamic>> properties;

  SearchFiltersUpdated({
    required this.query,
    required this.currentSort,
    required this.activeFilters,
    required this.properties,
  });
}

class SearchLoading extends SearchState {}

class SearchError extends SearchState {
  final String message;
  SearchError(this.message);
}
