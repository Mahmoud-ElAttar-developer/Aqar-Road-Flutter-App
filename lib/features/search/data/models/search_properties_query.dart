typedef SearchFilters = ({
  String? purpose,
  String? propertyTypeId,
  String? country,
  String? state,
  String? city,
  double? minPrice,
  double? maxPrice,
  double? minArea,
  double? maxArea,
});

const SearchFilters emptySearchFilters = (
  purpose: null,
  propertyTypeId: null,
  country: null,
  state: null,
  city: null,
  minPrice: null,
  maxPrice: null,
  minArea: null,
  maxArea: null,
);

enum SearchSortOption {
  newest('publishedAtUtc', 'desc'),
  oldest('publishedAtUtc', 'asc'),
  priceLowToHigh('price', 'asc'),
  priceHighToLow('price', 'desc'),
  areaSmallToLarge('areaSize', 'asc'),
  areaLargeToSmall('areaSize', 'desc');

  const SearchSortOption(this.field, this.direction);

  final String field;
  final String direction;
}

class SearchPropertiesQuery {
  const SearchPropertiesQuery({
    required this.keyword,
    required this.filters,
    required this.sort,
    required this.page,
  });

  final String keyword;
  final SearchFilters filters;
  final SearchSortOption sort;
  final int page;

  Map<String, dynamic> toQueryParameters() => {
    'Page': page,
    'PageSize': 20,
    'Keyword': keyword,
    'PropertyTypeId': ?filters.propertyTypeId,
    'Purpose': ?filters.purpose,
    'City': ?filters.city,
    'State': ?filters.state,
    'Country': ?filters.country,
    'MinPrice': ?filters.minPrice,
    'MaxPrice': ?filters.maxPrice,
    'MinArea': ?filters.minArea,
    'MaxArea': ?filters.maxArea,
    'SortBy': sort.field,
    'SortDirection': sort.direction,
  };
}
