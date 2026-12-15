import 'package:real_estate_app/core/errors/error_handler.dart';
import 'package:real_estate_app/core/errors/failures.dart';

import '../datasources/change_password_remote_data_source.dart';
import '../models/change_password_request_model.dart';

class ChangePasswordRepository {
  final ChangePasswordRemoteDataSource remoteDataSource;

  ChangePasswordRepository({required this.remoteDataSource});

  Future<Failure?> changePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmNewPassword,
  }) async {
    try {
      final request = ChangePasswordRequestModel(
        currentPassword: currentPassword,
        newPassword: newPassword,
        confirmNewPassword: confirmNewPassword,
      );

      await remoteDataSource.changePassword(request);

      return null;
    } catch (error) {
      return ErrorHandler.handle(error);
    }
  }
}
