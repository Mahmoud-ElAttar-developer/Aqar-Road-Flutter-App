import 'dart:io';

import 'package:real_estate_app/features/profile/data/datasources/profile_remote_data_source.dart';

import '../models/profile_model.dart';
import '../models/update_profile_request_model.dart';

class ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepository({required this.remoteDataSource});

  Future<ProfileModel> getProfile() => remoteDataSource.getProfile();

  Future<ProfileModel> updateProfile(UpdateProfileRequestModel request) =>
      remoteDataSource.updateProfile(request);

  Future<ProfileModel> uploadProfileImage(File imageFile) =>
      remoteDataSource.uploadProfileImage(imageFile);

  Future<void> deleteProfileImage() => remoteDataSource.deleteProfileImage();

  Future<void> logout() => remoteDataSource.logout();
}
