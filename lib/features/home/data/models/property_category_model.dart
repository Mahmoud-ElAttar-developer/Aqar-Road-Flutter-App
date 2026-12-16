import 'package:flutter/material.dart';

/// Represents a property category chip on the Home screen.
class PropertyCategoryModel {
  static const String allId = 'all';

  final String id;
  final String rawType;
  final int count;

  const PropertyCategoryModel({
    required this.id,
    required this.rawType,
    required this.count,
  });

  bool get isAll => id == allId;

  String localizedLabel({required bool isArabic, required String allLabel}) {
    if (isAll) return allLabel;

    final normalized = rawType.trim().toLowerCase();
    switch (normalized) {
      case 'apartment':
      case 'apartments':
        return isArabic ? 'شقق' : 'Apartments';
      case 'villa':
      case 'villas':
        return isArabic ? 'فلل' : 'Villas';
      case 'townhouse':
        return isArabic ? 'تاون هاوس' : 'Townhouse';
      case 'twin house':
      case 'twinhouse':
        return isArabic ? 'توين هاوس' : 'Twin House';
      case 'penthouse':
        return isArabic ? 'بنتهاوس' : 'Penthouse';
      case 'duplex':
        return isArabic ? 'دوبلكس' : 'Duplex';
      case 'shop':
      case 'commercial':
        return isArabic ? 'محلات' : 'Shops';
      case 'land':
      case 'lands':
        return isArabic ? 'أراضٍ' : 'Lands';
      case 'office':
        return isArabic ? 'مكاتب' : 'Offices';
      case 'chalet':
        return isArabic ? 'شاليهات' : 'Chalets';
      default:
        return rawType;
    }
  }

  IconData get icon {
    if (isAll) return Icons.grid_view_rounded;

    switch (rawType.trim().toLowerCase()) {
      case 'apartment':
      case 'apartments':
        return Icons.apartment_rounded;
      case 'villa':
      case 'villas':
        return Icons.villa_rounded;
      case 'townhouse':
        return Icons.holiday_village_rounded;
      case 'twin house':
      case 'twinhouse':
        return Icons.home_work_rounded;
      case 'penthouse':
        return Icons.roofing_rounded;
      case 'duplex':
        return Icons.layers_rounded;
      case 'shop':
      case 'commercial':
        return Icons.storefront_rounded;
      case 'land':
      case 'lands':
        return Icons.landscape_rounded;
      case 'office':
        return Icons.business_center_rounded;
      case 'chalet':
        return Icons.beach_access_rounded;
      default:
        return Icons.home_outlined;
    }
  }
}
