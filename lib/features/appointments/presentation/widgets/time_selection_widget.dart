import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class TimeSelectionWidget extends StatefulWidget {
  const TimeSelectionWidget({super.key, this.onChanged, this.selectedDate});

  final ValueChanged<TimeOfDay>? onChanged;
  final DateTime? selectedDate;

  @override
  State<TimeSelectionWidget> createState() => _TimeSelectionWidgetState();
}

class _TimeSelectionWidgetState extends State<TimeSelectionWidget> {
  TimeOfDay selectedTime = const TimeOfDay(hour: 9, minute: 0);

  final List<Map<String, dynamic>> times = [
    {'label': '09:00 ص', 'time': const TimeOfDay(hour: 9, minute: 0)},
    {'label': '10:00 ص', 'time': const TimeOfDay(hour: 10, minute: 0)},
    {'label': '11:00 ص', 'time': const TimeOfDay(hour: 11, minute: 0)},
    {'label': '12:00 م', 'time': const TimeOfDay(hour: 12, minute: 0)},
    {'label': '01:00 م', 'time': const TimeOfDay(hour: 13, minute: 0)},
    {'label': '02:30 م', 'time': const TimeOfDay(hour: 14, minute: 30)},
    {'label': '04:00 م', 'time': const TimeOfDay(hour: 16, minute: 0)},
    {'label': '06:00 م', 'time': const TimeOfDay(hour: 18, minute: 0)},
  ];

  bool get _isToday {
    final date = widget.selectedDate;
    final now = DateTime.now();

    return date != null &&
        date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  bool _isDisabled(TimeOfDay time) {
    return _isToday && time.hour < DateTime.now().hour;
  }

  TimeOfDay? get _firstAvailableTime {
    for (final option in times) {
      final time = option['time'] as TimeOfDay;

      if (!_isDisabled(time)) return time;
    }

    return null;
  }

  @override
  void didUpdateWidget(covariant TimeSelectionWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.selectedDate != widget.selectedDate &&
        _isDisabled(selectedTime)) {
      final next = _firstAvailableTime;

      if (next != null) {
        selectedTime = next;

        WidgetsBinding.instance.addPostFrameCallback((_) {
          widget.onChanged?.call(next);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('حدد الوقت', style: AppTextStyles.cairoFont14PrimaryRegularW400()),
        SizedBox(height: 12.h),
        if (_isToday && _firstAvailableTime == null)
          Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: Text(
              'لا توجد أوقات متاحة اليوم، اختر تاريخاً آخر',
              style: AppTextStyles.cairoFont14PrimaryRegularW400(
                color: AppColors.redColor,
              ),
            ),
          ),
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
            final option = times[index];
            final time = option['time'] as TimeOfDay;
            final label = option['label'] as String;

            final isDisabled = _isDisabled(time);
            final isSelected =
                !isDisabled &&
                selectedTime.hour == time.hour &&
                selectedTime.minute == time.minute;

            return InkWell(
              borderRadius: BorderRadius.circular(20.r),
              onTap: isDisabled
                  ? null
                  : () {
                      setState(() {
                        selectedTime = time;
                      });

                      widget.onChanged?.call(time);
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
                  label,
                  style: AppTextStyles.cairoFont14PrimaryRegularW400(
                    color: isSelected
                        ? const Color(0xffffffff)
                        : (isDisabled
                              ? AppColors.colorTextSecondary.withValues(
                                  alpha: 0.35,
                                )
                              : AppColors.colorTextSecondary),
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
