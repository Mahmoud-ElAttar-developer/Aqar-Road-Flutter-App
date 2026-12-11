import 'package:flutter/material.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/card_shared/custom_card_shared.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/calendar_widget.dart';

class TestScreen extends StatelessWidget {
  const TestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        showBackButton: true,
        showLogo: true,
        showFilter: true,
      ),
      body: SafeArea(
        // child: ListView.builder(
        //   itemCount: 3,
        //   itemBuilder: (context, index) {
        //     return CustomCardShared(
        //       images:  [
        //         'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800',
        //         'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800',
        //         'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=800',
        //       ],
        //       title: 'فيلا في القاهرة الجديدة',
        //       location: 'القاهرة الجديدة',
        //       bathrooms: 4,
        //       bedrooms: 5,
        //       area: 320,
        //       price: '3.800.000',
        //       savedTime: 'تم الحفظ منذ 8 أيام',
        //     );
        //   },
        // ),
        child: Center(
          child: CalendarWidget(
            initialDate: DateTime.now(),
            onDateSelected: (date) {
              debugPrint('Selected date: $date');
            },
          ),
        ),
      ),
    );
  }
}
