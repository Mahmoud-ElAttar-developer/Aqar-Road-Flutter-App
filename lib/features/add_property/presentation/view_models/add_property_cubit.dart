import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import 'package:real_estate_app/core/errors/error_handler.dart';
import 'package:real_estate_app/features/add_property/data/models/uploaded_image_model.dart';
import 'package:real_estate_app/features/add_property/data/repositories/add_property_repository.dart';
import 'package:real_estate_app/features/property/data/models/property_purpose.dart';
import 'package:real_estate_app/features/search/data/models/filter_option_model.dart';

import 'add_property_mock_data.dart';
import 'add_property_state.dart';

/// Shared cubit across the four steps of the add property flow.
class AddPropertyCubit extends Cubit<AddPropertyState> {
  AddPropertyCubit({this.repository, ImagePicker? imagePicker})
    : _imagePicker = imagePicker ?? ImagePicker(),
      super(const AddPropertyState());

  final AddPropertyRepository? repository;
  final ImagePicker _imagePicker;
  String? _uploadedPropertyId;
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
    if (_isPickingImages || state.isUploadingMedia) return;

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
      final picked = await _imagePicker.pickMultiImage(
        limit: rules.maxImages - state.images.length,
      );
      if (isClosed) return;

      if (picked.isEmpty) {
        if (state.mediaErrorMessage != null) {
          emit(state.copyWith(clearMediaError: true));
        }
        return;
      }

      final maxBytes = rules.maxImageSizeMb * 1024 * 1024;
      final existingPaths = state.images
          .map((e) => e.localPath ?? e.url)
          .toSet();
      final accepted = <UploadedImageModel>[];
      bool hasRejected = false;
      bool hasDuplicates = false;

      for (final file in picked) {
        if (state.images.length + accepted.length >= rules.maxImages) {
          hasRejected = true;
          break;
        }

        if (!existingPaths.add(file.path)) {
          hasDuplicates = true;
          continue;
        }

        final ext = file.name.contains('.')
            ? file.name.split('.').last.toLowerCase()
            : '';
        final format = ext == 'jpeg' ? 'jpg' : ext;

        if (!rules.allowedFormats.any((f) => f.toLowerCase() == format)) {
          hasRejected = true;
          continue;
        }

        final size = await file.length();
        if (isClosed) return;

        if (size > maxBytes) {
          hasRejected = true;
          continue;
        }

        accepted.add(
          UploadedImageModel(
            id: 'local_${DateTime.now().microsecondsSinceEpoch}_${accepted.length}',
            url: file.path,
            localPath: file.path,
            fileName: file.name,
          ),
        );
      }

      final errorMessage = hasRejected
          ? 'تم استبعاد بعض الصور (تأكد من الصيغة وحجم ${rules.maxImageSizeMb} ميجا والحد الأقصى ${rules.maxImages} صورة)'
          : hasDuplicates
          ? 'تم تجاهل الصور المكررة'
          : null;

      emit(
        state.copyWith(
          images: [...state.images, ...accepted],
          mediaErrorMessage: errorMessage,
          clearMediaError: errorMessage == null,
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
    if (state.isUploadingMedia) return;

    final index = state.images.indexWhere((e) => e.id == imageId);
    if (index == -1 ||
        state.images[index].uploadStatus == MediaUploadStatus.uploaded)
      return;

    final images = [...state.images]..removeAt(index);
    emit(state.copyWith(images: images, clearMediaError: true));
  }

  void saveVideoUrl(String videoUrl) {
    emit(state.copyWith(videoUrl: videoUrl.trim()));
  }

  Future<bool> uploadMediaForProperty(String propertyId) async {
    final repo = repository;
    final id = propertyId.trim();

    if (state.isUploadingMedia || _isPickingImages) return false;
    if (repo == null || id.isEmpty || state.images.isEmpty) return false;
    if (_uploadedPropertyId != null && _uploadedPropertyId != id) return false;

    _uploadedPropertyId = id;

    emit(
      state.copyWith(
        mediaUploadStatus: MediaBatchUploadStatus.uploading,
        clearMediaUploadError: true,
      ),
    );

    String? errorMessage;

    for (int i = 0; i < state.images.length; i++) {
      final image = state.images[i];
      if (image.uploadStatus == MediaUploadStatus.uploaded) continue;

      _updateImageAt(
        i,
        image.copyWith(
          uploadStatus: MediaUploadStatus.uploading,
          clearErrorMessage: true,
        ),
      );

      try {
        final result = await repo.uploadPropertyMedia(
          propertyId: id,
          filePath: image.localPath ?? image.url,
          fileName: image.fileName,
        );

        if (isClosed) return false;

        _updateImageAt(
          i,
          image.copyWith(
            remoteId: result.id,
            remoteUrl: result.url,
            sortOrder: result.sortOrder,
            isPrimary: result.isPrimary,
            uploadStatus: MediaUploadStatus.uploaded,
            clearErrorMessage: true,
          ),
        );
      } catch (error) {
        if (isClosed) return false;

        final failure = ErrorHandler.handle(error);
        errorMessage ??= failure.message;

        _updateImageAt(
          i,
          image.copyWith(
            uploadStatus: MediaUploadStatus.failed,
            errorMessage: failure.message,
          ),
        );

        if (failure.isConnectionError ||
            const {401, 403, 404}.contains(failure.statusCode))
          break;
      }
    }

    final success = state.allMediaUploaded;

    emit(
      state.copyWith(
        mediaUploadStatus: success
            ? MediaBatchUploadStatus.success
            : MediaBatchUploadStatus.failure,
        mediaUploadError: errorMessage,
        clearMediaUploadError: success,
      ),
    );

    return success;
  }

  void _updateImageAt(int index, UploadedImageModel image) {
    final images = [...state.images]..[index] = image;
    emit(state.copyWith(images: List.unmodifiable(images)));
  }

  // ---------- Step 4: price and payment ----------

  static double? parsePriceText(String? text) {
    final digits = (text ?? '').replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return null;
    final parsed = double.tryParse(digits);
    return parsed != null && parsed > 0 ? parsed : null;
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
