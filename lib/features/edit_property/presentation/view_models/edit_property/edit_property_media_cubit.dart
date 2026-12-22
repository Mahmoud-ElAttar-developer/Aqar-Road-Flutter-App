import 'dart:collection';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:real_estate_app/features/edit_property/presentation/models/edit_property_server_image.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_media_state.dart';

class EditPropertyMediaCubit extends Cubit<EditPropertyMediaState> {
  EditPropertyMediaCubit({
    Iterable<EditPropertyServerImage> serverImages = const [],
    ImagePicker? imagePicker,
  }) : _imagePicker = imagePicker ?? ImagePicker(),
       super(
         EditPropertyMediaState(
           serverImages: UnmodifiableListView(serverImages.toList()),
         ),
       );

  final ImagePicker _imagePicker;
  bool _isPickingImages = false;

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
    if (isClosed || _isPickingImages) return;

    final remainingCapacity =
        EditPropertyMediaState.maximumImageCount - state.selectedImageCount;
    if (remainingCapacity <= 0) {
      emit(
        state.copyWith(
          selectionErrorMessage:
              'لا يمكن اختيار صور إضافية، الحد الأقصى ${EditPropertyMediaState.maximumImageCount} صورة',
        ),
      );
      return;
    }

    _isPickingImages = true;
    emit(state.copyWith(isPickingImages: true, clearSelectionError: true));

    try {
      final picked = await _imagePicker.pickMultiImage();
      if (isClosed || picked.isEmpty) return;

      final currentCapacity =
          EditPropertyMediaState.maximumImageCount - state.selectedImageCount;
      if (picked.length > currentCapacity) {
        emit(
          state.copyWith(
            selectionErrorMessage:
                'تعذر إضافة الصور المحددة: المتبقي $currentCapacity فقط من الحد الأقصى ${EditPropertyMediaState.maximumImageCount}. لم تتم إضافة أي صورة.',
          ),
        );
        return;
      }

      final paths = {for (final image in state.localImages) image.path};
      if (picked.any((image) => !paths.add(image.path))) {
        emit(
          state.copyWith(
            selectionErrorMessage:
                'تتضمن الصور المختارة صورًا مكررة، لم تتم إضافة أي صورة',
          ),
        );
        return;
      }

      _emitSelection(
        state.copyWith(
          localImages: UnmodifiableListView([...state.localImages, ...picked]),
        ),
      );
    } on PlatformException {
      emit(
        state.copyWith(
          selectionErrorMessage: 'تعذر فتح معرض الصور، حاول مرة أخرى',
        ),
      );
    } on MissingPluginException {
      emit(
        state.copyWith(
          selectionErrorMessage: 'اختيار الصور غير متاح على هذا الجهاز',
        ),
      );
    } finally {
      _isPickingImages = false;
      if (!isClosed && state.isPickingImages) {
        emit(state.copyWith(isPickingImages: false));
      }
    }
  }

  void toggleServerImageRemoval(String imageId) {
    if (isClosed || state.isPickingImages) return;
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
    if (isClosed || state.isPickingImages) return;
    final images = [...state.localImages]
      ..removeWhere((image) => image.path == path);
    if (images.length == state.localImages.length) return;
    _emitSelection(state.copyWith(localImages: UnmodifiableListView(images)));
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

  String? _minimumImageError(int selectedCount) =>
      selectedCount < EditPropertyMediaState.minimumImageCount
      ? 'يجب اختيار ${EditPropertyMediaState.minimumImageCount} صور على الأقل'
      : null;
}
