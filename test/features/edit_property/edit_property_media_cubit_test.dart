import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:real_estate_app/features/edit_property/presentation/models/edit_property_server_image.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_media_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_media_state.dart';

void main() {
  group('EditPropertyMediaCubit', () {
    test(
      'does not validate the minimum image count on initialization',
      () async {
        final cubit = EditPropertyMediaCubit();
        addTearDown(cubit.close);

        expect(cubit.state.selectedImageCount, 0);
        expect(cubit.state.hasValidatedImageCount, isFalse);
        expect(cubit.state.validationErrorMessage, isNull);
      },
    );

    test('counts local images with remaining server images', () async {
      final picker = _FakeImagePicker([XFile('local-image.jpg')]);
      final cubit = EditPropertyMediaCubit(
        serverImages: _serverImages(4),
        imagePicker: picker,
      );
      addTearDown(cubit.close);

      await cubit.pickImages();

      expect(cubit.state.selectedImageCount, 5);
      expect(cubit.state.selectedServerImages, hasLength(4));
      expect(cubit.state.localImages, hasLength(1));
      expect(cubit.validateSelectedImageCount(), isTrue);

      cubit.removeLocalImage('local-image.jpg');
      expect(cubit.state.selectedImageCount, 4);
      expect(cubit.state.serverImages, hasLength(4));
      expect(cubit.state.validationErrorMessage, 'يجب اختيار 5 صور على الأقل');
    });

    test(
      'removes marked server images from count and can restore them',
      () async {
        final cubit = EditPropertyMediaCubit(serverImages: _serverImages(5));
        addTearDown(cubit.close);

        expect(cubit.validateSelectedImageCount(), isTrue);

        cubit.toggleServerImageRemoval('server-0');
        expect(cubit.state.selectedImageCount, 4);
        expect(cubit.state.removedServerImages, hasLength(1));
        expect(
          cubit.state.validationErrorMessage,
          'يجب اختيار 5 صور على الأقل',
        );

        cubit.toggleServerImageRemoval('server-0');
        expect(cubit.state.selectedImageCount, 5);
        expect(cubit.state.removedServerImages, isEmpty);
        expect(cubit.state.validationErrorMessage, isNull);
      },
    );

    test(
      'rejects the entire picker result if it exceeds remaining capacity',
      () async {
        final picker = _FakeImagePicker([
          XFile('local-one.jpg'),
          XFile('local-two.jpg'),
        ]);
        final cubit = EditPropertyMediaCubit(
          serverImages: _serverImages(19),
          imagePicker: picker,
        );
        addTearDown(cubit.close);

        await cubit.pickImages();

        expect(picker.requestedLimits, [null]);
        expect(cubit.state.localImages, isEmpty);
        expect(cubit.state.selectedImageCount, 19);
        expect(
          cubit.state.selectionErrorMessage,
          contains('لم تتم إضافة أي صورة'),
        );
      },
    );

    test(
      'does not open the picker when the selected count is at the maximum',
      () async {
        final picker = _FakeImagePicker([XFile('unused.jpg')]);
        final cubit = EditPropertyMediaCubit(
          serverImages: _serverImages(EditPropertyMediaState.maximumImageCount),
          imagePicker: picker,
        );
        addTearDown(cubit.close);

        await cubit.pickImages();

        expect(picker.requestedLimits, isEmpty);
        expect(cubit.state.selectedImageCount, 20);
        expect(cubit.state.localImages, isEmpty);
        expect(cubit.state.selectionErrorMessage, contains('الحد الأقصى 20'));
      },
    );
  });
}

List<EditPropertyServerImage> _serverImages(int count) => [
  for (var index = 0; index < count; index++)
    EditPropertyServerImage(
      id: 'server-$index',
      url: 'https://example.test/image-$index.jpg',
    ),
];

class _FakeImagePicker extends ImagePicker {
  _FakeImagePicker(this.images);

  final List<XFile> images;
  final requestedLimits = <int?>[];

  @override
  Future<List<XFile>> pickMultiImage({
    double? maxWidth,
    double? maxHeight,
    int? imageQuality,
    int? limit,
    bool requestFullMetadata = true,
  }) async {
    requestedLimits.add(limit);
    return images;
  }
}
