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
        purpose: PropertyPurpose.sale,
      ),
      localOnlyFields: const EditPropertyLocalOnlyFields(
        finishing: FilterOptionModel(id: 'demo-finishing', name: 'غير متوفر'),
      ),
    );
  }
}
