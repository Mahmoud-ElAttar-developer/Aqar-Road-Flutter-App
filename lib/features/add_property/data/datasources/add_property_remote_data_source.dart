
import 'package:dio/dio.dart';

import 'package:real_estate_app/core/constants/api_constants.dart';
import 'package:real_estate_app/core/network/dio_client.dart';
import 'package:real_estate_app/features/add_property/data/models/add_property_request_model.dart';
import 'package:real_estate_app/features/add_property/data/models/add_property_response_model.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class AddPropertyRemoteDataSource {
  final DioClient dioClient;

  AddPropertyRemoteDataSource(this.dioClient);

  // Create Property
  Future<AddPropertyResponseModel> createProperty(
    AddPropertyRequestModel request,
  ) async {
    try {
      final response = await dioClient.post(
        ApiConstants.propertiesEndpoint,
        data: request.toJson(),
      );

      return AddPropertyResponseModel.fromJson(
        response.data as Map<String, dynamic>,
      );
    } on DioException {
      rethrow;
    }
  }

  // Get Active Property Types
  Future<List<FilterOptionModel>> getActivePropertyTypes() async {
    final response = await dioClient.get(
      ApiConstants.activePropertyTypesEndpoint,
    );

    final List<dynamic> data = response.data as List<dynamic>;

    return data
        .map(
          (item) => FilterOptionModel.fromJson(
            item as Map<String, dynamic>,
          ),
        )
        .toList();
  }
}
