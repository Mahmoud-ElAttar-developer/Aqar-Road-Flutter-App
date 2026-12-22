import 'dart:io';

import '../../../data/models/profile_model.dart';

class EditProfileState {
  final String countryCode;
  final File? selectedImage;
  final bool isLoading;
  final ProfileModel? profile;
  final String? errorMessage;
  final bool isLoggedOut;

  const EditProfileState({
    this.countryCode = '+20',
    this.selectedImage,
    this.isLoading = false,
    this.profile,
    this.errorMessage,
    this.isLoggedOut = false,
  });

  EditProfileState copyWith({
    String? countryCode,
    File? selectedImage,
    bool clearSelectedImage = false,
    bool? isLoading,
    ProfileModel? profile,
    String? errorMessage,
    bool? isLoggedOut,
  }) {
    return EditProfileState(
      countryCode: countryCode ?? this.countryCode,
      selectedImage: clearSelectedImage
          ? null
          : selectedImage ?? this.selectedImage,
      isLoading: isLoading ?? this.isLoading,
      profile: profile ?? this.profile,
      errorMessage: errorMessage,
      isLoggedOut: isLoggedOut ?? this.isLoggedOut,
    );
  }
}
