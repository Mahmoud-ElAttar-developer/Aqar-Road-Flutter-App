
import 'package:real_estate_app/features/add_property/data/models/add_property_options_response_model.dart';
import 'package:real_estate_app/features/add_property/data/models/image_upload_rules_model.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

/// TEMPORARY data until the options API is connected.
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

  // Egyptian governorates (temporary mock data).
  static const List<FilterOptionModel> governorates = [
    FilterOptionModel(id: '1', name: 'القاهرة'),
    FilterOptionModel(id: '2', name: 'الجيزة'),
    FilterOptionModel(id: '3', name: 'الإسكندرية'),
    FilterOptionModel(id: '4', name: 'الدقهلية'),
    FilterOptionModel(id: '5', name: 'البحر الأحمر'),
    FilterOptionModel(id: '6', name: 'البحيرة'),
    FilterOptionModel(id: '7', name: 'الفيوم'),
    FilterOptionModel(id: '8', name: 'الغربية'),
    FilterOptionModel(id: '9', name: 'الإسماعيلية'),
    FilterOptionModel(id: '10', name: 'المنوفية'),
    FilterOptionModel(id: '11', name: 'المنيا'),
    FilterOptionModel(id: '12', name: 'القليوبية'),
    FilterOptionModel(id: '13', name: 'الوادي الجديد'),
    FilterOptionModel(id: '14', name: 'السويس'),
    FilterOptionModel(id: '15', name: 'أسوان'),
    FilterOptionModel(id: '16', name: 'أسيوط'),
    FilterOptionModel(id: '17', name: 'بني سويف'),
    FilterOptionModel(id: '18', name: 'بورسعيد'),
    FilterOptionModel(id: '19', name: 'دمياط'),
    FilterOptionModel(id: '20', name: 'الشرقية'),
    FilterOptionModel(id: '21', name: 'جنوب سيناء'),
    FilterOptionModel(id: '22', name: 'كفر الشيخ'),
    FilterOptionModel(id: '23', name: 'مطروح'),
    FilterOptionModel(id: '24', name: 'الأقصر'),
    FilterOptionModel(id: '25', name: 'قنا'),
    FilterOptionModel(id: '26', name: 'شمال سيناء'),
    FilterOptionModel(id: '27', name: 'سوهاج'),
  ];

  // Districts depend on the selected city.
  // TODO(api): replace with the districts API.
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
