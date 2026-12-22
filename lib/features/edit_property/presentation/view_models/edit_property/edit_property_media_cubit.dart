import 'dart:collection';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:real_estate_app/core/errors/error_handler.dart';
import 'package:real_estate_app/core/errors/failures.dart';
import 'package:real_estate_app/features/add_property/data/models/uploaded_image_model.dart';
import 'package:real_estate_app/features/edit_property/data/repositories/edit_property_repository.dart';
import 'package:real_estate_app/features/edit_property/presentation/models/edit_property_server_image.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_media_state.dart';

class EditPropertyMediaSyncResult {
  const EditPropertyMediaSyncResult({
    required this.uploadedCount,
    required this.failedCount,
    this.skippedDueToBusy = false,
    this.errorMessage,
    this.refreshedServerImages,
  });

  final int uploadedCount, failedCount;
  final bool skippedDueToBusy;
  final String? errorMessage;
  final List<EditPropertyServerImage>? refreshedServerImages;

  bool get succeeded =>
      failedCount == 0 && errorMessage == null && !skippedDueToBusy;
}

class EditPropertyMediaCubit extends Cubit<EditPropertyMediaState> {
  EditPropertyMediaCubit({
    this._propertyId = '',
    this._repository,
    Iterable<EditPropertyServerImage> serverImages = const [],
    ImagePicker? imagePicker,
  }) : _imagePicker = imagePicker ?? ImagePicker(),
       super(
         EditPropertyMediaState(
           serverImages: UnmodifiableListView(serverImages.toList()),
         ),
       );

  final String _propertyId;
  final EditPropertyMediaRepository? _repository;
  final ImagePicker _imagePicker;
  bool _isPicking = false;
  bool _isUploading = false;

  bool get _isBusy =>
      _isPicking ||
      _isUploading ||
      state.isPickingImages ||
      state.isUploadingMedia;

  void updateVideoLink(String value) => emit(state.copyWith(videoLink: value));

  void setServerImages(Iterable<EditPropertyServerImage> images) {
    if (isClosed) return;
    final sorted = images.toList()
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    final validIds = {for (final image in sorted) image.id};
    _emitSelection(
      state.copyWith(
        serverImages: UnmodifiableListView(sorted),
        removedServerImageIds: Set<String>.unmodifiable(
          state.removedServerImageIds.where(validIds.contains),
        ),
      ),
    );
  }

  bool validateSelectedImageCount() {
    final error = _minimumImageError(state.selectedImageCount);
    emit(
      state.copyWith(
        hasValidatedImageCount: true,
        validationErrorMessage: error,
        clearValidationError: error == null,
      ),
    );
    return error == null;
  }

  Future<void> pickImages() async {
    if (isClosed || _isBusy) return;

    final maxImages = EditPropertyMediaState.maximumImageCount;
    if (maxImages - state.selectedImageCount <= 0) {
      _emitPickError('لا يمكن اختيار صور إضافية، الحد الأقصى $maxImages صورة');
      return;
    }

    _isPicking = true;
    emit(state.copyWith(isPickingImages: true, clearSelectionError: true));

    try {
      final picked = await _imagePicker.pickMultiImage();
      if (isClosed || picked.isEmpty) return;

      final remaining = maxImages - state.selectedImageCount;
      if (picked.length > remaining) {
        _emitPickError(
          'تعذر إضافة الصور المحددة: المتبقي $remaining فقط من الحد الأقصى $maxImages. لم تتم إضافة أي صورة.',
        );
        return;
      }

      final paths = {
        for (final image in state.localUploads)
          image.localPath.isNotEmpty ? image.localPath : image.fileName,
      };
      if (picked.any(
        (file) => !paths.add(file.path.isNotEmpty ? file.path : file.name),
      )) {
        _emitPickError(
          'تتضمن الصور المختارة صورًا مكررة، لم تتم إضافة أي صورة',
        );
        return;
      }

      final rules = EditPropertyMediaState.imageRules;
      final maxBytes = rules.maxImageSizeMb * 1024 * 1024;
      final accepted = <UploadedImageModel>[];
      var hasRejected = false;

      for (final file in picked) {
        final fileName = _basename(
          file.name.trim().isNotEmpty ? file.name : file.path,
        );
        if (!await _isValidImageFile(
          file,
          fileName,
          maxBytes,
          rules.allowedFormats,
        )) {
          if (isClosed) return;
          hasRejected = true;
          continue;
        }
        if (isClosed) return;
        accepted.add(
          UploadedImageModel(
            id: 'local_${DateTime.now().microsecondsSinceEpoch}_${accepted.length}',
            localPath: file.path,
            fileName: fileName,
          ),
        );
      }

      final selectionError = hasRejected
          ? 'تم استبعاد بعض الصور (تأكد من الصيغة وحجم ${rules.maxImageSizeMb} ميجابايت كحد أقصى)'
          : null;
      final updatedUploads = accepted.isEmpty
          ? state.localUploads
          : UnmodifiableListView([...state.localUploads, ...accepted]);
      final validationError =
          state.hasValidatedImageCount && accepted.isNotEmpty
          ? _minimumImageError(
              state.selectedServerImages.length + updatedUploads.length,
            )
          : state.validationErrorMessage;

      emit(
        state.copyWith(
          localUploads: updatedUploads,
          selectionErrorMessage: selectionError,
          clearSelectionError: selectionError == null,
          clearUploadError: accepted.isNotEmpty,
          validationErrorMessage: validationError,
          clearValidationError: validationError == null,
        ),
      );
    } on PlatformException {
      _emitPickError('تعذر فتح معرض الصور، حاول مرة أخرى');
    } on MissingPluginException {
      _emitPickError('اختيار الصور غير متاح على هذا الجهاز');
    } finally {
      _isPicking = false;
      if (!isClosed && state.isPickingImages) {
        emit(state.copyWith(isPickingImages: false));
      }
    }
  }

  void toggleServerImageRemoval(String imageId) {
    if (isClosed || _isBusy) return;
    if (!state.serverImages.any((image) => image.id == imageId)) return;
    final removedIds = Set<String>.from(state.removedServerImageIds);
    if (!removedIds.add(imageId)) removedIds.remove(imageId);
    _emitSelection(
      state.copyWith(
        removedServerImageIds: Set<String>.unmodifiable(removedIds),
      ),
    );
  }

  void removeLocalImage(String path) {
    if (isClosed || _isBusy) return;
    final index = state.localUploads.indexWhere((i) => i.localPath == path);
    if (index == -1) return;
    final status = state.localUploads[index].uploadStatus;
    if (status == MediaUploadStatus.uploading ||
        status == MediaUploadStatus.uploaded) {
      return;
    }
    final uploads = [...state.localUploads]..removeAt(index);
    final failed = uploads
        .where((i) => i.uploadStatus == MediaUploadStatus.failed)
        .firstOrNull;
    _emitSelection(
      state.copyWith(
        localUploads: UnmodifiableListView(uploads),
        uploadErrorMessage: failed?.errorMessage,
        clearUploadError: failed?.errorMessage == null,
      ),
    );
  }

  Future<EditPropertyMediaSyncResult> saveMediaChanges([
    String? propertyId,
  ]) async {
    if (isClosed || _isBusy) {
      return const EditPropertyMediaSyncResult(
        uploadedCount: 0,
        failedCount: 0,
        skippedDueToBusy: true,
      );
    }
    if (!state.hasMediaChanges) {
      return const EditPropertyMediaSyncResult(
        uploadedCount: 0,
        failedCount: 0,
      );
    }

    final targetId = (propertyId ?? _propertyId).trim();
    final repository = _repository;
    if (repository == null || targetId.isEmpty) {
      const message = 'تعذر حفظ تغييرات الصور، حاول مرة أخرى';
      emit(state.copyWith(uploadErrorMessage: message));
      return EditPropertyMediaSyncResult(
        uploadedCount: 0,
        failedCount: state.pendingUploads.length,
        errorMessage: message,
      );
    }

    _isUploading = true;
    emit(state.copyWith(isUploadingMedia: true, clearUploadError: true));

    var uploadedCount = 0;
    var failedCount = 0;
    String? firstError;
    List<EditPropertyServerImage>? refreshedImages;

    try {
      for (var i = 0; i < state.localUploads.length; i++) {
        final item = state.localUploads[i];
        if (item.uploadStatus == MediaUploadStatus.uploaded) continue;

        _updateUploadAt(i, item.withUpload(MediaUploadStatus.uploading));
        try {
          final remote = await repository.uploadPropertyMedia(
            propertyId: targetId,
            filePath: item.localPath,
            fileName: item.fileName,
          );
          if (isClosed) {
            return EditPropertyMediaSyncResult(
              uploadedCount: uploadedCount,
              failedCount: failedCount,
            );
          }
          uploadedCount++;
          _updateUploadAt(
            i,
            item.withUpload(MediaUploadStatus.uploaded, result: remote),
          );
        } catch (error) {
          if (isClosed) {
            return EditPropertyMediaSyncResult(
              uploadedCount: uploadedCount,
              failedCount: failedCount + 1,
            );
          }
          final failure = error is Failure ? error : ErrorHandler.handle(error);
          final message = _mapUploadErrorMessage(failure);
          firstError ??= message;
          failedCount++;
          _updateUploadAt(
            i,
            item.withUpload(MediaUploadStatus.failed, errorMessage: message),
          );

          if (failure.isConnectionError ||
              const {401, 403, 404}.contains(failure.statusCode)) {
            failedCount += state.localUploads
                .skip(i + 1)
                .where((e) => e.uploadStatus != MediaUploadStatus.uploaded)
                .length;
            break;
          }
        }
      }

      // Keep the originals if any new image could not be uploaded.
      final deletedIds = <String>{};
      if (failedCount == 0) {
        for (final image in state.removedServerImages) {
          if (isClosed) break;
          try {
            await repository.deletePropertyMedia(
              propertyId: targetId,
              mediaId: image.id,
            );
            deletedIds.add(image.id);
          } catch (error) {
            final failure = error is Failure
                ? error
                : ErrorHandler.handle(error);
            firstError =
                failure.serverMessage ?? 'تعذر حذف الصورة، حاول مرة أخرى';
            break;
          }
        }
      }

      if (!isClosed && (uploadedCount > 0 || deletedIds.isNotEmpty)) {
        refreshedImages = await _refreshServerMedia(
          repository,
          targetId,
          deletedIds,
        );
      }
      if (!isClosed) {
        emit(
          state.copyWith(
            isUploadingMedia: false,
            uploadErrorMessage: firstError,
            clearUploadError: firstError == null,
          ),
        );
      }
      return EditPropertyMediaSyncResult(
        uploadedCount: uploadedCount,
        failedCount: failedCount,
        errorMessage: firstError,
        refreshedServerImages: refreshedImages,
      );
    } finally {
      _isUploading = false;
      if (!isClosed && state.isUploadingMedia) {
        emit(state.copyWith(isUploadingMedia: false));
      }
    }
  }

  Future<bool> _isValidImageFile(
    XFile file,
    String fileName,
    int maxBytes,
    List<String> allowedFormats,
  ) async {
    final dot = fileName.lastIndexOf('.');
    final ext = dot < 0 ? '' : fileName.substring(dot + 1).toLowerCase();
    final format = ext == 'jpeg' ? 'jpg' : ext;
    if (!allowedFormats.any((f) => f.toLowerCase() == format)) return false;

    try {
      final size = await file.length();
      return size > 0 && size <= maxBytes;
    } on FileSystemException {
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<List<EditPropertyServerImage>?> _refreshServerMedia(
    EditPropertyMediaRepository repository,
    String propertyId,
    Set<String> deletedIds,
  ) async {
    var images = state.serverImages;
    try {
      final media = await repository.getPropertyMedia(propertyId);
      images = [
        for (final item in media)
          if (!item.type.toLowerCase().contains('video'))
            EditPropertyServerImage.fromMediaModel(item),
      ];
    } catch (_) {
      // Fall back to the confirmed writes if the list request fails.
    }
    if (isClosed) return null;
    final byId = {
      for (final image in images)
        if (!deletedIds.contains(image.id)) image.id: image,
    };
    for (final item in state.localUploads) {
      if (item.remote case final remote?) {
        byId.putIfAbsent(
          remote.id,
          () => EditPropertyServerImage.fromMediaModel(remote),
        );
      }
    }
    emit(state.copyWith(localUploads: List.unmodifiable(state.pendingUploads)));
    setServerImages(byId.values);
    return state.serverImages;
  }

  void _updateUploadAt(int index, UploadedImageModel updated) {
    if (isClosed || index < 0 || index >= state.localUploads.length) return;
    emit(
      state.copyWith(
        localUploads: UnmodifiableListView(
          [...state.localUploads]..[index] = updated,
        ),
      ),
    );
  }

  void _emitPickError(String message) =>
      emit(state.copyWith(selectionErrorMessage: message));

  String _mapUploadErrorMessage(Failure failure) {
    if (failure.isConnectionError) {
      return 'تعذر الاتصال بالإنترنت أثناء رفع الصور';
    }
    return switch (failure.statusCode) {
      400 => failure.serverMessage ?? 'صيغة أو حجم الصورة غير مقبول من الخادم',
      401 => 'يرجى تسجيل الدخول ثم المحاولة مرة أخرى',
      403 => 'ليس لديك صلاحية لإضافة صور لهذا العقار',
      404 => 'العقار غير موجود أو تعذر العثور عليه',
      413 => 'حجم الصورة يتجاوز الحد المسموح به على الخادم',
      _ => failure.serverMessage ?? 'تعذر رفع الصورة، حاول مرة أخرى',
    };
  }

  void _emitSelection(EditPropertyMediaState updated) {
    final error = updated.hasValidatedImageCount
        ? _minimumImageError(updated.selectedImageCount)
        : null;
    emit(
      updated.copyWith(
        validationErrorMessage: error,
        clearValidationError: error == null,
        clearSelectionError: true,
      ),
    );
  }

  String? _minimumImageError(int count) =>
      count < EditPropertyMediaState.minimumImageCount
      ? 'يجب اختيار ${EditPropertyMediaState.minimumImageCount} صور على الأقل'
      : null;

  String _basename(String path) {
    final normalized = path.replaceAll('\\', '/');
    final slash = normalized.lastIndexOf('/');
    return slash == -1 ? normalized : normalized.substring(slash + 1);
  }
}
