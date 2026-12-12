
import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import 'edit_profile_state.dart';

class EditProfileCubit extends Cubit<EditProfileState> {
  EditProfileCubit({String initialCountryCode = '+20'})
    : super(EditProfileState(countryCode: initialCountryCode));

  // Update country code.
  void updateCountryCode(String code) {
    emit(state.copyWith(countryCode: code));
  }

  // Pick profile image.
  Future<void> pickImage() async {
    try {
      final XFile? image = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );

      if (image == null) return;

      emit(state.copyWith(
        selectedImage: File(image.path),
      ));
    } catch (e) {
      // Error handling will be handled by the UI.
      rethrow;
    }
  }
}
