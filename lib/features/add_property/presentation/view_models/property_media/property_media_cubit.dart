import 'dart:collection';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:real_estate_app/core/errors/error_handler.dart';
import 'package:real_estate_app/features/add_property/data/models/uploaded_image_model.dart';
import 'package:real_estate_app/features/add_property/data/repositories/add_property_repository.dart';

import 'property_media_state.dart';

class PropertyMediaCubit extends Cubit<PropertyMediaState> {
  PropertyMediaCubit({required this.repository, ImagePicker? imagePicker})
    : _imagePicker = imagePicker ?? ImagePicker(),
      super(const PropertyMediaState());

  final AddPropertyRepository repository;
  final ImagePicker _imagePicker;
  String? _uploadedPropertyId;
  bool _isPickingImages = false;

  Future<void> pickImages() async {
    if (isClosed || _isPickingImages || state.isUploadingMedia) return;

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
      final existingPaths = {for (final image in state.images) image.localPath};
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

        final name = file.name;
        final dot = name.lastIndexOf('.');
        final ext = dot < 0 ? '' : name.substring(dot + 1).toLowerCase();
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
            localPath: file.path,
            fileName: name,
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
          images: accepted.isEmpty
              ? null
              : UnmodifiableListView([...state.images, ...accepted]),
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
    final failed = images
        .where((image) => image.uploadStatus == MediaUploadStatus.failed)
        .firstOrNull;
    emit(
      state.copyWith(
        images: UnmodifiableListView(images),
        clearMediaError: true,
        mediaUploadError: failed?.errorMessage,
        clearMediaUploadError: failed?.errorMessage == null,
      ),
    );
  }

  void saveVideoUrl(String videoUrl) {
    final url = videoUrl.trim();
    if (url != state.videoUrl) emit(state.copyWith(videoUrl: url));
  }

  Future<bool> uploadMediaForProperty(String propertyId) async {
    final id = propertyId.trim();

    if (isClosed || state.isUploadingMedia || _isPickingImages) return false;
    if (id.isEmpty || state.images.isEmpty) return false;
    if (_uploadedPropertyId != null && _uploadedPropertyId != id) return false;

    if (state.allMediaUploaded) return true;
    _uploadedPropertyId = id;

    emit(state.copyWith(isUploadingMedia: true, clearMediaUploadError: true));

    String? errorMessage;

    for (int i = 0; i < state.images.length; i++) {
      final image = state.images[i];
      if (image.uploadStatus == MediaUploadStatus.uploaded) continue;

      _updateImageAt(i, image.withUpload(MediaUploadStatus.uploading));

      try {
        final result = await repository.uploadPropertyMedia(
          propertyId: id,
          filePath: image.localPath,
          fileName: image.fileName,
        );

        if (isClosed) return false;

        _updateImageAt(
          i,
          image.withUpload(MediaUploadStatus.uploaded, result: result),
        );
      } catch (error) {
        if (isClosed) return false;

        final failure = ErrorHandler.handle(error);
        errorMessage ??= failure.message;

        _updateImageAt(
          i,
          image.withUpload(
            MediaUploadStatus.failed,
            errorMessage: failure.message,
          ),
        );

        if (failure.isConnectionError ||
            const {401, 403, 404}.contains(failure.statusCode)) {
          break;
        }
      }
    }

    emit(
      state.copyWith(isUploadingMedia: false, mediaUploadError: errorMessage),
    );

    return state.allMediaUploaded;
  }

  void _updateImageAt(int index, UploadedImageModel image) {
    final images = [...state.images]..[index] = image;
    emit(state.copyWith(images: UnmodifiableListView(images)));
  }
}
