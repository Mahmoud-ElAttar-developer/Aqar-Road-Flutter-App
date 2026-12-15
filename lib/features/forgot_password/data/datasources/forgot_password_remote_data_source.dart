import 'package:dio/dio.dart';
import 'package:real_estate_app/core/network/dio_client.dart';
import 'package:real_estate_app/features/auth/data/models/forgot_password_request_model.dart';

import '../models/reset_password_request_model.dart';

class ForgotPasswordRemoteDataSource {
  final DioClient dioClient;

  ForgotPasswordRemoteDataSource({required this.dioClient});

  Future<void> requestPasswordReset(ForgotPasswordRequestModel request) async {
    await dioClient.post(
      '/api/Auth/forget-password',
      data: request.toJson(),
      options: Options(extra: {'skipAuth': true}),
    );
  }

  Future<void> resetPassword(ResetPasswordRequestModel request) async {
    await dioClient.post(
      '/api/Auth/reset-password',
      data: request.toJson(),
      options: Options(extra: {'skipAuth': true}),
    );
  }
}
