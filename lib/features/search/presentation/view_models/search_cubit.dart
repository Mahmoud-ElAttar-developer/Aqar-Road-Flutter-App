import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../home/data/models/property_card_model.dart';
import '../../data/repositories/search_repository.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  final SearchRepository _searchRepository;
  Timer? _debounce;

  SearchCubit(this._searchRepository) : super(SearchInitial());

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

  List<Map<String, dynamic>> properties = [];
  List<Map<String, String>> propertyTypesList = [];

  Future<void> loadPropertyTypes() async {
    try {
      propertyTypesList = await _searchRepository.getActivePropertyTypes();
    } catch (_) {}
  }

  Future<void> fetchProperties() async {
    emit(SearchLoading());
    try {
      final sortParams = _mapSortOption(currentSort);
      final cityFilter = activeFilters['city'];
      final cityKeyword = (cityFilter != null && cityFilter != 'كل المدن')
          ? cityFilter
          : '';

      final combinedKeyword = [
        searchQuery.trim(),
        cityKeyword,
      ].where((s) => s.isNotEmpty).join(' ');

      final statusFilter = activeFilters['status'];
      String? purposeParam;
      if (statusFilter == 'للبيع' || statusFilter == 'Sale') {
        purposeParam = 'Sale';
      } else if (statusFilter == 'للإيجار' || statusFilter == 'Rent') {
        purposeParam = 'Rent';
      }

      final selectedTypeName = activeFilters['propertyType'];
      String? propertyTypeIdParam;
      if (selectedTypeName != null && selectedTypeName.isNotEmpty) {
        final match = propertyTypesList.firstWhere(
          (e) => e['name'] == selectedTypeName,
          orElse: () => {},
        );
        if (match['id'] != null && match['id']!.isNotEmpty) {
          propertyTypeIdParam = match['id'];
        }
      }

      final priceBounds = _parsePriceFilter(
        activeFilters['budget'],
        activeFilters['priceRange'],
      );

      final results = await _searchRepository.searchProperties(
        keyword: combinedKeyword,
        minPrice: priceBounds['min'],
        maxPrice: priceBounds['max'],
        propertyTypeId: propertyTypeIdParam,
        purpose: purposeParam,
        sortBy: sortParams['sortBy'],
        sortDirection: sortParams['sortDirection'],
      );

      properties = results.map(_mapPropertyToCardMap).toList();

      if (currentSort == 'السعر: من الأقل إلى الأعلى') {
        properties.sort(
          (a, b) => (a['price'] as num).compareTo(b['price'] as num),
        );
      } else if (currentSort == 'السعر: من الأعلى إلى الأقل') {
        properties.sort(
          (a, b) => (b['price'] as num).compareTo(a['price'] as num),
        );
      } else if (currentSort == 'المساحة: من الأكبر إلى الأصغر') {
        properties.sort(
          (a, b) => (b['area'] as num).compareTo(a['area'] as num),
        );
      }

      _emitUpdatedState();
    } on DioException catch (e) {
      final msg = e.response?.data is Map
          ? (e.response?.data['message']?.toString() ?? 'حدث خطأ أثناء البحث')
          : 'تعذر الاتصال بالسيرفر، تحقق من الإنترنت';
      emit(SearchError(msg));
    } catch (e) {
      emit(SearchError('حدث خطأ غير متوقع: $e'));
    }
  }

  void updateSearchQuery(String query) {
    searchQuery = query;
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      fetchProperties();
    });
  }

  void applyFilters(Map<String, String?> newFilters) {
    activeFilters = newFilters;
    fetchProperties();
  }

  void selectSort(String sortOption) {
    currentSort = sortOption;
    fetchProperties();
  }

  Map<String, double?> _parsePriceFilter(String? budget, String? priceRange) {
    final selected = (priceRange != null && priceRange != 'أي سعر')
        ? priceRange
        : budget;

    if (selected == null || selected == 'أي سعر') {
      return {'min': null, 'max': null};
    }
    if (selected.contains('أقل من 5') || selected.contains('1M - 3M')) {
      return {'min': null, 'max': 3000000};
    }
    if (selected.contains('5 - 10') || selected.contains('3M - 7M')) {
      return {'min': 3000000, 'max': 7000000};
    }
    if (selected.contains('أكثر من 10')) {
      return {'min': 7000000, 'max': null};
    }
    return {'min': null, 'max': null};
  }

  Map<String, String?> _mapSortOption(String sortOption) {
    switch (sortOption) {
      case 'السعر: من الأقل إلى الأعلى':
        return {'sortBy': 'price', 'sortDirection': 'asc'};
      case 'السعر: من الأعلى إلى الأقل':
        return {'sortBy': 'price', 'sortDirection': 'desc'};
      case 'المساحة: من الأكبر إلى الأصغر':
        return {'sortBy': 'areaSize', 'sortDirection': 'desc'};
      case 'الأحدث إضافة':
      default:
        return {'sortBy': 'publishedAtUtc', 'sortDirection': 'desc'};
    }
  }

  Map<String, dynamic> _mapPropertyToCardMap(PropertyCardModel item) {
    return {
      'id': item.id,
      'title': item.title,
      'location': item.locationLabel,
      'price': item.price.toInt(),
      'area': item.areaSize.toInt(),
      'rooms': item.bedroomsCount,
      'bathrooms': item.bathroomsCount,
      'baths': item.bathroomsCount,
      'image': item.primaryImage,
      'purpose': item.purpose,
      'status': item.status,
      'isFavorited': item.isFavorited,
    };
  }

  void _emitUpdatedState() {
    emit(
      SearchFiltersUpdated(
        query: searchQuery,
        currentSort: currentSort,
        activeFilters: activeFilters,
        properties: properties,
      ),
    );
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
