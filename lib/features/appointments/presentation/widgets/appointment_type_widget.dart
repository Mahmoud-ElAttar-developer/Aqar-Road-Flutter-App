import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class AppointmentTypeWidget extends StatefulWidget {
  const AppointmentTypeWidget({super.key});

  @override
  State<AppointmentTypeWidget> createState() => _AppointmentTypeWidgetState();
}

class _AppointmentTypeWidgetState extends State<AppointmentTypeWidget> {
  String selectedType = 'معاينة';

  final List<String> appointmentTypes = ['معاينة', 'اجتماع', 'تسليم', 'أخرى'];

  @override
  Widget build(BuildContext context) {
    return Row(
      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: appointmentTypes.map((type) {
        final isSelected = selectedType == type;

        return GestureDetector(
          onTap: () {
            setState(() {
              selectedType = type;
            });
          },
          child: Container(
            decoration: BoxDecoration(
              color: isSelected ? AppColors.normalGold : Colors.transparent,
              borderRadius: BorderRadius.circular(8.r),
            ),
            width: 71.w,
            height: 31.h,
            alignment: Alignment.center,
            child: Text(
              type,
              style: AppTextStyles.cairoFont14PrimaryRegularW400(
                color: isSelected
                    ? Color(0xffffffff)
                    : AppColors.colorTextSecondary,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
