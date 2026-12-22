import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/features/appointments/presentation/utils/appointment_formatter.dart';

/// Grid of start times to choose from (same look as the add appointment
/// screen), returning a [TimeOfDay] instead of a text.
class TimeSlotGrid extends StatelessWidget {
  const TimeSlotGrid({
    super.key,
    required this.slots,
    required this.selected,
    required this.onSelected,
    required this.languageCode,
    this.isSlotEnabled,
  });

  final List<TimeOfDay> slots;
  final TimeOfDay? selected;
  final ValueChanged<TimeOfDay> onSelected;
  final String languageCode;

  // Disables slots that cannot be chosen (for example times in the past).
  final bool Function(TimeOfDay slot)? isSlotEnabled;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: slots.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 8.w,
        mainAxisSpacing: 10.h,
        childAspectRatio: 1.8,
      ),
      itemBuilder: (context, index) {
        final slot = slots[index];
        final bool isSelected = selected == slot;
        final bool enabled = isSlotEnabled?.call(slot) ?? true;

        return InkWell(
          borderRadius: BorderRadius.circular(8.r),
          onTap: enabled ? () => onSelected(slot) : null,
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isSelected ? AppColors.normalGold : Colors.transparent,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Text(
              AppointmentFormatter.time(slot.hour, slot.minute, languageCode),
              style: AppTextStyles.cairoFont14PrimaryRegularW400(
                color: isSelected
                    ? Colors.white
                    : (enabled
                          ? AppColors.colorTextSecondary
                          : AppColors.colorTextSecondary.withValues(
                              alpha: 0.35,
                            )),
              ),
            ),
          ),
        );
      },
    );
  }
}
