import 'package:real_estate_app/core/errors/error_handler.dart';
import 'package:real_estate_app/core/errors/failures.dart';
import 'package:real_estate_app/features/auth/data/models/forgot_password_request_model.dart';

import '../datasources/forgot_password_remote_data_source.dart';
import '../models/reset_password_request_model.dart';

class ForgotPasswordRepository {
  final ForgotPasswordRemoteDataSource remoteDataSource;

  ForgotPasswordRepository({required this.remoteDataSource});

  Future<Failure?> requestPasswordReset(String email) async {
    try {
      final request = ForgotPasswordRequestModel(email: email);

      await remoteDataSource.requestPasswordReset(request);

      return null;
    } catch (error) {
      return ErrorHandler.handle(error);
    }
  }

  Future<Failure?> resetPassword({
    required String email,
    required String token,
    required String newPassword,
  }) async {
    try {
      final request = ResetPasswordRequestModel(
        email: email,
        token: token,
        newPassword: newPassword,
      );

      await remoteDataSource.resetPassword(request);

      return null;
    } catch (error) {
      return ErrorHandler.handle(error);
    }
  }
}
