import 'package:real_estate_app/core/constants/api_constants.dart';
import 'package:real_estate_app/core/network/dio_client.dart';

import '../models/auth_response_model.dart';
import '../models/confirm_email_request_model.dart';
import '../models/login_request.dart';
import '../models/refresh_token_request_model.dart';
import '../models/register_request.dart';
import '../models/register_response_model.dart';
import '../models/resend_confirmation_request_model.dart';

class AuthRemoteDataSource {
  final DioClient dioClient;

  AuthRemoteDataSource(this.dioClient);

  Future<AuthResponseModel> login(LoginRequest request) async {
    final response = await dioClient.post(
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
    final response = await dioClient.post(
      ApiConstants.refreshTokenEndpoint,
      data: request.toJson(),
    );

    return AuthResponseModel.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );
  }

  Future<RegisterResponseModel> register(RegisterRequest request) async {
    final response = await dioClient.post(
      ApiConstants.registerEndpoint,
      data: request.toJson(),
    );

    return RegisterResponseModel.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );
  }

  Future<void> confirmEmail(ConfirmEmailRequestModel request) async {
    await dioClient.post(
      ApiConstants.confirmEmailEndpoint,
      data: request.toJson(),
    );
  }

  Future<void> resendConfirmation(
    ResendConfirmationRequestModel request,
  ) async {
    await dioClient.post(
      ApiConstants.resendConfirmationEndpoint,
      data: request.toJson(),
    );
  }
}
