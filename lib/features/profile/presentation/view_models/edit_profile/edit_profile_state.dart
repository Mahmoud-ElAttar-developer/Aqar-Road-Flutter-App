import 'dart:io';

import '../../../data/models/update_profile_request_model.dart';

class EditProfileState {
  final String countryCode;
  final File? selectedImage;
  final bool isLoading;
  final UpdateProfileRequestModel? updatedProfile;

  const EditProfileState({
    this.countryCode = '+20',
    this.selectedImage,
    this.isLoading = false,
    this.updatedProfile,
  });

  EditProfileState copyWith({
    String? countryCode,
    File? selectedImage,
    bool? isLoading,
    bool clearSelectedImage = false,
    UpdateProfileRequestModel? updatedProfile,
  }) {
    return EditProfileState(
      countryCode: countryCode ?? this.countryCode,
      selectedImage: clearSelectedImage
          ? null
          : selectedImage ?? this.selectedImage,
      isLoading: isLoading ?? this.isLoading,
      updatedProfile: updatedProfile ?? this.updatedProfile,
    );
  }
}