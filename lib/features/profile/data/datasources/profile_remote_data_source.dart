import 'dart:io';
import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/token_storage.dart';
import '../models/profile_model.dart';
import '../models/update_profile_request_model.dart';

class ProfileRemoteDataSource {
  final DioClient dioClient;
  final TokenStorage tokenStorage;

  ProfileRemoteDataSource({
    required this.dioClient,
    required this.tokenStorage,
  });

  Future<ProfileModel> getProfile() async {
    final response = await dioClient.get('/api/Auth/profile');
    return ProfileModel.fromJson(response.data as Map<String, dynamic>);
  }

  Future<ProfileModel> updateProfile(UpdateProfileRequestModel request) async {
    final response = await dioClient.put(
      '/api/Auth/profile',
      data: request.toJson(),
    );
    return ProfileModel.fromJson(response.data as Map<String, dynamic>);
  }

  Future<ProfileModel> uploadProfileImage(File imageFile) async {
    final fileName = imageFile.path.split('/').last;
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(
        imageFile.path,
        filename: fileName,
      ),
    });

    final response = await dioClient.post(
      '/api/Auth/profile/image',
      data: formData,
      options: Options(contentType: 'multipart/form-data'),
    );
    return ProfileModel.fromJson(response.data as Map<String, dynamic>);
  }

  Future<void> deleteProfileImage() async {
    await dioClient.delete('/api/Auth/profile/image');
  }

  Future<void> logout() async {
    final refreshToken = tokenStorage.getRefreshToken() ?? '';
    try {
      await dioClient.post(
        '/api/Auth/logout',
        data: {'refreshToken': refreshToken},
      );
    } finally {
      await tokenStorage.clearTokens();
    }
  }
}
