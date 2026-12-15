import 'package:real_estate_app/core/errors/error_handler.dart';
import 'package:real_estate_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:real_estate_app/features/auth/data/models/confirm_email_request_model.dart';
import 'package:real_estate_app/features/auth/data/models/register_request.dart';
import 'package:real_estate_app/features/auth/data/models/register_response_model.dart';
import 'package:real_estate_app/features/auth/data/models/resend_confirmation_request_model.dart';

class AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepository({required this.remoteDataSource});

  Future<RegisterResponseModel> register(RegisterRequest request) async {
    try {
      return await remoteDataSource.register(request);
    } catch (error) {
      throw ErrorHandler.handle(error);
    }
  }

  Future<void> confirmEmail(ConfirmEmailRequestModel request) async {
    try {
      await remoteDataSource.confirmEmail(request);
    } catch (error) {
      throw ErrorHandler.handle(error);
    }
  }

  Future<void> resendConfirmation(
    ResendConfirmationRequestModel request,
  ) async {
    try {
      await remoteDataSource.resendConfirmation(request);
    } catch (error) {
      throw ErrorHandler.handle(error);
    }
  }
}
