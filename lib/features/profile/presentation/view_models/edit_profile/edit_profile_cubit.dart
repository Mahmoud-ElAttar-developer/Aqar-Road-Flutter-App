import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../../../data/models/update_profile_request_model.dart';
import '../../../data/repositories/profile_repository.dart';
import 'edit_profile_state.dart';

class EditProfileCubit extends Cubit<EditProfileState> {
  final ProfileRepository repository;

  EditProfileCubit({
    required this.repository,
    String initialCountryCode = '+20',
  }) : super(EditProfileState(countryCode: initialCountryCode));

  Future<void> loadProfile() async {
    emit(state.copyWith(isLoading: true));
    try {
      final profile = await repository.getProfile();
      emit(state.copyWith(
        isLoading: false,
        profile: profile,
        countryCode: profile.countryCode,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: 'فشل تحميل بيانات الحساب',
      ));
    }
  }

  void updateCountryCode(String code) {
    emit(state.copyWith(countryCode: code));
  }

  Future<void> updateProfile(UpdateProfileRequestModel request) async {
    emit(state.copyWith(isLoading: true));
    try {
      final updatedProfile = await repository.updateProfile(request);
      emit(state.copyWith(
        isLoading: false,
        profile: updatedProfile,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: 'فشل تحديث البيانات',
      ));
    }
  }

  Future<void> pickImage() async {
    try {
      final XFile? image = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );

      if (image == null) return;
      final file = File(image.path);

      emit(state.copyWith(selectedImage: file, isLoading: true));

      final updatedProfile = await repository.uploadProfileImage(file);
      emit(state.copyWith(
        isLoading: false,
        profile: updatedProfile,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: 'فشل رفع الصورة',
      ));
      rethrow;
    }
  }

  Future<void> deleteProfileImage() async {
    emit(state.copyWith(isLoading: true));
    try {
      await repository.deleteProfileImage();
      emit(state.copyWith(
        isLoading: false,
        clearSelectedImage: true,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: 'فشل حذف الصورة',
      ));
    }
  }

  Future<void> logout() async {
    emit(state.copyWith(isLoading: true));
    try {
      await repository.logout();
      emit(state.copyWith(isLoading: false, isLoggedOut: true));
    } catch (_) {
      emit(state.copyWith(isLoading: false, isLoggedOut: true));
    }
  }
}
