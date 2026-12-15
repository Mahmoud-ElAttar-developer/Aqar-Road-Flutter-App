import 'package:real_estate_app/features/add_property/data/models/add_property_options_response_model.dart';
import 'package:real_estate_app/features/add_property/data/models/image_upload_rules_model.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

/// TEMPORARY data until the options API is connected.
/// Delete this file when the cubit loads the real response.
class AddPropertyMockData {
  static const options = AddPropertyOptionsResponseModel(
    propertyTypes: [
      FilterOptionModel(id: '1', name: 'فيلا'),
      FilterOptionModel(id: '2', name: 'شقة'),
      FilterOptionModel(id: '3', name: 'دوبلكس'),
      FilterOptionModel(id: '4', name: 'مكتب'),
      FilterOptionModel(id: '5', name: 'محل'),
      FilterOptionModel(id: '6', name: 'ارض'),
    ],
    cities: [
      FilterOptionModel(id: '1', name: 'القاهرة'),
      FilterOptionModel(id: '2', name: 'الجيزة'),
      FilterOptionModel(id: '3', name: 'الإسكندرية'),
    ],
    finishingTypes: [
      FilterOptionModel(id: '1', name: 'سوبر لوكس'),
      FilterOptionModel(id: '2', name: 'فندقي'),
      FilterOptionModel(id: '3', name: 'بدون تشطيب'),
      FilterOptionModel(id: '4', name: 'تشطيب كامل'),
    ],
    paymentOptions: [
      FilterOptionModel(id: '1', name: 'بنكي'),
      FilterOptionModel(id: '2', name: 'تقسيط'),
      FilterOptionModel(id: '3', name: 'كاش'),
    ],
    imageRules: ImageUploadRulesModel(
      minImages: 5,
      maxImages: 20,
      maxImageSizeMb: 10,
      allowedFormats: ['png', 'jpg', 'webp'],
    ),
  );

  // Districts depend on the selected city (probably another endpoint).
  static List<FilterOptionModel> districtsOf(String cityId) {
    switch (cityId) {
      case '1':
        return const [
          FilterOptionModel(id: '11', name: 'القطامية'),
          FilterOptionModel(id: '12', name: 'التجمع الخامس'),
          FilterOptionModel(id: '13', name: 'مدينة نصر'),
        ];
      case '2':
        return const [
          FilterOptionModel(id: '21', name: 'الشيخ زايد'),
          FilterOptionModel(id: '22', name: '6 أكتوبر'),
          FilterOptionModel(id: '23', name: 'الدقي'),
        ];
      default:
        return const [
          FilterOptionModel(id: '31', name: 'سموحة'),
          FilterOptionModel(id: '32', name: 'ستانلي'),
        ];
    }
  }
}