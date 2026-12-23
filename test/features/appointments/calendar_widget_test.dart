import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/calendar_widget.dart';

Widget _calendarApp(CalendarWidget calendar) {
  return ScreenUtilInit(
    designSize: const Size(393, 852),
    builder: (context, child) => MaterialApp(
      home: Scaffold(body: Center(child: child)),
    ),
    child: calendar,
  );
}

Finder _dayTapTarget(String day) {
  return find
      .ancestor(of: find.text(day), matching: find.byType(InkWell))
      .first;
}

void main() {
  testWidgets(
    'minimum date disables earlier days but allows today and future',
    (tester) async {
      final selectedDates = <DateTime>[];

      await tester.pumpWidget(
        _calendarApp(
          CalendarWidget(
            initialDate: DateTime(2026, 1, 1),
            minimumDate: DateTime(2026, 1, 10),
            onDateSelected: (date) {
              if (date != null) selectedDates.add(date);
            },
          ),
        ),
      );

      expect(tester.widget<InkWell>(_dayTapTarget('9')).onTap, isNull);
      expect(tester.widget<InkWell>(_dayTapTarget('10')).onTap, isNotNull);
      expect(tester.widget<InkWell>(_dayTapTarget('11')).onTap, isNotNull);

      await tester.tap(find.text('9'));
      await tester.tap(find.text('10'));

      expect(selectedDates.map((date) => date.day), [10]);
    },
  );

  testWidgets('appointment dates are marked and disabled dates are grey', (
    tester,
  ) async {
    await tester.pumpWidget(
      _calendarApp(
        CalendarWidget(
          initialDate: DateTime(2026, 1, 1),
          enabledDates: {DateTime(2026, 1, 10), DateTime(2026, 1, 15)},
        ),
      ),
    );

    expect(tester.widget<InkWell>(_dayTapTarget('11')).onTap, isNull);
    expect(
      tester.widget<Text>(find.text('11')).style?.color,
      AppColors.endedAppointmentStatus,
    );
    expect(
      tester.widget<Text>(find.text('10')).style?.color,
      AppColors.normalGold,
    );
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Container &&
            widget.decoration is BoxDecoration &&
            (widget.decoration! as BoxDecoration).color == AppColors.lightGold,
      ),
      findsNWidgets(2),
    );

    await tester.tap(find.text('10'));
    await tester.pump();

    expect(tester.widget<Text>(find.text('10')).style?.color, Colors.white);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Container &&
            widget.decoration is BoxDecoration &&
            (widget.decoration! as BoxDecoration).color == AppColors.lightGold,
      ),
      findsNWidgets(2),
    );
  });
}
