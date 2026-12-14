import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import 'package:real_estate_app/features/add_property/data/models/uploaded_image_model.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

import 'add_property_mock_data.dart';
import 'add_property_state.dart';

/// Shared cubit across the four steps of the add property flow.
class AddPropertyCubit extends Cubit<AddPropertyState> {
  AddPropertyCubit() : super(const AddPropertyState());

  bool _isPickingImages = false;

  // ---------- Options ----------

  // TODO(api): replace the mock data with the options request.
  void loadOptions() {
    emit(state.copyWith(options: AddPropertyMockData.options));
  }

  // ---------- Step 1: basic info ----------

  void selectPropertyType(FilterOptionModel type) {
    emit(state.copyWith(propertyType: type));
  }

  void selectPurpose(PropertyPurpose purpose) {
    emit(state.copyWith(purpose: purpose));
  }

  // Called when the user taps "next" (the text field lives in the view).
  void saveBasicInfo({required String title}) {
    emit(state.copyWith(title: title.trim()));
  }

  // ---------- Step 2: details ----------

  // Selecting a city loads its districts and resets the old district.
  // TODO(api): load the districts of the city from the API.
  void selectCity(FilterOptionModel city) {
    emit(
      state.copyWith(
        city: city,
        districts: AddPropertyMockData.districtsOf(city.id),
        clearDistrict: true,
      ),
    );
  }

  void selectDistrict(FilterOptionModel district) {
    emit(state.copyWith(district: district));
  }

  void selectFinishing(FilterOptionModel finishing) {
    emit(state.copyWith(finishing: finishing));
  }

  // Called when the user taps "next" (the text fields live in the view).
  void saveDetails({
    double? areaSqm,
    int? bedrooms,
    int? bathrooms,
    int? floor,
    String description = '',
  }) {
    emit(
      state.copyWith(
        areaSqm: areaSqm,
        bedrooms: bedrooms,
        bathrooms: bathrooms,
        floor: floor,
        description: description.trim(),
      ),
    );
  }

  // ---------- Step 3: media ----------

  Future<void> pickImages() async {
    if (_isPickingImages) return;

    final rules = state.imageRules;
    if (!state.canAddMoreImages) {
      emit(
        state.copyWith(
          mediaErrorMessage: 'تم الوصول للحد الأقصى (${rules.maxImages} صورة)',
        ),
      );
      return;
    }

    _isPickingImages = true;
    try {
      final picked = await ImagePicker().pickMultiImage();
      if (isClosed) return;

      if (picked.isEmpty) {
        if (state.mediaErrorMessage != null) {
          emit(state.copyWith(clearMediaError: true));
        }
        return;
      }

      final maxBytes = rules.maxImageSizeMb * 1024 * 1024;
      final accepted = <UploadedImageModel>[];
      var hasRejected = false;

      for (final file in picked) {
        if (state.images.length + accepted.length >= rules.maxImages) {
          hasRejected = true;
          break;
        }

        final ext = file.path.split('.').last.toLowerCase();
        final format = ext == 'jpeg' ? 'jpg' : ext;
        if (!rules.allowedFormats.any((f) => f.toLowerCase() == format)) {
          hasRejected = true;
          continue;
        }

        final size = await file.length();
        if (isClosed) return;

        if (size > maxBytes ||
            state.images.length + accepted.length >= rules.maxImages) {
          hasRejected = true;
          continue;
        }

        accepted.add(
          UploadedImageModel(
            id: 'local_${DateTime.now().microsecondsSinceEpoch}_${accepted.length}',
            url: file.path,
          ),
        );
      }

      emit(
        state.copyWith(
          images: accepted.isEmpty
              ? state.images
              : [...state.images, ...accepted],
          mediaErrorMessage: hasRejected
              ? 'تم استبعاد بعض الصور (تأكد من الصيغة وحجم ${rules.maxImageSizeMb} ميجا والحد الأقصى ${rules.maxImages} صورة)'
              : null,
          clearMediaError: !hasRejected,
        ),
      );
    } catch (_) {
      if (!isClosed) {
        emit(
          state.copyWith(
            mediaErrorMessage: 'تعذر اختيار الصور من الجهاز، حاول مرة أخرى',
          ),
        );
      }
    } finally {
      _isPickingImages = false;
    }
  }

  void removeImage(String imageId) {
    final updated = state.images.where((image) => image.id != imageId).toList();
    emit(state.copyWith(images: updated, clearMediaError: true));
  }

  void saveVideoUrl(String videoUrl) {
    emit(state.copyWith(videoUrl: videoUrl.trim()));
  }

  // ---------- Step 4: price and payment ----------

  static double? parsePriceText(String? text) {
    final digits = (text ?? '').replaceAll(RegExp(r'[^0-9]'), '');
    return digits.isEmpty ? null : double.tryParse(digits);
  }

  void savePrice(String text) {
    final parsed = parsePriceText(text);
    emit(state.copyWith(price: parsed, clearPrice: parsed == null));
  }

  void toggleNegotiable() {
    emit(state.copyWith(isNegotiable: !state.isNegotiable));
  }

  void toggleIncludesMaintenanceAndGarage() {
    emit(
      state.copyWith(
        includesMaintenanceAndGarage: !state.includesMaintenanceAndGarage,
      ),
    );
  }

  void togglePaymentOption(FilterOptionModel option) {
    final updated = {...state.paymentOptions};
    if (updated.any((e) => e.id == option.id)) {
      updated.removeWhere((e) => e.id == option.id);
    } else {
      updated.add(option);
    }
    emit(state.copyWith(paymentOptions: updated));
  }
}
