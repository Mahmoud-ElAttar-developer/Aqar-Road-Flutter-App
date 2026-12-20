import 'package:real_estate_app/features/add_property/data/models/add_property_options_response_model.dart';
import 'package:real_estate_app/features/add_property/data/models/image_upload_rules_model.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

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

  // Egyptian governorates.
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

  static const Map<String, List<String>> _citiesNamesByGovernorate = {
    // Cairo
    '1': ['القاهرة', 'القاهرة الجديدة', 'بدر', 'الشروق', '15 مايو'],

    // Giza
    '2': [
      'الجيزة',
      'السادس من أكتوبر',
      'الشيخ زايد',
      'الحوامدية',
      'البدرشين',
      'الصف',
      'أطفيح',
      'العياط',
      'الواحات البحرية',
      'منشأة القناطر',
      'أوسيم',
      'كرداسة',
      'أبو النمرس',
    ],

    // Alexandria
    '3': ['الإسكندرية', 'برج العرب', 'برج العرب الجديدة'],

    // Dakahlia
    '4': [
      'المنصورة',
      'طلخا',
      'ميت غمر',
      'دكرنس',
      'أجا',
      'منية النصر',
      'السنبلاوين',
      'الجمالية',
      'شربين',
      'المطرية',
      'بلقاس',
      'ميت سلسيل',
      'جمصة',
      'محلة دمنة',
      'نبروه',
      'بني عبيد',
      'المنزلة',
      'تمي الأمديد',
      'الكردي',
      'المنصورة الجديدة',
    ],

    // Red Sea
    '5': [
      'الغردقة',
      'رأس غارب',
      'سفاجا',
      'القصير',
      'مرسى علم',
      'الشلاتين',
      'حلايب',
    ],

    // Beheira
    '6': [
      'دمنهور',
      'كفر الدوار',
      'رشيد',
      'إدكو',
      'أبو المطامير',
      'أبو حمص',
      'الدلنجات',
      'المحمودية',
      'الرحمانية',
      'إيتاي البارود',
      'حوش عيسى',
      'شبراخيت',
      'كوم حمادة',
      'بدر',
      'وادي النطرون',
      'النوبارية الجديدة',
    ],

    // Fayoum
    '7': [
      'الفيوم',
      'الفيوم الجديدة',
      'طامية',
      'سنورس',
      'إطسا',
      'إبشواي',
      'يوسف الصديق',
    ],

    // Gharbia
    '8': [
      'طنطا',
      'المحلة الكبرى',
      'كفر الزيات',
      'زفتى',
      'السنطة',
      'قطور',
      'بسيون',
      'سمنود',
    ],

    // Ismailia
    '9': [
      'الإسماعيلية',
      'فايد',
      'القنطرة شرق',
      'القنطرة غرب',
      'التل الكبير',
      'أبو صوير',
      'القصاصين الجديدة',
    ],

    // Menoufia
    '10': [
      'شبين الكوم',
      'مدينة السادات',
      'منوف',
      'أشمون',
      'قويسنا',
      'بركة السبع',
      'تلا',
      'الشهداء',
      'سرس الليان',
      'الباجور',
    ],

    // Minya
    '11': [
      'المنيا',
      'المنيا الجديدة',
      'العدوة',
      'مغاغة',
      'بني مزار',
      'مطاي',
      'سمالوط',
      'أبو قرقاص',
      'ملوي',
      'دير مواس',
    ],

    // Qalyubia
    '12': [
      'بنها',
      'قليوب',
      'شبرا الخيمة',
      'القناطر الخيرية',
      'الخانكة',
      'كفر شكر',
      'طوخ',
      'قها',
      'الخصوص',
      'العبور',
      'شبين القناطر',
    ],

    // New Valley
    '13': ['الخارجة', 'موط', 'الفرافرة', 'باريس', 'بلاط'],

    // Suez
    '14': ['السويس'],

    // Aswan
    '15': [
      'أسوان',
      'أسوان الجديدة',
      'كوم أمبو',
      'إدفو',
      'دراو',
      'أبو سمبل',
      'كلابشة',
      'الرديسية',
      'البصيلية',
      'السباعية',
      'صحاري',
    ],

    // Assiut
    '16': [
      'أسيوط',
      'أسيوط الجديدة',
      'ديروط',
      'منفلوط',
      'القوصية',
      'أبنوب',
      'أبو تيج',
      'الغنايم',
      'ساحل سليم',
      'البداري',
      'الفتح',
    ],

    // Beni Suef
    '17': [
      'بني سويف',
      'بني سويف الجديدة',
      'الواسطى',
      'ناصر',
      'إهناسيا',
      'ببا',
      'سمسطا',
      'الفشن',
    ],

    // Port Said
    '18': ['بورسعيد', 'بورفؤاد'],

    // Damietta
    '19': [
      'دمياط',
      'دمياط الجديدة',
      'رأس البر',
      'فارسكور',
      'كفر سعد',
      'الزرقا',
      'عزبة البرج',
      'السرو',
      'ميت أبو غالب',
      'كفر البطيخ',
      'الروضة',
    ],

    // Sharqia
    '20': [
      'الزقازيق',
      'العاشر من رمضان',
      'منيا القمح',
      'بلبيس',
      'مشتول السوق',
      'أبو حماد',
      'القرين',
      'ههيا',
      'أبو كبير',
      'فاقوس',
      'الصالحية الجديدة',
      'الإبراهيمية',
      'ديرب نجم',
      'كفر صقر',
      'أولاد صقر',
      'الحسينية',
      'صان الحجر',
      'منشأة أبو عمر',
      'القنايات',
    ],

    // South Sinai
    '21': [
      'الطور',
      'شرم الشيخ',
      'دهب',
      'نويبع',
      'طابا',
      'سانت كاترين',
      'أبو رديس',
      'أبو زنيمة',
      'رأس سدر',
    ],

    // Kafr El Sheikh
    '22': [
      'كفر الشيخ',
      'دسوق',
      'فوه',
      'مطوبس',
      'بلطيم',
      'الحامول',
      'بيلا',
      'الرياض',
      'سيدي سالم',
      'قلين',
      'سيدي غازي',
      'برج البرلس',
      'مسير',
    ],

    // Matrouh
    '23': [
      'مرسى مطروح',
      'الحمام',
      'العلمين',
      'الضبعة',
      'النجيلة',
      'سيدي براني',
      'السلوم',
      'سيوة',
    ],

    // Luxor
    '24': [
      'الأقصر',
      'الأقصر الجديدة',
      'البياضية',
      'الزينية',
      'القرنة',
      'أرمنت',
      'الطود',
      'إسنا',
      'طيبة الجديدة',
    ],

    // Qena
    '25': [
      'قنا',
      'قنا الجديدة',
      'أبو تشت',
      'نجع حمادي',
      'دشنا',
      'الوقف',
      'قفط',
      'نقادة',
      'قوص',
      'فرشوط',
    ],

    // North Sinai
    '26': ['العريش', 'الشيخ زويد', 'رفح', 'بئر العبد', 'الحسنة', 'نخل'],

    // Sohag
    '27': [
      'سوهاج',
      'سوهاج الجديدة',
      'أخميم',
      'أخميم الجديدة',
      'البلينا',
      'المراغة',
      'المنشأة',
      'دار السلام',
      'جرجا',
      'جهينة',
      'ساقلتة',
      'طهطا',
      'طما',
    ],
  };

  /// Returns cities belonging to the selected governorate.
  ///
  /// IDs are generated consistently from governorate ID and city order.
  /// Example:
  /// governorate 2, first city => 201
  /// governorate 2, second city => 202
  static List<FilterOptionModel> citiesOf(String governorateId) {
    final cityNames = _citiesNamesByGovernorate[governorateId];

    if (cityNames == null) {
      return const [];
    }

    final governorateNumber = int.tryParse(governorateId);

    if (governorateNumber == null) {
      return const [];
    }

    return List.generate(
      cityNames.length,
      (index) => FilterOptionModel(
        id: '$governorateNumber${(index + 1).toString().padLeft(2, '0')}',
        name: cityNames[index],
      ),
    );
  }

  static List<FilterOptionModel> districtsOf(String cityId) {
    switch (cityId) {
      // Cairo
      case '101':
        return const [
          FilterOptionModel(id: '1101', name: 'مدينة نصر'),
          FilterOptionModel(id: '1102', name: 'المعادي'),
          FilterOptionModel(id: '1103', name: 'مصر الجديدة'),
          FilterOptionModel(id: '1104', name: 'القطامية'),
        ];

      // New Cairo
      case '102':
        return const [
          FilterOptionModel(id: '1201', name: 'التجمع الأول'),
          FilterOptionModel(id: '1202', name: 'التجمع الخامس'),
          FilterOptionModel(id: '1203', name: 'الرحاب'),
          FilterOptionModel(id: '1204', name: 'مدينتي'),
        ];

      // Giza
      case '201':
        return const [
          FilterOptionModel(id: '2101', name: 'الدقي'),
          FilterOptionModel(id: '2102', name: 'العجوزة'),
          FilterOptionModel(id: '2103', name: 'الهرم'),
          FilterOptionModel(id: '2104', name: 'إمبابة'),
        ];

      // 6 October
      case '202':
        return const [
          FilterOptionModel(id: '2201', name: 'الحي الأول'),
          FilterOptionModel(id: '2202', name: 'الحي السابع'),
          FilterOptionModel(id: '2203', name: 'الحي المتميز'),
        ];

      // Sheikh Zayed
      case '203':
        return const [
          FilterOptionModel(id: '2301', name: 'الحي الأول'),
          FilterOptionModel(id: '2302', name: 'الحي الثاني'),
          FilterOptionModel(id: '2303', name: 'الحي الثالث'),
        ];

      // Alexandria
      case '301':
        return const [
          FilterOptionModel(id: '3101', name: 'سموحة'),
          FilterOptionModel(id: '3102', name: 'ستانلي'),
          FilterOptionModel(id: '3103', name: 'سيدي جابر'),
        ];

      default:
        return const [];
    }
  }
}
