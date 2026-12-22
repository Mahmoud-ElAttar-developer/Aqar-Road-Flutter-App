import 'package:real_estate_app/features/edit_property/data/models/edit_property_details_model.dart';
import 'package:real_estate_app/features/edit_property/data/models/edit_property_update_request_model.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

abstract class EditPropertyRepository {
  Future<EditPropertyDetailsModel> getPropertyDetails(String propertyId);

  Future<List<FilterOptionModel>> getActivePropertyTypes();

  Future<void> updateProperty({
    required String propertyId,
    required EditPropertyUpdateRequestModel request,
  });
}
