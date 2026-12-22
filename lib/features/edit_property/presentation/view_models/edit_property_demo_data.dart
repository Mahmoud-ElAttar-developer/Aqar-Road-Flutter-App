import 'package:real_estate_app/features/edit_property/presentation/models/edit_property_ui_models.dart';
import 'package:real_estate_app/features/home/data/models/property_card_model.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class EditPropertyDemoData {
  const EditPropertyDemoData._();

  static EditPropertyInitialData forProperty(PropertyCardModel? property) {
    if (property != null) {
      return EditPropertyInitialData.fromPropertyCard(property);
    }

    return EditPropertyInitialData(
      propertyId: '',
      title: 'شقة تجريبية للمعاينة',
      propertyType: 'شقة',
      purpose: 'Sale',
      status: 'Available',
      imageUrl: '',
      isDemoData: true,
      supportedFields: const EditPropertySupportedFields(
        description: '',
        propertyType: FilterOptionModel(
          id: 'demo-property-type',
          name: 'شقة تجريبية',
        ),
        purpose: PropertyPurpose.sale,
        price: 2500000,
        currency: 'EGP',
        areaSize: 120,
        areaUnit: 'SquareMeter',
        bedroomsCount: 3,
        bathroomsCount: 2,
        country: 'مصر',
        governorate: FilterOptionModel(id: 'demo-governorate', name: 'الجيزة'),
        city: FilterOptionModel(id: 'demo-city', name: 'مدينة تجريبية'),
        address: 'عنوان تجريبي للمعاينة',
        postalCode: '12345',
      ),
      localOnlyFields: const EditPropertyLocalOnlyFields(
        finishing: FilterOptionModel(id: 'demo-finishing', name: 'غير متوفر'),
      ),
    );
  }
}
