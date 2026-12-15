import 'package:real_estate_app/core/network/dio_client.dart';

import '../models/change_password_request_model.dart';

class ChangePasswordRemoteDataSource {
  final DioClient dioClient;

  ChangePasswordRemoteDataSource({required this.dioClient});

  Future<void> changePassword(ChangePasswordRequestModel request) async {
    await dioClient.post('/api/Auth/change-password', data: request.toJson());
  }
}
