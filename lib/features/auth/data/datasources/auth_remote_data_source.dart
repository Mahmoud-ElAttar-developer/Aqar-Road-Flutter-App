import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/dio_client.dart';
import '../models/auth_response_model.dart';
import '../models/login_request.dart';
import '../models/refresh_token_request_model.dart';

class AuthRemoteDataSource {
  final DioClient _dioClient;

  AuthRemoteDataSource(this._dioClient);

  Future<AuthResponseModel> login(LoginRequest request) async {
    final response = await _dioClient.post(
      ApiConstants.loginEndpoint,
      data: request.toJson(),
    );

    return AuthResponseModel.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );
  }

  Future<AuthResponseModel> refreshToken(
    RefreshTokenRequestModel request,
  ) async {
    final response = await _dioClient.post(
      ApiConstants.refreshTokenEndpoint,
      data: request.toJson(),
    );

    return AuthResponseModel.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );
  }
}
