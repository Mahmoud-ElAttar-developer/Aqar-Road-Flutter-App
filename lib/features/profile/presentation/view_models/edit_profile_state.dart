
import 'dart:io';

class EditProfileState {
  final String countryCode;
  final File? selectedImage;
  final bool isLoading;

  const EditProfileState({
    this.countryCode = '+20',
    this.selectedImage,
    this.isLoading = false,
  });

  EditProfileState copyWith({
    String? countryCode,
    File? selectedImage,
    bool? isLoading,
    bool clearSelectedImage = false,
  }) {
    return EditProfileState(
      countryCode: countryCode ?? this.countryCode,
      selectedImage: clearSelectedImage
          ? null
          : selectedImage ?? this.selectedImage,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
