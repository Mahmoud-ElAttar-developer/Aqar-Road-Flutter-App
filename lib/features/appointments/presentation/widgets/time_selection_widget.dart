import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class TimeSelectionWidget extends StatefulWidget {
  const TimeSelectionWidget({super.key});

  @override
  State<TimeSelectionWidget> createState() => _TimeSelectionWidgetState();
}

class _TimeSelectionWidgetState extends State<TimeSelectionWidget> {
  String selectedTime = '09:00 ص';

  final List<String> times = [
    '09:00 ص',
    '10:00 ص',
    '11:00 ص',
    '12:00 م',
    '01:00 م',
    '02:30 م',
    '04:00 م',
    '06:00 م',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('حدد الوقت', style: AppTextStyles.cairoFont14PrimaryRegularW400()),

        SizedBox(height: 12.h),

        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: times.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 8.w,
            mainAxisSpacing: 10.h,
            childAspectRatio: 1.8,
          ),
          itemBuilder: (context, index) {
            final time = times[index];
            final isSelected = selectedTime == time;

            return InkWell(
              borderRadius: BorderRadius.circular(20.r),
              onTap: () {
                setState(() {
                  selectedTime = time;
                });
              },
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.normalGold : Colors.transparent,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                width: 83.w,
                height: 37.h,
                child: Text(
                  time,
                  style: AppTextStyles.cairoFont14PrimaryRegularW400(
                    color: isSelected
                        ? Color(0xffffffff)
                        : AppColors.colorTextSecondary,
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
