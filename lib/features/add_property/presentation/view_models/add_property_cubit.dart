import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import 'package:real_estate_app/core/errors/error_handler.dart';
import 'package:real_estate_app/features/add_property/data/models/add_property_options_response_model.dart';
import 'package:real_estate_app/features/add_property/data/models/add_property_request_model.dart';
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

  Future<void> loadOptions() async {
    final mockOptions = AddPropertyMockData.options;

    emit(state.copyWith(options: mockOptions));

    final repo = repository;
    if (repo == null) return;

    try {
      final propertyTypes = await repo.getActivePropertyTypes();

      if (isClosed) return;

      final updatedOptions = AddPropertyOptionsResponseModel(
        propertyTypes: propertyTypes,
        cities: mockOptions.cities,
        finishingTypes: mockOptions.finishingTypes,
        paymentOptions: mockOptions.paymentOptions,
        imageRules: mockOptions.imageRules,
      );

      emit(state.copyWith(options: updatedOptions));
    } catch (error) {
      // Keep mock options if API request fails.
    }
  }

  // Temporary mock governorates list.
  List<FilterOptionModel> get governorates => AddPropertyMockData.governorates;

  // ---------- Step 1: basic info ----------

  void selectPropertyType(FilterOptionModel type) {
    emit(state.copyWith(propertyType: type));
  }

  void selectPurpose(PropertyPurpose purpose) {
    emit(
      state.copyWith(
        purpose: purpose,
        clearRentPeriod: purpose != PropertyPurpose.rent,
      ),
    );
  }

  void selectRentPeriod(String rentPeriod) {
    emit(state.copyWith(rentPeriod: rentPeriod));
  }

  void saveBasicInfo({required String title}) {
    emit(state.copyWith(title: title.trim()));
  }

  // ---------- Step 2: details ----------

  // City and district.
  // Districts remain mock data until the API supports them.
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

  // Country and governorate.
  void selectCountry(String country) {
    emit(state.copyWith(country: country, clearGovernorate: true));
  }

  void selectGovernorate(FilterOptionModel governorate) {
    emit(state.copyWith(governorate: governorate));
  }

  // Property address and postal code.
  void savePropertyAddress(String address) {
    emit(state.copyWith(propertyAddress: address.trim()));
  }

  void savePostalCode(String postalCode) {
    emit(state.copyWith(postalCode: postalCode.trim()));
  }

  // Map location.
  void saveLocation({required double latitude, required double longitude}) {
    emit(state.copyWith(latitude: latitude, longitude: longitude));
  }

  void clearLocation() {
    emit(state.copyWith(clearLatitude: true, clearLongitude: true));
  }

  // Area unit.
  void selectAreaUnit(String areaUnit) {
    emit(state.copyWith(areaUnit: areaUnit));
  }

  // Finishing remains mock data for now.
  void selectFinishing(FilterOptionModel finishing) {
    emit(state.copyWith(finishing: finishing));
  }

  // Save all step 2 details.
  void saveDetails({
    double? areaSqm,
    int? bedrooms,
    int? bathrooms,
    int? floor,
    String description = '',
    String? propertyAddress,
    String? postalCode,
    String? areaUnit,
  }) {
    emit(
      state.copyWith(
        areaSqm: areaSqm,
        clearAreaSqm: areaSqm == null,
        bedrooms: bedrooms,
        clearBedrooms: bedrooms == null,
        bathrooms: bathrooms,
        clearBathrooms: bathrooms == null,
        floor: floor,
        clearFloor: floor == null,
        description: description.trim(),
        propertyAddress: propertyAddress?.trim(),
        postalCode: postalCode?.trim(),
        areaUnit: areaUnit,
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

        final int size;
        try {
          size = await file.length();
        } catch (_) {
          if (isClosed) return;
          hasRejected = true;
          continue;
        }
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
          mediaUploadStatus:
              accepted.isNotEmpty &&
                  state.mediaUploadStatus == MediaBatchUploadStatus.success
              ? MediaBatchUploadStatus.initial
              : null,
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
        state.images[index].uploadStatus == MediaUploadStatus.uploaded) {
      return;
    }

    final images = [...state.images]..removeAt(index);
    final remaining = state.copyWith(images: images, clearMediaError: true);
    final failed = images
        .where((image) => image.uploadStatus == MediaUploadStatus.failed)
        .firstOrNull;
    emit(
      remaining.copyWith(
        mediaUploadStatus: failed != null
            ? MediaBatchUploadStatus.failure
            : remaining.allMediaUploaded
            ? MediaBatchUploadStatus.success
            : MediaBatchUploadStatus.initial,
        mediaUploadError: failed?.errorMessage,
        clearMediaUploadError: failed?.errorMessage == null,
      ),
    );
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
            const {401, 403, 404}.contains(failure.statusCode)) {
          break;
        }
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
    if (text == null ||
        !RegExp(r'^(?:[0-9]+|[0-9]{1,3}(?:,[0-9]{3})+)$').hasMatch(text)) {
      return null;
    }
    final parsed = double.tryParse(text.replaceAll(',', ''));
    return parsed != null && parsed.isFinite && parsed > 0 ? parsed : null;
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

  // ---------- Publish property ----------

  Future<void> publishProperty() async {
    if (state.isPublishing) return;

    if (state.title.trim().isEmpty ||
        state.propertyType == null ||
        state.purpose == null ||
        state.city == null ||
        state.governorate == null ||
        state.propertyAddress.trim().isEmpty ||
        state.areaSqm == null ||
        state.price == null ||
        state.description.trim().isEmpty) {
      emit(
        state.copyWith(
          publishError: 'من فضلك تأكدي من استكمال البيانات المطلوبة',
        ),
      );
      return;
    }

    if (state.price! <= 0 || state.areaSqm! <= 0) {
      emit(
        state.copyWith(publishError: 'السعر والمساحة يجب أن يكونا أكبر من صفر'),
      );
      return;
    }

    if (state.purpose == PropertyPurpose.rent &&
        (state.rentPeriod == null || state.rentPeriod!.isEmpty)) {
      emit(state.copyWith(publishError: 'من فضلك اختاري مدة الإيجار'));
      return;
    }

    final uuidPattern = RegExp(
      r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
    );

    if (!uuidPattern.hasMatch(state.propertyType!.id)) {
      emit(
        state.copyWith(
          publishError: 'نوع العقار المختار غير مرتبط ببيانات السيرفر',
        ),
      );
      return;
    }

    final repo = repository;
    if (repo == null) {
      emit(
        state.copyWith(
          publishError: 'فشل نشر العقار، حاولي مرة أخرى',
        ),
      );
      return;
    }

    emit(state.copyWith(isPublishing: true, clearPublishError: true));

    try {
      final request = AddPropertyRequestModel(
        title: state.title.trim(),
        description: state.description.trim(),
        propertyTypeId: state.propertyType!.id,
        purpose: state.purpose!,
        price: state.price!,
        currency: 'EGP',
        rentPeriod: state.rentPeriod,
        areaSize: state.areaSqm!,
        areaUnit: state.areaUnit,
        bedroomsCount: state.bedrooms,
        bathroomsCount: state.bathrooms,
        address: state.propertyAddress.trim(),
        city: state.city!.name,
        state: state.governorate!.name,
        country: state.country == 'مصر' ? 'Egypt' : state.country,
        postalCode: state.postalCode.isEmpty ? null : state.postalCode,
        latitude: state.latitude,
        longitude: state.longitude,
      );

      final response = await repo.createProperty(request);

      if (isClosed) return;

      emit(
        state.copyWith(
          isPublishing: false,
          publishedProperty: response,
          clearPublishError: true,
        ),
      );
    } catch (error) {
      if (isClosed) return;

      emit(
        state.copyWith(
          isPublishing: false,
          publishError: 'فشل نشر العقار، حاولي مرة أخرى',
        ),
      );
    }
  }
}
