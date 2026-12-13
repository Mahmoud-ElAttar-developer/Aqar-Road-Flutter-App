import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/property_address_widget.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/property_content_widget.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/property_description_widget.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/property_price_widget.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/property_title_widget.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/appointments/data/models/fake_appointment_model.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/appointment_card.dart';

class AppointmentDetailsView extends StatelessWidget {
  final FakeAppointmentModel appointment;

  const new({super.key, required this.appointment});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F6F0),
      appBar: CustomAppBar(title: 'تفاصيل الموعد', showBackButton: true),
      body: SafeArea(
        child: ListView(
          children: [
            SizedBox(height: AppSpacing.v16),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: AppSpacing.s16),
              child: AppointmentCard(
                title: appointment.title,
                date: appointment.date,
                status: appointment.status,
              ),
            ),
            SizedBox(height: AppSpacing.v32),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: AppSpacing.s16),
              child: Text(
                'العقار المرتبط',
                style: AppTextStyles.cairoFont14PrimaryRegularW400(),
              ),
            ),
            SizedBox(height: AppSpacing.v4),
            Image.asset(
              appointment.image,
              width: double.infinity,
              height: 200.h,
              fit: BoxFit.cover,
            ),
            SizedBox(height: AppSpacing.v32),
            PropertyTitleWidget(
              title: appointment.akarName,
              rate: appointment.rate,
            ),
            SizedBox(height: AppSpacing.v16),
            PropertyPriceWidget(price: appointment.price),
            SizedBox(height: AppSpacing.v32),
            ProertyDescriptionWidget(description: appointment.description),
            SizedBox(height: AppSpacing.v16),
            PropertyContentWidget(
              bedroomCount: appointment.bedroomCount,
              bathroomCount: appointment.bathroomCount,
              garageCount: appointment.garageCount,
              area: appointment.area,
            ),
            SizedBox(height: AppSpacing.v16),
            PropertyLocationWidget(address: appointment.address),
            SizedBox(height: AppSpacing.v32),
            SizedBox(height: AppSpacing.v32),
          ],
        ),
      ),
    );
  }
}
