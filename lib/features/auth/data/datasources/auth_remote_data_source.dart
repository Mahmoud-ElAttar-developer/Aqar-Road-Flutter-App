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
import 'package:real_estate_app/core/constants/api_constants.dart';
import 'package:real_estate_app/core/network/dio_client.dart';
import 'package:real_estate_app/features/auth/data/models/confirm_email_request_model.dart';
import 'package:real_estate_app/features/auth/data/models/register_request.dart';
import 'package:real_estate_app/features/auth/data/models/register_response_model.dart';
import 'package:real_estate_app/features/auth/data/models/resend_confirmation_request_model.dart';

class AuthRemoteDataSource {
  final DioClient _client;

  AuthRemoteDataSource(this._client);

  Future<RegisterResponseModel> register(RegisterRequest request) async {
    final response = await _client.post(
      ApiConstants.registerEndpoint,
      data: request.toJson(),
    );

    return RegisterResponseModel.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  Future<void> confirmEmail(ConfirmEmailRequestModel request) async {
    await _client.post(ApiConstants.confirmEmailEndpoint, data: request.toJson());
  }

  Future<void> resendConfirmation(
    ResendConfirmationRequestModel request,
  ) async {
    await _client.post(ApiConstants.resendConfirmationEndpoint, data: request.toJson());
  }
}
