import 'package:real_estate_app/features/property/data/models/property_purpose.dart';

// Arabic labels for the purpose chips (move to localization later).
extension PropertyPurposeLabel on PropertyPurpose {
  String get label {
    switch (this) {
      case PropertyPurpose.sale:
        return 'للبيع';
      case PropertyPurpose.rent:
        return 'للايجار';
      case PropertyPurpose.dailyRent:
        return 'للايجار اليومي';
      case PropertyPurpose.shared:
        return 'للمشاركة';
      case PropertyPurpose.unknown:
        return '';
    }
  }
}