import 'package:dio/dio.dart';

import 'package:real_estate_app/core/errors/error_handler.dart';
import 'package:real_estate_app/core/services/token_storage.dart';

import '../datasources/auth_remote_data_source.dart';
import '../models/auth_response_model.dart';
import '../models/confirm_email_request_model.dart';
import '../models/login_request.dart';
import '../models/refresh_token_request_model.dart';
import '../models/register_request.dart';
import '../models/register_response_model.dart';
import '../models/resend_confirmation_request_model.dart';

class AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final TokenStorage tokenStorage;

  AuthRepository({required this.remoteDataSource, required this.tokenStorage});

  // Login
  Future<AuthResponseModel> login({
    required String email,
    required String password,
  }) async {
    final response = await remoteDataSource.login(
      LoginRequest(email: email, password: password),
    );

    await _cacheAuthResponse(response);

    return response;
  }

  // Refresh Token
  Future<AuthResponseModel> refreshToken() async {
    final storedRefreshToken = tokenStorage.getRefreshToken();

    if (storedRefreshToken == null || storedRefreshToken.isEmpty) {
      await tokenStorage.clearTokens();
      throw StateError('No refresh token available.');
    }

    try {
      final response = await remoteDataSource.refreshToken(
        RefreshTokenRequestModel(refreshToken: storedRefreshToken),
      );

      await _cacheAuthResponse(response);

      return response;
    } on DioException catch (error) {
      final status = error.response?.statusCode;

      if (status == 400 || status == 401) {
        await tokenStorage.clearTokens();
      }

      rethrow;
    }
  }

  // Register
  Future<RegisterResponseModel> register(RegisterRequest request) async {
    try {
      return await remoteDataSource.register(request);
    } catch (error) {
      throw ErrorHandler.handle(error);
    }
  }

  // Confirm Email
  Future<void> confirmEmail(ConfirmEmailRequestModel request) async {
    try {
      await remoteDataSource.confirmEmail(request);
    } catch (error) {
      throw ErrorHandler.handle(error);
    }
  }

  // Resend Confirmation
  Future<void> resendConfirmation(
    ResendConfirmationRequestModel request,
  ) async {
    try {
      await remoteDataSource.resendConfirmation(request);
    } catch (error) {
      throw ErrorHandler.handle(error);
    }
  }

  // Logout
  Future<void> logout() async {
    await tokenStorage.clearTokens();
  }

  // Authentication Status
  bool isLoggedIn() => tokenStorage.hasToken();

  // Save Authentication Tokens
  Future<void> _cacheAuthResponse(AuthResponseModel response) async {
    await tokenStorage.saveTokens(
      token: response.token,
      refreshToken: response.refreshToken,
      expiresInMinutes: response.expiresInMinutes,
      refreshTokenExpiresInDays: response.refreshTokenExpiresInDays,
    );
  }
}
