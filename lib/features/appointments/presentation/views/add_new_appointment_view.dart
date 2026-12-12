import 'package:flutter/material.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/additional_notes_widget.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/appointment_type_widget.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/calendar_widget.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/property_selector_widget.dart';
import 'package:real_estate_app/features/appointments/presentation/widgets/time_selection_widget.dart';

class AddNewAppointmentView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF8F6F0),
      appBar: CustomAppBar(title: 'إضافة موعد جديد', showBackButton: true),
      body: SafeArea(
        child: Container(
          padding: EdgeInsetsGeometry.symmetric(horizontal: AppSpacing.s16),
          child: ListView(
            children: [
              SizedBox(height: AppSpacing.v16),
              Text(
                'العقار المرتبط',
                style: AppTextStyles.cairoFont14PrimaryRegularW400(),
              ),
              SizedBox(height: AppSpacing.s4),
              PropertySelectorWidget(),
              SizedBox(height: AppSpacing.v32),
              Text(
                'نوع الموعد',
                style: AppTextStyles.cairoFont14PrimaryRegularW400(),
              ),
              SizedBox(height: AppSpacing.s4),
              AppointmentTypeWidget(),
              SizedBox(height: AppSpacing.s32),
              Text(
                'حدد التاريخ',
                style: AppTextStyles.cairoFont14PrimaryRegularW400(),
              ),
              SizedBox(height: AppSpacing.s8),
              Center(
                child: CalendarWidget(
                  onDateSelected: (date) {
                    debugPrint('Selected date: $date');
                  },
                ),
              ),
              SizedBox(height: AppSpacing.s32),
              TimeSelectionWidget(),
              SizedBox(height: AppSpacing.s32),
              AdditionalNotesWidget(),
              SizedBox(height: AppSpacing.s32),
              CustomPrimaryButton(
                text: 'تأكيد الموعد',
                onPressed: () {},
                backgroundColor: AppColors.normalGold,
                textColor: AppColors.colorTextBtn1,
              ),
              SizedBox(height: AppSpacing.s32),
              SizedBox(height: AppSpacing.s32),
            ],
          ),
        ),
      ),
    );
  }
}
