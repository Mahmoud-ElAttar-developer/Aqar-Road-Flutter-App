import 'package:flutter/material.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/card_shared/custom_card_shared.dart';

class TestScreen extends StatelessWidget {
  const TestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        showBackButton: true,
        title: 'المفضلة',
        showFilter: true,
      ),
      body: SafeArea(
        child: ListView.builder(
          itemCount: 3,
          itemBuilder: (context, index) {
            return CustomCardShared(
              images: const [
                'assets/images/property_1.png',
                'assets/images/property_2.png',
                'assets/images/property_3.png',
                'assets/images/property_4.png',
              ],
              title: 'فيلا في القاهرة الجديدة',
              location: 'القاهرة الجديدة',
              bathrooms: 4,
              bedrooms: 5,
              area: 320,
              price: '3.800.000',
              savedTime: 'تم الحفظ منذ 8 أيام',
            );
          },
        ),
      ),
    );
  }
}
