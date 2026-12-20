import 'package:real_estate_app/core/constants/api_constants.dart';
import 'package:real_estate_app/core/errors/failures.dart';
import 'package:real_estate_app/core/network/dio_client.dart';
import 'package:real_estate_app/features/auth/data/repositories/auth_repository.dart';
import 'package:real_estate_app/features/home/data/models/properties_response_model.dart';

class OwnerPropertiesRepository {
  OwnerPropertiesRepository(this._client, this._auth);

  final DioClient _client;
  final AuthRepository _auth;

  Future<PropertiesResponseModel> getPage(int page) async {
    if (!_auth.isLoggedIn()) {
      throw const Failure(statusCode: 401, message: 'Sign in required.');
    }

    final response = await _client.get(
      '${ApiConstants.propertiesEndpoint}/mine',
      queryParameters: {'page': page, 'pageSize': 20},
    );

    final data = response.data;
    if (data is! Map) {
      throw const FormatException('Invalid owner properties response.');
    }
    return PropertiesResponseModel.fromJson(Map<String, dynamic>.from(data));
  }

  Future<void> deleteProperty(String propertyId) async {
    if (!_auth.isLoggedIn()) {
      throw const Failure(statusCode: 401, message: 'Sign in required.');
    }

    await _client.delete('${ApiConstants.propertiesEndpoint}/$propertyId');
  }
}
