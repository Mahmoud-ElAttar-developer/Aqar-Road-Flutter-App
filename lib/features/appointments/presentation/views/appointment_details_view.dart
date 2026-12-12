import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/appointments/data/models/fake_appointment_model.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/akar_content_widget.dart';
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
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: AppSpacing.s16),
              child: Row(
                children: [
                  Text(
                    appointment.akarName,
                    style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                      fontSize: 20,
                      height: 1.0,
                      color: AppColors.colorTextPrimary,
                    ),
                  ),
                  SizedBox(width: AppSpacing.s4),
                  Text(
                    '(${appointment.rate})',
                    style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                      height: 1.0,
                      color: Color(0xff6b6b80),
                    ),
                  ),
                  SizedBox(width: AppSpacing.s4),
                  SvgPicture.asset('assets/icons/star.svg'),
                ],
              ),
            ),
            SizedBox(height: AppSpacing.v16),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: AppSpacing.s16),
              child: Text(
                '${NumberFormat('#,##0', 'en').format(appointment.price).replaceAll(',', '.')} ج.م',
                style: AppTextStyles.cairoFont14TxtBtn1SemiBoldW600(
                  fontSize: 16,
                  height: 1.0,
                  color: AppColors.colorTextPrimary,
                ),
              ),
            ),
            SizedBox(height: AppSpacing.v32),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: AppSpacing.s16),
              child: Text(
                'وصف العقار',
                style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                  height: 1.0,
                  fontSize: 16,
                  color: AppColors.colorTextPrimary,
                ),
              ),
            ),
            SizedBox(height: AppSpacing.v8),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: AppSpacing.s16),
              child: Text(
                appointment.description,
                style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                  fontSize: 14,
                  height: 24 / 14,
                  color: AppColors.colorTextSecondary,
                ),
              ),
            ),
            SizedBox(height: AppSpacing.v16),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: AppSpacing.s16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AkarContentWidget(
                    svgIcon: 'assets/icons/Sleeping.svg',
                    value: appointment.bedroomCount,
                    title: 'غرفة نوم',
                  ),
                  AkarContentWidget(
                    svgIcon: 'assets/icons/Bathtub.svg',
                    value: appointment.bathroomCount,
                    title: 'حمام',
                  ),
                  AkarContentWidget(
                    svgIcon: 'assets/icons/Car.svg',
                    value: appointment.garageCount,
                    title: 'جراج',
                  ),
                  AkarContentWidget(
                    svgIcon: 'assets/icons/Calipers.svg',
                    value: appointment.area,
                    title: 'المساحة',
                  ),
                ],
              ),
            ),
            SizedBox(height: AppSpacing.v16),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: AppSpacing.s16),
              child: Row(
                children: [
                  SvgPicture.asset('assets/icons/location.svg'),
                  SizedBox(width: AppSpacing.s4),
                  Text(
                    appointment.address,
                    style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                      fontSize: 14,
                      height: 1.0,
                      color: Color(0xff74777f),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: AppSpacing.v8),
            Padding(
              padding: EdgeInsetsGeometry.only(right: AppSpacing.s32),
              child: Text(
                'عرض على الخريطة',
                style: AppTextStyles.cairoFont14PrimaryRegularW400(
                  height: 1.0,
                  color: Color(0xff000000),
                ),
              ),
            ),
            SizedBox(height: AppSpacing.v32),
            SizedBox(height: AppSpacing.v32),
          ],
        ),
      ),
    );
  }
}
