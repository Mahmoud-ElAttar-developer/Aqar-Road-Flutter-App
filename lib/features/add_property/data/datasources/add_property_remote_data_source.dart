
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../../../core/network/dio_client.dart';
import '../models/property_media_model.dart';

class AddPropertyRemoteDataSource {
  final DioClient _dioClient;

  AddPropertyRemoteDataSource(this._dioClient);

  String _mediaEndpoint(String propertyId) =>
      '/api/Properties/$propertyId/media';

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

    final response = await _dioClient.post(
      _mediaEndpoint(propertyId),
      data: formData,
    );

    debugPrint('POST Status Code: ${response.statusCode}');
    debugPrint('POST Response: ${response.data}');

    return PropertyMediaModel.fromJson(response.data);
  }

  Future<List<PropertyMediaModel>> getPropertyMedia(
      String propertyId,
      ) async {
    final response = await _dioClient.get(
      _mediaEndpoint(propertyId),
    );

    debugPrint('GET Status Code: ${response.statusCode}');
    debugPrint('GET Response: ${response.data}');

    return (response.data as List)
        .map((item) => PropertyMediaModel.fromJson(item))
        .toList();
  }
}
