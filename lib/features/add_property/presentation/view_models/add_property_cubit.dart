import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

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
  final AddPropertyRepository repository;

  AddPropertyCubit({required this.repository})
    : super(const AddPropertyState());

  bool _isPickingImages = false;

  // ---------- Options ----------

  Future<void> loadOptions() async {
    final mockOptions = AddPropertyMockData.options;

    emit(state.copyWith(options: mockOptions));

    try {
      final propertyTypes = await repository.getActivePropertyTypes();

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

      final response = await repository.createProperty(request);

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
