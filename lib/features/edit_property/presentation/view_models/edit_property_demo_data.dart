import 'package:real_estate_app/features/add_property/presentation/view_models/add_property_mock_data.dart';
import 'package:real_estate_app/features/edit_property/presentation/models/edit_property_details_mapper.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_state.dart';
import 'package:real_estate_app/features/home/data/models/property_card_model.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class EditPropertyDemoData {
  const EditPropertyDemoData._();

  static EditPropertyState loadedStateFor(
    PropertyCardModel? property, {
    bool isDemoData = true,
  }) {
    final propertyTypes = AddPropertyMockData.options.propertyTypes;
    if (property == null) {
      return EditPropertyState(
        status: EditPropertyStatus.loaded,
        summary: EditPropertySummary(
          title: 'شقة فاخرة بالشيخ زايد',
          propertyType: 'شقة',
          purpose: 'Sale',
          status: 'Available',
          imageUrl: '',
          isDemoData: isDemoData,
        ),
        title: 'شقة فاخرة بالشيخ زايد',
        description:
            'شقة سكنية حديثة التشطيب بموقع مميز قريب من الخدمات والمحاور الرئيسية.',
        propertyType: propertyTypes[1],
        purpose: PropertyPurpose.sale,
        price: 2500000,
        currency: 'EGP',
        areaSize: 145,
        areaUnit: 'SquareMeter',
        bedroomsCount: 3,
        bathroomsCount: 2,
        floor: 3,
        finishing: AddPropertyMockData.options.finishingTypes.first,
        country: 'مصر',
        governorate: AddPropertyMockData.governorates[1],
        city: const FilterOptionModel(id: '203', name: 'الشيخ زايد'),
        neighborhood: 'الحي المتميز',
        address: 'الحي المتميز، شارع النزهة، قطعة 14',
        postalCode: '12588',
        isNegotiable: true,
        paymentOptions: {AddPropertyMockData.options.paymentOptions.last},
        propertyTypeOptions: propertyTypes,
      );
    }

    final matchedType = _matchPropertyType(property.propertyType, propertyTypes);
    final governorate =
        EditPropertyDetailsMapper.matchGovernorate(property.state) ??
        AddPropertyMockData.governorates[1];
    final parsedPurpose = PropertyPurpose.fromJson(
      property.purpose.trim().toLowerCase(),
    );
    final resolvedTitle = property.title.trim().isEmpty
        ? 'شقة سكنية مميزة'
        : property.title.trim();

    return EditPropertyState(
      status: EditPropertyStatus.loaded,
      summary: EditPropertySummary(
        title: resolvedTitle,
        propertyType: matchedType.name,
        purpose: property.purpose,
        status: property.status,
        imageUrl: property.imageUrl,
        isDemoData: isDemoData,
      ),
      title: resolvedTitle,
      description: 'عقار مميز في موقع حيوي وقريب من الخدمات الأساسية.',
      propertyType: matchedType,
      purpose: parsedPurpose == PropertyPurpose.unknown
          ? PropertyPurpose.sale
          : parsedPurpose,
      rentPeriod: property.rentPeriod,
      price: property.price > 0 ? property.price : 2500000,
      currency: property.currency.trim().isEmpty ? 'EGP' : property.currency,
      areaSize: property.areaSize > 0 ? property.areaSize : 120,
      areaUnit: property.areaUnit.trim().isEmpty
          ? 'SquareMeter'
          : property.areaUnit,
      bedroomsCount: property.bedroomsCount > 0 ? property.bedroomsCount : 3,
      bathroomsCount: property.bathroomsCount > 0 ? property.bathroomsCount : 2,
      floor: 3,
      finishing: AddPropertyMockData.options.finishingTypes.first,
      country: 'مصر',
      governorate: governorate,
      city: EditPropertyDetailsMapper.matchCity(property.city, governorate),
      address: 'شارع النيل الرئيسي، قطعة 12',
      postalCode: '12511',
      paymentOptions: {AddPropertyMockData.options.paymentOptions.last},
      propertyTypeOptions: [
        ...propertyTypes,
        if (!propertyTypes.contains(matchedType)) matchedType,
      ],
    );
  }

  static FilterOptionModel _matchPropertyType(
    String rawType,
    List<FilterOptionModel> types,
  ) {
    final normalized = rawType.trim().toLowerCase();
    const aliases = {
      'villa': 'فيلا',
      'apartment': 'شقة',
      'duplex': 'دوبلكس',
      'office': 'مكتب',
      'shop': 'محل',
      'store': 'محل',
      'land': 'ارض',
    };
    final targetName = aliases[normalized];
    return types.firstWhere(
      (option) =>
          option.name.trim().toLowerCase() == normalized ||
          option.id.trim().toLowerCase() == normalized ||
          option.name == targetName,
      orElse: () => types[1],
    );
  }
}
