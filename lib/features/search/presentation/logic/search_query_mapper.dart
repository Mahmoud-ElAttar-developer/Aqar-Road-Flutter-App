import 'package:intl/intl.dart';

import '../../../home/data/models/property_card_model.dart';

enum FilterBoundError { invalid, exceedsMax }

abstract final class SearchQueryMapper {
  static double? parseNonNegative(String? raw) {
    final value = double.tryParse(raw?.replaceAll(',', '').trim() ?? '');
    return value != null && value >= 0 && value.isFinite ? value : null;
  }

  static String formatInitialNumber(double? value, {bool grouped = false}) {
    if (value == null) return '';
    if (value != value.roundToDouble()) return '$value';
    return grouped
        ? NumberFormat('#,###', 'en').format(value.round())
        : value.round().toString();
  }

  static FilterBoundError? validateBound(String? raw, {String? maxRaw}) {
    if (raw == null || raw.trim().isEmpty) return null;
    final value = parseNonNegative(raw);
    if (value == null) return FilterBoundError.invalid;
    final max = parseNonNegative(maxRaw);
    return max != null && value > max ? FilterBoundError.exceedsMax : null;
  }

  static List<PropertyCardModel> mergeUnique(
    List<PropertyCardModel> existing,
    List<PropertyCardModel> incoming,
  ) {
    final seenIds = existing.map((item) => item.id).toSet();
    return [
      ...existing,
      for (final item in incoming)
        if (seenIds.add(item.id)) item,
    ];
  }

  // Temporary compatibility adapter for SearchResultCard until Task 4.
  static Map<String, dynamic> toLegacyCardMap(PropertyCardModel item) => {
    'id': item.id,
    'title': item.title,
    'location': item.locationLabel,
    'price': item.price.toInt(),
    'area': item.areaSize.toInt(),
    'rooms': item.bedroomsCount,
    'bathrooms': item.bathroomsCount,
    'image': item.primaryImage,
  };
}
