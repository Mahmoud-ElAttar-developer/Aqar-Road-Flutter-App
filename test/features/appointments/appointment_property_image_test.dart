import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:real_estate_app/features/appointments/data/models/property_media_model.dart';
import 'package:real_estate_app/features/appointments/presentation/views/appointment_details_view.dart';

Widget _testApp(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(393, 852),
    child: child,
    builder: (context, child) => MaterialApp(
      home: Scaffold(body: Center(child: child)),
    ),
  );
}

void _setScreenSize(WidgetTester tester) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(393, 852);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPhysicalSize);
}

PropertyMediaModel _media({
  required String id,
  required String url,
  String type = 'Image',
  String contentType = 'image/jpeg',
  int sortOrder = 0,
  bool isPrimary = false,
}) {
  return PropertyMediaModel(
    id: id,
    type: type,
    url: url,
    contentType: contentType,
    sortOrder: sortOrder,
    isPrimary: isPrimary,
  );
}

void main() {
  testWidgets('filters videos and empty URLs, preferring primary sort order', (
    tester,
  ) async {
    _setScreenSize(tester);

    await tester.pumpWidget(
      _testApp(
        AppointmentPropertyImage(
          media: [
            _media(
              id: 'video',
              url: 'https://example.invalid/video.mp4',
              type: 'Video',
              contentType: 'video/mp4',
              isPrimary: true,
            ),
            _media(id: 'empty', url: '  ', isPrimary: true, sortOrder: 1),
            _media(
              id: 'primary-later',
              url: 'https://example.invalid/primary-later.jpg',
              isPrimary: true,
              sortOrder: 9,
            ),
            _media(
              id: 'primary-first',
              url: 'https://example.invalid/primary-first.jpg',
              isPrimary: true,
              sortOrder: 2,
            ),
            _media(
              id: 'secondary',
              url: 'https://example.invalid/secondary.jpg',
              sortOrder: 0,
            ),
          ],
        ),
      ),
    );

    final image = tester.widget<Image>(find.byType(Image));
    expect((image.image as NetworkImage).url, contains('primary-first.jpg'));
    expect(image.height, 200);
    expect(image.fit, BoxFit.cover);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows placeholder when there is no usable image', (
    tester,
  ) async {
    _setScreenSize(tester);

    await tester.pumpWidget(
      _testApp(
        AppointmentPropertyImage(
          media: [
            _media(
              id: 'video',
              url: 'https://example.invalid/video.mp4',
              contentType: 'video/mp4',
            ),
            _media(id: 'empty', url: ''),
          ],
        ),
      ),
    );

    expect(find.byIcon(Icons.broken_image), findsOneWidget);
    expect(tester.getSize(find.byType(AppointmentPropertyImage)).height, 200);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows placeholder when the selected image fails to load', (
    tester,
  ) async {
    _setScreenSize(tester);

    await tester.pumpWidget(
      _testApp(
        AppointmentPropertyImage(
          media: [
            _media(id: 'image', url: 'https://example.invalid/image.jpg'),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.broken_image), findsOneWidget);
    expect(tester.getSize(find.byType(AppointmentPropertyImage)).height, 200);
    expect(tester.takeException(), isNull);
  });
}
