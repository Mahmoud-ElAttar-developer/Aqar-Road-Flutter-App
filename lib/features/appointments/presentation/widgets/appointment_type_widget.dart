import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class AppointmentTypeWidget extends StatefulWidget {
  const AppointmentTypeWidget({super.key, this.onChanged});

  final ValueChanged<String>? onChanged;

  @override
  State<AppointmentTypeWidget> createState() => _AppointmentTypeWidgetState();
}

class _AppointmentTypeWidgetState extends State<AppointmentTypeWidget> {
  String selectedType = 'InPerson';

  final List<Map<String, String>> appointmentTypes = [
    {'label': 'معاينة', 'value': 'InPerson'},
    {'label': 'مكالمة هاتف', 'value': 'PhoneCall'},
    {'label': 'مكالمة فيديو', 'value': 'VideoCall'},
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Row(
        children: appointmentTypes.map((type) {
          final isSelected = selectedType == type['value'];

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedType = type['value']!;
              });

              widget.onChanged?.call(selectedType);
            },
            child: Container(
              decoration: BoxDecoration(
                color: isSelected ? AppColors.normalGold : Colors.transparent,
                borderRadius: BorderRadius.circular(8.r),
              ),
              width: 100.w,
              height: 31.h,
              alignment: Alignment.center,
              child: Text(
                type['label']!,
                style: AppTextStyles.cairoFont14PrimaryRegularW400(
                  color: isSelected
                      ? const Color(0xffffffff)
                      : AppColors.colorTextSecondary,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
