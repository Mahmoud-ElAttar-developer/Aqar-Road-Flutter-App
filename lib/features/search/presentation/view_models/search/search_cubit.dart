import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/errors/error_handler.dart';
import '../../../data/models/search_properties_query.dart';
import '../../../data/repositories/search_repository.dart';
import '../../logic/search_query_mapper.dart';
import 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit(this._repository) : super(const SearchState());

  final SearchRepository _repository;
  Timer? _debounce;
  CancelToken? _request;
  String? _loadedKeyword;

  void updateSearchQuery(String input) {
    final keyword = input.trim();
    if (keyword == state.query && state.status != SearchStatus.failure) return;

    _debounce?.cancel();
    _request?.cancel();
    if (keyword.isEmpty) {
      _loadedKeyword = null;
      emit(
        SearchState(
          activeFilters: state.activeFilters,
          currentSort: state.currentSort,
        ),
      );
      return;
    }

    // Keep the previous results visible while the new keyword settles.
    emit(
      state.copyWith(
        query: keyword,
        status: state.status == SearchStatus.loadingMore
            ? SearchStatus.success
            : null,
      ),
    );
    if (keyword != _loadedKeyword) {
      _debounce = Timer(const Duration(milliseconds: 500), retry);
    }
  }

  void applyFilters(SearchFilters filters) {
    if (filters != state.activeFilters ||
        state.status == SearchStatus.failure) {
      _search(filters: filters);
    }
  }

  void selectSort(SearchSortOption sort) {
    if (sort != state.currentSort || state.status == SearchStatus.failure) {
      _search(sort: sort);
    }
  }

  Future<void> retry() => _search();

  Future<void> loadMore() async {
    if (!state.canLoadMore || state.query != _loadedKeyword) return;
    await _search(loadMore: true);
  }

  Future<void> _search({
    SearchFilters? filters,
    SearchSortOption? sort,
    bool loadMore = false,
  }) async {
    _debounce?.cancel();
    _request?.cancel();
    if (loadMore) {
      emit(state.copyWith(status: SearchStatus.loadingMore));
    } else {
      _loadedKeyword = null;
      emit(
        SearchState(
          query: state.query,
          activeFilters: filters ?? state.activeFilters,
          currentSort: sort ?? state.currentSort,
          status: state.query.isEmpty
              ? SearchStatus.initial
              : SearchStatus.loading,
        ),
      );
    }
    if (state.query.isEmpty) return;

    final token = _request = CancelToken();
    final query = SearchPropertiesQuery(
      keyword: state.query,
      filters: state.activeFilters,
      sort: state.currentSort,
      page: state.currentPage + 1,
    );

    try {
      final response = await _repository.searchPropertiesPaginated(
        query,
        cancelToken: token,
      );
      if (isClosed || token.isCancelled) return;

      _loadedKeyword = query.keyword;
      emit(
        state.copyWith(
          status: SearchStatus.success,
          properties: loadMore
              ? SearchQueryMapper.mergeUnique(state.properties, response.items)
              : response.items,
          currentPage: response.page,
          totalPages: response.totalPages,
          totalCount: response.totalCount,
        ),
      );
    } catch (error) {
      if (isClosed ||
          token.isCancelled ||
          error is DioException && CancelToken.isCancel(error)) {
        return;
      }
      emit(
        state.copyWith(
          status: loadMore ? SearchStatus.success : SearchStatus.failure,
          errorMessage: ErrorHandler.handle(error).message,
        ),
      );
    }
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    _request?.cancel();
    return super.close();
  }
}
