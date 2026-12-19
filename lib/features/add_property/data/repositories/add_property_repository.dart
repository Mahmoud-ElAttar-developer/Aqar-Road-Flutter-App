
import 'package:real_estate_app/features/add_property/data/models/add_property_request_model.dart';
import 'package:real_estate_app/features/add_property/data/models/add_property_response_model.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

abstract class AddPropertyRepository {
  Future<AddPropertyResponseModel> createProperty(
    AddPropertyRequestModel request,
  );

  Future<List<FilterOptionModel>> getActivePropertyTypes();
}
