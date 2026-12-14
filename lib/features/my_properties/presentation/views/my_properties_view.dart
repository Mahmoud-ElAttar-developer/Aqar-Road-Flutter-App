import 'package:flutter/material.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/features/my_properties/presentation/widgets/my_property_card.dart';

class MyPropertiesView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF8F6F0),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: AppSpacing.s16),
          child: ListView(
            children: [
              SizedBox(height: AppSpacing.v16),
              Text(
                'عقاراتي',
                style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                  fontSize: 18,
                  height: 1.0,
                  color: AppColors.colorTextPrimary,
                ),
              ),
              SizedBox(height: AppSpacing.v8),
              Text(
                'ادراة عقاراتك المضافة',
                style: AppTextStyles.cairoFont14PrimaryRegularW400(
                  fontSize: 16,
                  height: 23 / 16,
                  color: Color(0xff43474e),
                ),
              ),
              SizedBox(height: AppSpacing.v32),
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: 3,
                itemBuilder: (context, index) => Column(
                  children: [
                    MyPropertyCard(
                      imagePath: 'assets/images/property_image.jpg',
                      title: 'شقة في مدينة نصر',
                      location: 'مدينة نصر, القاهرة',
                      price: 4500000,
                      onDelete: () {},
                      onEdit: () {},
                    ),
                    SizedBox(height: AppSpacing.v16),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
