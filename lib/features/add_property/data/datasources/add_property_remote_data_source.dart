import 'package:dio/dio.dart';

import 'package:real_estate_app/core/constants/api_constants.dart';
import 'package:real_estate_app/core/network/dio_client.dart';
import 'package:real_estate_app/features/add_property/data/models/add_property_request_model.dart';
import 'package:real_estate_app/features/add_property/data/models/add_property_response_model.dart';
import 'package:real_estate_app/features/add_property/data/models/property_media_model.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

class AddPropertyRemoteDataSource {
  final DioClient dioClient;

  AddPropertyRemoteDataSource(this.dioClient);

  String _mediaEndpoint(String propertyId) =>
      '/api/Properties/$propertyId/media';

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

  Future<PropertyMediaModel> uploadPropertyMedia({
    required String propertyId,
    required String filePath,
    String? fileName,
  }) async {
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(
        filePath,
        filename: fileName,
      ),
    });

    final response = await dioClient.post(
      _mediaEndpoint(propertyId),
      data: formData,
    );

    final data = response.data;
    if (data is! Map) {
      throw const FormatException('Unexpected media upload response format.');
    }

    return PropertyMediaModel.fromJson(Map<String, dynamic>.from(data));
  }

  Future<List<PropertyMediaModel>> getPropertyMedia(String propertyId) async {
    final response = await dioClient.get(_mediaEndpoint(propertyId));

    final data = response.data;
    if (data is! List) {
      throw const FormatException('Unexpected property media list format.');
    }

    return data.map((item) {
      if (item is! Map) {
        throw const FormatException('Unexpected property media item format.');
      }
      return PropertyMediaModel.fromJson(Map<String, dynamic>.from(item));
    }).toList();
  }

  Future<void> updatePropertyStatus({
    required String propertyId,
    required String targetStatus,
    String? reason,
  }) async {
    await dioClient.patch(
      '${ApiConstants.propertiesEndpoint}/$propertyId/status',
      data: {
        'targetStatus': targetStatus,
        'reason': reason,
      },
    );
  }
}
