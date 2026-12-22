import 'package:real_estate_app/features/add_property/presentation/view_models/add_property_mock_data.dart';
import 'package:real_estate_app/features/edit_property/data/models/edit_property_details_model.dart';
import 'package:real_estate_app/features/edit_property/data/models/edit_property_type_option.dart';
import 'package:real_estate_app/features/edit_property/data/models/edit_property_update_request_model.dart';
import 'package:real_estate_app/features/edit_property/presentation/models/edit_property_server_image.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_state.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class EditPropertyDetailsMapper {
  const EditPropertyDetailsMapper._();

  static const Map<String, String> _governorateAliases = {
    'cairo': 'القاهرة',
    'giza': 'الجيزة',
    'alexandria': 'الإسكندرية',
    'dakahlia': 'الدقهلية',
    'red sea': 'البحر الأحمر',
    'beheira': 'البحيرة',
    'fayoum': 'الفيوم',
    'gharbia': 'الغربية',
    'ismailia': 'الإسماعيلية',
    'menoufia': 'المنوفية',
    'minya': 'المنيا',
    'qalyubia': 'القليوبية',
    'new valley': 'الوادي الجديد',
    'suez': 'السويس',
    'aswan': 'أسوان',
    'assiut': 'أسيوط',
    'beni suef': 'بني سويف',
    'port said': 'بورسعيد',
    'damietta': 'دمياط',
    'sharqia': 'الشرقية',
    'south sinai': 'جنوب سيناء',
    'kafr el sheikh': 'كفر الشيخ',
    'matrouh': 'مطروح',
    'luxor': 'الأقصر',
    'qena': 'قنا',
    'north sinai': 'شمال سيناء',
    'sohag': 'سوهاج',
  };

  static const Map<String, String> _cityAliases = {
    'cairo': 'القاهرة',
    'new cairo': 'القاهرة الجديدة',
    'badr': 'بدر',
    'el shorouk': 'الشروق',
    'shorouk': 'الشروق',
    '15th of may': '15 مايو',
    'giza': 'الجيزة',
    '6th of october': 'السادس من أكتوبر',
    '6 october': 'السادس من أكتوبر',
    'sheikh zayed': 'الشيخ زايد',
    'alexandria': 'الإسكندرية',
    'borg el arab': 'برج العرب',
  };

  static EditPropertyState toLoadedState({
    required EditPropertyDetailsModel details,
    required List<FilterOptionModel> propertyTypeOptions,
  }) {
    final matchedType = _matchPropertyType(
      details.propertyTypeId,
      propertyTypeOptions,
    );
    final resolvedIsResidential = _resolveIsResidential(
      matchedType,
      fallback: details.isResidential,
    );
    final governorate = matchGovernorate(details.state);
    final city = matchCity(details.city, governorate);
    final serverImages = toServerImages(details);
    final primaryImage = serverImages
        .where((image) => image.isPrimary)
        .firstOrNull;
    final summaryImageUrl = primaryImage != null
        ? primaryImage.url
        : serverImages.isNotEmpty
        ? serverImages.first.url
        : (details.imageUrl ?? '');

    return EditPropertyState(
      status: EditPropertyStatus.loaded,
      summary: EditPropertySummary(
        title: details.title ?? '',
        propertyType: matchedType?.name ?? details.propertyTypeName ?? '',
        purpose: details.purpose?.value ?? '',
        status: details.publicationState ?? details.status ?? '',
        imageUrl: summaryImageUrl,
        isDemoData: false,
      ),
      title: details.title ?? '',
      description: details.description ?? '',
      propertyType: matchedType,
      propertyTypeIsResidential: resolvedIsResidential,
      purpose: details.purpose,
      rentPeriod: details.rentPeriod,
      price: details.price,
      currency: details.currency ?? '',
      areaSize: details.areaSize,
      areaUnit: details.areaUnit ?? '',
      bedroomsCount: details.bedroomsCount,
      bathroomsCount: details.bathroomsCount,
      country: toUiCountry(details.country),
      governorate: governorate,
      city: city,
      address: details.address ?? '',
      postalCode: details.postalCode ?? '',
      latitude: details.latitude,
      longitude: details.longitude,
      propertyTypeOptions: List<FilterOptionModel>.unmodifiable(
        propertyTypeOptions,
      ),
      serverImages: serverImages,
    );
  }

  static List<EditPropertyServerImage> toServerImages(
    EditPropertyDetailsModel details,
  ) {
    final sortedMedia = [...details.media]
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    return List<EditPropertyServerImage>.unmodifiable([
      for (final item in sortedMedia)
        EditPropertyServerImage.fromMediaModel(item),
    ]);
  }

  static EditPropertyUpdateRequestModel toUpdateRequest(
    EditPropertyState state,
  ) {
    final trimmedPostalCode = state.postalCode.trim();
    return EditPropertyUpdateRequestModel(
      title: state.title.trim(),
      description: state.description.trim(),
      propertyTypeId: state.propertyType!.id,
      purpose: state.purpose!,
      price: state.price!,
      currency: state.currency,
      rentPeriod: state.purpose == PropertyPurpose.rent
          ? state.rentPeriod
          : null,
      areaSize: state.areaSize!,
      areaUnit: state.areaUnit,
      bedroomsCount: state.allowsRooms ? state.bedroomsCount : null,
      bathroomsCount: state.allowsRooms ? state.bathroomsCount : null,
      address: state.address.trim(),
      city: state.city!.name,
      state: state.governorate!.name,
      country: toApiCountry(state.country),
      postalCode: trimmedPostalCode.isEmpty ? null : trimmedPostalCode,
      latitude: state.latitude,
      longitude: state.longitude,
    );
  }

  static String toUiCountry(String? apiCountry) {
    if (apiCountry == null) return '';
    final trimmed = apiCountry.trim();
    if (trimmed.isEmpty) return '';
    if (trimmed.toLowerCase() == 'egypt') return 'مصر';
    return trimmed;
  }

  static String toApiCountry(String uiCountry) {
    final trimmed = uiCountry.trim();
    if (trimmed == 'مصر') return 'Egypt';
    return trimmed;
  }

  static FilterOptionModel? _matchPropertyType(
    String? serverTypeId,
    List<FilterOptionModel> propertyTypeOptions,
  ) {
    if (serverTypeId == null || serverTypeId.trim().isEmpty) return null;
    for (final option in propertyTypeOptions) {
      if (option.id == serverTypeId) return option;
    }
    return null;
  }

  static bool? _resolveIsResidential(
    FilterOptionModel? type, {
    bool? fallback,
  }) {
    if (type is EditPropertyTypeOption && type.isResidential != null) {
      return type.isResidential;
    }
    return fallback;
  }

  static FilterOptionModel? matchGovernorate(String? rawState) {
    if (rawState == null || rawState.trim().isEmpty) return null;
    final trimmed = rawState.trim();
    final mappedArabic = _governorateAliases[trimmed.toLowerCase()] ?? trimmed;
    for (final gov in AddPropertyMockData.governorates) {
      if (gov.name == mappedArabic) return gov;
    }
    return FilterOptionModel(id: trimmed, name: trimmed);
  }

  static FilterOptionModel? matchCity(
    String? rawCity,
    FilterOptionModel? governorate,
  ) {
    if (rawCity == null || rawCity.trim().isEmpty) return null;
    final trimmed = rawCity.trim();
    if (governorate != null) {
      final mappedArabic = _cityAliases[trimmed.toLowerCase()] ?? trimmed;
      for (final city in AddPropertyMockData.citiesOf(governorate.id)) {
        if (city.name == mappedArabic) return city;
      }
    }
    return FilterOptionModel(id: trimmed, name: trimmed);
  }
}
