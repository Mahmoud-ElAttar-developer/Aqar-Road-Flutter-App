import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/additional_notes_widget.dart';

Widget _testApp(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(393, 852),
    child: child,
    builder: (context, child) => MaterialApp(
      home: Scaffold(
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: child,
        ),
      ),
    ),
  );
}

void _setScreenSize(WidgetTester tester) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(393, 852);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPhysicalSize);
}

void main() {
  testWidgets('accepts normal input at the original field height', (
    tester,
  ) async {
    _setScreenSize(tester);
    final controller = TextEditingController();

    await tester.pumpWidget(
      _testApp(
        AdditionalNotesWidget(
          title: 'Name',
          hintText: 'Enter name',
          height: 46,
          controller: controller,
        ),
      ),
    );

    final fieldFinder = find.byType(TextFormField);
    expect(tester.getSize(fieldFinder).height, closeTo(46, 1));

    await tester.enterText(find.byType(EditableText), 'Sam');
    await tester.pump();

    expect(controller.text, 'Sam');
    expect(tester.takeException(), isNull);
    controller.dispose();
  });

  testWidgets('validation error expands below the editable field', (
    tester,
  ) async {
    _setScreenSize(tester);
    final formKey = GlobalKey<FormState>();

    await tester.pumpWidget(
      _testApp(
        Form(
          key: formKey,
          child: AdditionalNotesWidget(
            title: 'Name',
            hintText: 'Enter name',
            height: 46,
          ),
        ),
      ),
    );

    expect(tester.getSize(find.byType(TextFormField)).height, closeTo(46, 1));

    expect(formKey.currentState!.validate(), isFalse);
    await tester.pumpAndSettle();

    final errorFinder = find.text('هذا الحقل مطلوب...');
    final editableRect = tester.getRect(find.byType(EditableText));
    final errorRect = tester.getRect(errorFinder);

    expect(errorFinder, findsOneWidget);
    expect(errorRect.top, greaterThanOrEqualTo(editableRect.bottom));
    expect(tester.getSize(find.byType(TextFormField)).height, greaterThan(46));
    expect(tester.takeException(), isNull);
  });

  testWidgets('preserves and expands for multiline input', (tester) async {
    _setScreenSize(tester);
    final controller = TextEditingController();

    await tester.pumpWidget(
      _testApp(
        AdditionalNotesWidget(
          title: 'Message',
          hintText: 'Enter message',
          controller: controller,
          keyboardType: TextInputType.multiline,
        ),
      ),
    );

    final fieldFinder = find.byType(TextFormField);
    final initialHeight = tester.getSize(fieldFinder).height;
    expect(initialHeight, closeTo(94, 1));

    await tester.enterText(
      find.byType(EditableText),
      'First line\nSecond line\nThird line\nFourth line\nFifth line',
    );
    await tester.pump();

    expect(
      controller.text,
      'First line\nSecond line\nThird line\nFourth line\nFifth line',
    );
    expect(tester.getSize(fieldFinder).height, greaterThan(initialHeight));
    expect(tester.takeException(), isNull);
    controller.dispose();
  });
}
